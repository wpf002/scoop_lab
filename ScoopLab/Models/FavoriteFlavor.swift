import Foundation
import SwiftData

@Model
final class FavoriteFlavor {
    @Attribute(.unique) var id: UUID
    var name: String
    var tagsCSV: String
    var payload: Data
    var savedAt: Date

    init(flavor: Flavor, savedAt: Date = .now) throws {
        id = flavor.id
        name = flavor.name
        tagsCSV = flavor.tags.joined(separator: ",")
        self.savedAt = savedAt
        payload = try JSONEncoder().encode(flavor)
    }

    func decodedFlavor() throws -> Flavor {
        try JSONDecoder().decode(Flavor.self, from: payload)
    }
}
