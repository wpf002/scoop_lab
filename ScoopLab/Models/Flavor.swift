import Foundation

struct Flavor: Identifiable, Hashable, Codable, Sendable {
    let id: UUID
    let name: String
    let tags: [String]
    let base: String
    let primary: String
    let disruptor: String
    let texture: String
    let aroma: String
    let why: String
    let palette: FlavorPalette
    let origin: Origin

    enum Origin: String, Codable, Sendable {
        case curated
        case generated
    }

    init(
        id: UUID = UUID(),
        name: String,
        tags: [String],
        base: String,
        primary: String,
        disruptor: String,
        texture: String,
        aroma: String,
        why: String,
        palette: FlavorPalette,
        origin: Origin
    ) {
        self.id = id
        self.name = name
        self.tags = tags
        self.base = base
        self.primary = primary
        self.disruptor = disruptor
        self.texture = texture
        self.aroma = aroma
        self.why = why
        self.palette = palette
        self.origin = origin
    }
}

extension Flavor {
    /// Case-insensitive match on name, tags and recipe components. An empty
    /// query matches everything.
    func matches(query: String) -> Bool {
        let needle = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !needle.isEmpty else { return true }
        let haystack = [name, base, primary, disruptor, texture, aroma] + tags
        return haystack.contains { $0.localizedCaseInsensitiveContains(needle) }
    }
}
