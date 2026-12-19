import Foundation

struct CuratedDeck: Equatable {
    let count: Int
    private(set) var revealedCount = 0
    private var remainingIndices: [Int]

    init(count: Int) {
        self.count = count
        remainingIndices = Array(0 ..< count).shuffled()
    }

    var remaining: Int { remainingIndices.count }
    var isExhausted: Bool { remainingIndices.isEmpty }

    /// Index of the next flavor to reveal. Starts a fresh shuffle when exhausted.
    mutating func next() -> Int {
        if isExhausted {
            remainingIndices = Array(0 ..< count).shuffled()
            revealedCount = 0
        }
        revealedCount += 1
        return remainingIndices.removeLast()
    }
}
