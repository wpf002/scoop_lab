import Foundation
import SwiftData
import Testing
@testable import ScoopLab

@MainActor
struct FavoritesStoreTests {
    private func makeContext() throws -> ModelContext {
        let container = try ModelContainer(
            for: FavoriteFlavor.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        return ModelContext(container)
    }

    @Test("Toggle saves, then removes the same flavor")
    func toggleRoundTrip() throws {
        let context = try makeContext()
        let flavor = CuratedFlavors.all[0]

        #expect(try FavoritesStore.toggle(flavor, in: context) == .saved(totalFavorites: 1))
        #expect(try FavoritesStore.isFavorite(flavor, in: context))
        #expect(try FavoritesStore.toggle(flavor, in: context) == .removed)
        #expect(try !FavoritesStore.isFavorite(flavor, in: context))
    }

    @Test("Saved count tracks distinct favorites")
    func savedCount() throws {
        let context = try makeContext()
        for flavor in CuratedFlavors.all.prefix(4) {
            _ = try FavoritesStore.toggle(flavor, in: context)
        }
        #expect(try FavoritesStore.toggle(CuratedFlavors.all[4], in: context)
            == .saved(totalFavorites: 5))
    }

    @Test("Stored favorite decodes back to the original flavor")
    func payloadRoundTrip() throws {
        let original = CuratedFlavors.all[3]
        let decoded = try FavoriteFlavor(flavor: original).decodedFlavor()
        #expect(decoded == original)
    }

    @Test("Unreadable payloads are skipped, readable ones kept")
    func skipsCorruptRows() throws {
        let good = try FavoriteFlavor(flavor: CuratedFlavors.all[0])
        let bad = try FavoriteFlavor(flavor: CuratedFlavors.all[1])
        bad.payload = Data("not json".utf8)

        let rows = FavoritesStore.flavors(from: [good, bad])
        #expect(rows.map(\.1.id) == [CuratedFlavors.all[0].id])
    }

    @Test("Review prompt fires on the fifth save, once")
    func reviewPrompt() {
        let threshold = FavoritesStore.reviewPromptThreshold
        #expect(!FavoritesStore.shouldRequestReview(
            after: .saved(totalFavorites: threshold - 1), alreadyRequested: false
        ))
        #expect(FavoritesStore.shouldRequestReview(
            after: .saved(totalFavorites: threshold), alreadyRequested: false
        ))
        #expect(!FavoritesStore.shouldRequestReview(
            after: .saved(totalFavorites: threshold), alreadyRequested: true
        ))
        #expect(!FavoritesStore.shouldRequestReview(after: .removed, alreadyRequested: false))
    }
}
