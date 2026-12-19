import Foundation
import OSLog
import SwiftData

@MainActor
enum FavoritesStore {
    /// Ask for an App Store rating once the user has shown they like the app.
    static let reviewPromptThreshold = 5

    private static let logger = Logger(subsystem: "com.scooplab.ScoopLab", category: "favorites")

    enum ToggleResult: Equatable {
        case saved(totalFavorites: Int)
        case removed
    }

    static func isFavorite(_ flavor: Flavor, in context: ModelContext) throws -> Bool {
        try existing(flavor, in: context) != nil
    }

    static func toggle(_ flavor: Flavor, in context: ModelContext) throws -> ToggleResult {
        if let favorite = try existing(flavor, in: context) {
            context.delete(favorite)
            try context.save()
            return .removed
        }
        try context.insert(FavoriteFlavor(flavor: flavor))
        try context.save()
        return try .saved(totalFavorites: context.fetchCount(FetchDescriptor<FavoriteFlavor>()))
    }

    static func delete(_ favorites: [FavoriteFlavor], in context: ModelContext) throws {
        favorites.forEach(context.delete)
        try context.save()
    }

    /// Decodes stored favorites, skipping (and logging) any row whose payload
    /// no longer matches the Flavor schema.
    static func flavors(from favorites: [FavoriteFlavor]) -> [(FavoriteFlavor, Flavor)] {
        favorites.compactMap { favorite in
            do {
                return try (favorite, favorite.decodedFlavor())
            } catch {
                logger.error("Skipping unreadable favorite \(favorite.id): \(error)")
                return nil
            }
        }
    }

    static func shouldRequestReview(after result: ToggleResult, alreadyRequested: Bool) -> Bool {
        guard !alreadyRequested, case let .saved(total) = result else { return false }
        return total >= reviewPromptThreshold
    }

    private static func existing(
        _ flavor: Flavor,
        in context: ModelContext
    ) throws -> FavoriteFlavor? {
        // A #Predicate on `id` trips a non-Sendable KeyPath warning under strict
        // concurrency; favorites lists are small enough to scan.
        try context.fetch(FetchDescriptor<FavoriteFlavor>()).first { $0.id == flavor.id }
    }
}
