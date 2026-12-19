import Foundation
import Testing
import UIKit
@testable import ScoopLab

struct FlavorTests {
    @Test("Curated library has 30 complete flavors with unique ids and valid colors")
    func curatedLibrary() {
        let flavors = CuratedFlavors.all
        #expect(flavors.count == 30)
        #expect(Set(flavors.map(\.id)).count == flavors.count)
        for flavor in flavors {
            #expect(!flavor.name.isEmpty)
            #expect(flavor.tags.count == 3)
            #expect(flavor.origin == .curated)
            let palette = flavor.palette
            let hexes = [
                palette.scoopBottom.light, palette.scoopBottom.dark,
                palette.scoopMiddle.light, palette.scoopMiddle.dark,
                palette.scoopTop.light, palette.scoopTop.dark, palette.drip
            ]
            for hex in hexes {
                #expect(RGBComponents(hex: hex) != nil, "\(flavor.name): \(hex)")
            }
        }
    }

    @Test("Hex parser reads valid colors and rejects malformed ones")
    func hexParser() {
        #expect(RGBComponents(hex: "#ff8000") == RGBComponents(red: 1, green: 128 / 255, blue: 0))
        #expect(RGBComponents(hex: "00ff00") == RGBComponents(red: 0, green: 1, blue: 0))
        #expect(RGBComponents(hex: "not-a-hex") == nil)
        #expect(RGBComponents(hex: "#zz") == nil)
        #expect(RGBComponents(hex: "#+12345") == nil)
    }

    @Test("Search matches name, tags and ingredients, case-insensitively")
    func search() {
        let flavor = CuratedFlavors.all[0]
        #expect(flavor.matches(query: ""))
        #expect(flavor.matches(query: "  "))
        #expect(flavor.matches(query: "burnt HONEY"))
        #expect(flavor.matches(query: "nordic"))
        #expect(flavor.matches(query: "fennel"))
        #expect(!flavor.matches(query: "zzzz"))
    }

    @Test("Curated deck reveals every flavor once, then reshuffles")
    func deck() {
        var deck = CuratedDeck(count: 5)
        let firstPass = (0 ..< 5).map { _ in deck.next() }
        #expect(Set(firstPass) == Set(0 ..< 5))
        #expect(deck.isExhausted)
        #expect(deck.revealedCount == 5)

        _ = deck.next()
        #expect(deck.revealedCount == 1)
        #expect(deck.remaining == 4)
    }

    @Test("Bundled fonts are registered", arguments: AppTheme.FontName.allBundled)
    func fontRegistered(name: String) {
        #expect(UIFont(name: name, size: 12) != nil)
    }
}
