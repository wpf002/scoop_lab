import Foundation

enum CuratedFlavors {
    static let all: [Flavor] = [
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
            name: "Burnt Honey & Rye",
            tags: ["Umami", "Maillard", "Nordic"],
            base: "Brown butter custard",
            primary: "Wildflower honey, caramelized to the edge of bitter",
            disruptor: "Salt — white miso swirl (Umami)",
            texture: "Rye cracker brittle shards",
            aroma: "Toasted fennel seed",
            why: "Brown butter and miso share overlapping Maillard compounds (pyrazines, furans), creating a seamless umami-sweet bridge. The caramelized honey introduces bitter top notes the salt rounds out, preventing sweetness fatigue. Fennel's anethole binds aromatically with the buttery base, extending the finish on the palate.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#e8c97a", dark: "#b8872a"),
                scoopMiddle: ColorPair(light: "#d4a843", dark: "#8b5e1a"),
                scoopTop: ColorPair(light: "#c9954e", dark: "#7a4e1e"),
                drip: "#c8941a"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000002")!,
            name: "Tamarind Cara Cara",
            tags: ["Acid", "Citrus", "Aromatic"],
            base: "Dairy custard (high cream-to-milk ratio)",
            primary: "Cara Cara orange curd",
            disruptor: "Acid — tamarind concentrate",
            texture: "Candied orange peel ribbons",
            aroma: "Cardamom and pink peppercorn",
            why: "Tamarind's tartaric acid amplifies citrus esters in Cara Cara without competing — both carry fruity, slightly floral profiles that stack rather than clash. The rich custard provides a fat buffer to prevent acid from sharpening too aggressively. Cardamom's terpene compounds (terpinene, sabinene) lift the aroma register, signaling warmth against cold delivery.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f4a45a", dark: "#d4622a"),
                scoopMiddle: ColorPair(light: "#f0c080", dark: "#d4882a"),
                scoopTop: ColorPair(light: "#fad4a0", dark: "#e8a040"),
                drip: "#e07030"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000003")!,
            name: "Smoked Black Sesame & Plum",
            tags: ["Acid", "Smoke", "Japanese"],
            base: "Coconut milk (full-fat)",
            primary: "Black sesame paste",
            disruptor: "Acid — umeboshi (pickled plum) reduction",
            texture: "Sesame snap wafer fragments",
            aroma: "Light wood smoke, yuzu zest",
            why: "Black sesame's roasted, bitter-nutty profile (dominated by sesamol and sesamolin) pairs with umeboshi the way peanut butter pairs with jam — contrast through complementary fat/acid dynamics. Coconut milk softens the intensity and bridges with subtle sweetness. Yuzu zest and smoke create a layered aromatic experience that signals both Asian pantry and artisanal craft.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#a08070", dark: "#604848"),
                scoopMiddle: ColorPair(light: "#c09888", dark: "#805050"),
                scoopTop: ColorPair(light: "#8a6a60", dark: "#4a3030"),
                drip: "#8b4060"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000004")!,
            name: "Goat Cheese & Fig Leaf",
            tags: ["Umami", "Cheese", "Mediterranean"],
            base: "Fresh chèvre (goat cheese) blended into custard",
            primary: "Black mission fig jam",
            disruptor: "Umami — aged balsamic reduction",
            texture: "Walnut praline crunch",
            aroma: "Fig leaf extract, fresh thyme",
            why: "Goat cheese's caprylic and capric acids register as sharp and tangy — in frozen form, this sharpness mellows dramatically, leaving a clean lactic brightness that makes fig's sugars read as more complex. Balsamic's acetic acid and concentrated grape sugars mirror the fig while adding umami depth rarely found in dessert formats. Thyme's thymol is a proven pairing bridge between soft cheese and fruit.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f0ecd8", dark: "#c8b888"),
                scoopMiddle: ColorPair(light: "#c8b880", dark: "#907840"),
                scoopTop: ColorPair(light: "#6a8840", dark: "#3a5818"),
                drip: "#7a6030"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000005")!,
            name: "Toasted Coconut & Kaffir Lime",
            tags: ["Acid", "Tropical", "Aromatic"],
            base: "Coconut milk enriched with coconut cream",
            primary: "Toasted coconut, double-roasted",
            disruptor: "Acid — kaffir lime leaf syrup + zest",
            texture: "Coconut macaroon cookie crumble",
            aroma: "Lemongrass, makrut lime",
            why: "Double-roasting coconut develops lactone compounds (delta-dodecalactone) that deepen the creamy-sweet character far beyond raw coconut flavor. Kaffir lime introduces citronellal and limonene — aromatic molecules that cut through fat cleanly without over-acidifying the base. Lemongrass bridges the tropical aromatic space and keeps the flavor register cohesive.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f5e8c0", dark: "#d4b060"),
                scoopMiddle: ColorPair(light: "#e8d898", dark: "#b89040"),
                scoopTop: ColorPair(light: "#c8d890", dark: "#78a030"),
                drip: "#b0981a"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000006")!,
            name: "Espresso & Szechuan Pepper",
            tags: ["Heat", "Coffee", "Electric"],
            base: "Dairy custard with olive oil emulsion",
            primary: "Double-shot espresso reduction",
            disruptor: "Heat — Szechuan peppercorn (tingling, not burning)",
            texture: "Dark chocolate snap shell",
            aroma: "Orange blossom, star anise",
            why: "Szechuan pepper's hydroxy-alpha-sanshool triggers tingling (paresthesia) rather than capsaicin heat — against cold and fat, this neurological contrast is uniquely disorienting and pleasurable. Coffee's chlorogenic acids and roasted pyrazines have documented compatibility with citrus and anise aromatic families. The olive oil emulsion adds richness and a peppery grassiness that echoes the Szechuan element subliminally.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#80604a", dark: "#3a2010"),
                scoopMiddle: ColorPair(light: "#604030", dark: "#281408"),
                scoopTop: ColorPair(light: "#a07850", dark: "#604028"),
                drip: "#4a2810"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000007")!,
            name: "Brown Butter Banana & Soy Caramel",
            tags: ["Umami", "Caramel", "Japanese-Fusion"],
            base: "Brown butter custard",
            primary: "Overripe banana, roasted",
            disruptor: "Salt/Umami — white soy (shiro shoyu) caramel ribbon",
            texture: "Mochi pieces, toasted rice flavor",
            aroma: "Vanilla bean, toasted sesame oil finish",
            why: "Roasting banana concentrates isoamyl acetate (banana ester) and introduces Maillard compounds that align with brown butter's nutty profile — they share the same chemical family. White soy sauce caramel delivers salt and umami without the dark roasted notes of regular soy, keeping the flavor from muddying. Mochi introduces chew against the cold smooth base while sesame oil adds a framing nuttiness.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8e870", dark: "#c8a820"),
                scoopMiddle: ColorPair(light: "#e8c840", dark: "#a07818"),
                scoopTop: ColorPair(light: "#d4a030", dark: "#7a5010"),
                drip: "#c09020"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000008")!,
            name: "Lavender Honey & Black Pepper",
            tags: ["Heat", "Floral", "Provençal"],
            base: "Crème fraîche and heavy cream blend",
            primary: "Lavender-infused honey",
            disruptor: "Heat — coarsely cracked black pepper",
            texture: "Honeycomb toffee (pulled and aerated)",
            aroma: "Beeswax, dried lavender, lemon thyme",
            why: "Lavender's dominant compound linalool is chemically shared with several citrus and herbal families — making it a more versatile pairing agent than its floral reputation suggests. Black pepper's piperine introduces sharp retronasal heat that, against cold and fat, reads as a warming finish rather than spice. Crème fraîche's higher acidity keeps the honey from becoming cloying.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#d8c8f0", dark: "#9880c8"),
                scoopMiddle: ColorPair(light: "#c0b0e0", dark: "#7860a8"),
                scoopTop: ColorPair(light: "#e8e0f8", dark: "#b0a0d8"),
                drip: "#8870b0"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000009")!,
            name: "Charred Pineapple & Tajín",
            tags: ["Heat+Acid", "Tropical", "Mexican-Inspired"],
            base: "Yogurt and coconut milk blend",
            primary: "Charred fresh pineapple",
            disruptor: "Heat + Acid — Tajín (chile, lime, salt composite)",
            texture: "Crystallized ginger and toasted pepita brittle",
            aroma: "Fresh cilantro oil, lime zest",
            why: "Charring pineapple triggers the Maillard reaction in natural sugars, generating furanic compounds and caramel-like notes that dramatically deepen its otherwise flat tropical sweetness. Tajín operates as a triple disruptor — chile heat, lime acid, and salt amplification simultaneously. Yogurt's lactic acid base harmonizes with the lime and holds the profile in a bright, fresh key.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8d040", dark: "#d89010"),
                scoopMiddle: ColorPair(light: "#f0b828", dark: "#c07808"),
                scoopTop: ColorPair(light: "#d8e060", dark: "#a0b020"),
                drip: "#e07810"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000010")!,
            name: "Dark Chocolate & Fermented Black Bean",
            tags: ["Umami", "Bold", "Savory-Sweet"],
            base: "Dairy custard with extra egg yolk",
            primary: "72% dark chocolate ganache base",
            disruptor: "Umami — fermented black bean paste (douchi), used sparingly",
            texture: "Cacao nib and sea salt praline",
            aroma: "Smoked paprika, dried cherry",
            why: "Douchi is one of the most umami-dense pantry ingredients — and chocolate already contains trace umami-signaling compounds (theobromine, glutamates from cacao fermentation). Using douchi as a disruptor amplifies a latent note already in the chocolate rather than introducing a foreign one. Smoked paprika and dried cherry are established co-pairings with dark chocolate through shared pyrazine and anthocyanin compound groups.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#503020", dark: "#200c04"),
                scoopMiddle: ColorPair(light: "#704030", dark: "#301008"),
                scoopTop: ColorPair(light: "#604838", dark: "#301818"),
                drip: "#803818"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000011")!,
            name: "Yuzu Crème Brûlée",
            tags: ["Acid", "Citrus", "French-Japanese"],
            base: "Classic crème brûlée custard",
            primary: "Yuzu zest and juice reduction",
            disruptor: "Acid — preserved lemon rind",
            texture: "Burnt caramel shards (brûlée tuile)",
            aroma: "Lychee blossom, white tea",
            why: "Yuzu contains high concentrations of γ-terpinene and sabinene — aromatic esters also found in lychee and jasmine — enabling a nearly seamless aromatic bridge across cultures. The brûlée tuile introduces textural drama and bittersweet caramel notes that balance the bright citrus acid. Preserved lemon deepens the sour register without adding more sweetness.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#fef0b0", dark: "#e8c840"),
                scoopMiddle: ColorPair(light: "#fce898", dark: "#d0a830"),
                scoopTop: ColorPair(light: "#d8f0c0", dark: "#90c050"),
                drip: "#d4a020"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000012")!,
            name: "Pistachio & Rose Water Halva",
            tags: ["Floral", "Middle Eastern", "Nutty"],
            base: "Tahini-enriched dairy custard",
            primary: "Roasted Sicilian pistachio paste",
            disruptor: "Umami — tahini swirl (sesame umami)",
            texture: "Halva crumble (sesame + honey brittle)",
            aroma: "Rose water, cardamom, green cardamom hull",
            why: "Pistachio shares aromatic terpene compounds with rose water at the linalool level, making them naturalistic pairing partners rooted in Levantine and Persian confectionery tradition. Tahini's sesame-derived umami adds depth and a slight bitterness that prevents the rose from reading as soapy. Halva crumble delivers textural contrast and aroma reinforcement simultaneously.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#90b870", dark: "#406030"),
                scoopMiddle: ColorPair(light: "#e8a8b8", dark: "#b05870"),
                scoopTop: ColorPair(light: "#c8d8a0", dark: "#70a050"),
                drip: "#b07858"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000013")!,
            name: "Earl Grey & Black Currant",
            tags: ["Floral", "Tannin", "British"],
            base: "Steeped Earl Grey cream base",
            primary: "Cassis (black currant) jam ribbon",
            disruptor: "Acid — crème de cassis reduction",
            texture: "Dark chocolate-dipped bergamot peel",
            aroma: "Bergamot oil, dried violet",
            why: "Bergamot's signature compound geranyl acetate is present in both Earl Grey and in certain black currant cultivars — this creates a resonant aromatic echo rather than a contrast. The jam ribbon delivers high-fruity acidity that cuts through the tannic cream base, refreshing each bite. Dried violet reinforces the floral register at a subliminal level, adding depth without muddying the flavor.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#a0b0d0", dark: "#506890"),
                scoopMiddle: ColorPair(light: "#7880a0", dark: "#384060"),
                scoopTop: ColorPair(light: "#9050a0", dark: "#500860"),
                drip: "#604880"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000014")!,
            name: "Miso Butterscotch & Pretzel",
            tags: ["Salt", "Umami", "Crowd-Pleaser"],
            base: "Heavy cream custard with barley miso",
            primary: "Butterscotch (burnt brown sugar + butter)",
            disruptor: "Salt — white miso paste integrated into base",
            texture: "Crushed pretzel nuggets in butterscotch shell",
            aroma: "Vanilla bean, browned butter, toasted oat",
            why: "Miso and butterscotch share a Maillard flavor foundation — both are products of the same heat-driven amino acid/sugar reaction, just in different substrates. This means the miso doesn't intrude on the butterscotch; it amplifies it at a molecular level. Pretzel introduces the salt hit with both textural crunch and a starchy, yeasty aroma that rounds the entire profile.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f0c860", dark: "#c09020"),
                scoopMiddle: ColorPair(light: "#e0a030", dark: "#906010"),
                scoopTop: ColorPair(light: "#d09028", dark: "#785018"),
                drip: "#c07818"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000015")!,
            name: "Passion Fruit & Sichuan Chili",
            tags: ["Heat", "Tropical", "Bright"],
            base: "Coconut cream base",
            primary: "Passion fruit pulp and curd",
            disruptor: "Heat — Sichuan chili oil (thin ribbon)",
            texture: "Passion fruit seed brittle",
            aroma: "Fresh ginger, makrut lime leaf",
            why: "Passion fruit's sulfur-containing compounds (methyl butanoate esters) are uniquely tolerant of spice pairing — the volatile heat enhances tropical aromatic perception rather than competing with it. Sichuan chili oil introduces heat with a residual numbing quality that prolongs the passion fruit finish. Coconut cream provides the fatty buffer to prevent chili from overwhelming.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8b828", dark: "#c87808"),
                scoopMiddle: ColorPair(light: "#f09028", dark: "#b85808"),
                scoopTop: ColorPair(light: "#e8e050", dark: "#a8a010"),
                drip: "#e07010"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000016")!,
            name: "Roasted Plum & Szechuan Salt",
            tags: ["Salt", "Stone Fruit", "Chinese"],
            base: "Dairy custard with a touch of red wine reduction",
            primary: "Slow-roasted Italian prune plum",
            disruptor: "Salt — Szechuan salt and pepper blend",
            texture: "Almond tuile shards, plum jam ribbon",
            aroma: "Five-spice (star anise dominant), dried rose petal",
            why: "Roasting plum concentrates anthocyanins and develops new phenolic acids that deepen its natural tartness into something wine-adjacent. Szechuan salt adds both salinity and the signature tingling paresthesia, which extends the retronasal stone fruit aroma. Five-spice echoes every flavor present — anise bridges the floral, clove bridges the warmth, cinnamon bridges the sweetness.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#c05080", dark: "#700828"),
                scoopMiddle: ColorPair(light: "#a03060", dark: "#601020"),
                scoopTop: ColorPair(light: "#d07898", dark: "#904060"),
                drip: "#801840"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000017")!,
            name: "Toasted Corn & Lime Crema",
            tags: ["Acid", "Street Food", "Maize"],
            base: "Elote-spiced Mexican crema base",
            primary: "Toasted sweet corn purée",
            disruptor: "Acid — fresh lime juice and zest",
            texture: "Cotija cheese snow (finely grated, frozen)",
            aroma: "Smoked chili, cilantro oil, lime zest",
            why: "Corn's natural sugars caramelize during toasting, generating furanic and pyrazine compounds that transform its sweet flatness into something caramel-adjacent. Lime acid cuts through the crema fat perfectly, while cotija provides both a salty textural element and a quiet dairy umami note. This is Elote — the Mexican street corn experience — translated into frozen fine-dining format.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8e050", dark: "#d0a810"),
                scoopMiddle: ColorPair(light: "#f0c028", dark: "#a87808"),
                scoopTop: ColorPair(light: "#c0d858", dark: "#88a020"),
                drip: "#d0a010"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000018")!,
            name: "Cardamom Cold Brew",
            tags: ["Spice", "Coffee", "Nordic-Indian Fusion"],
            base: "Cold brew coffee cream base",
            primary: "Single-origin cold brew concentrate",
            disruptor: "Heat/Spice — green cardamom and black cardamom blend",
            texture: "Chocolate-covered espresso bean clusters",
            aroma: "Orange zest, green cardamom, cinnamon bark",
            why: "Cold brew's lower acidity allows the coffee's natural sweetness and chocolate notes to dominate — creating a more dessert-compatible profile than hot-brewed coffee. Green cardamom's 1,8-cineole compound provides eucalyptus-adjacent clarity that cuts through coffee's heaviness, while black cardamom adds a smoky depth. Orange zest's limonene has a documented synergy with coffee's chlorogenic acid family.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#805040", dark: "#401808"),
                scoopMiddle: ColorPair(light: "#684030", dark: "#301008"),
                scoopTop: ColorPair(light: "#a07850", dark: "#584028"),
                drip: "#582808"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000019")!,
            name: "Saffron & Pistachio Kulfi",
            tags: ["Floral", "Persian", "Aromatic"],
            base: "Reduced full-fat milk (kulfi-style base, no air)",
            primary: "Saffron threads — bloomed in warm cream",
            disruptor: "Umami — aged Medjool date paste",
            texture: "Crushed pistachios and edible silver leaf",
            aroma: "Rose water, black pepper, cardamom",
            why: "Kulfi's dense, non-aerated structure creates a radically different mouthfeel from Western ice cream — it melts slowly and releases flavors in sequence. Saffron's principal aroma compound safranal is fat-soluble, meaning a rich milk base amplifies its intensity more than water-based formats. Aged date paste introduces caramel-umami depth that mirrors saffron's honey-like quality.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f0c860", dark: "#c89020"),
                scoopMiddle: ColorPair(light: "#90b050", dark: "#507018"),
                scoopTop: ColorPair(light: "#e8b830", dark: "#b08010"),
                drip: "#c09828"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000020")!,
            name: "Black Sesame Horchata",
            tags: ["Umami", "Mexican-Japanese Fusion", "Nutty"],
            base: "Horchata rice milk and cream blend",
            primary: "Black sesame paste",
            disruptor: "Salt — toasted black sesame salt",
            texture: "Cinnamon sugar churro crumble",
            aroma: "Cinnamon, Mexican vanilla, star anise",
            why: "Horchata's rice milk provides a neutral starchy sweetness that lets black sesame's roasted bitterness assert itself cleanly — unlike dairy bases, which can compete. The cinnamon in horchata tradition echoes sesame's warm aromatic notes without duplication. Churro crumble delivers both textural contrast and a caramel-spice aroma hit that frames the whole flavor experience.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#e0d8c0", dark: "#a09870"),
                scoopMiddle: ColorPair(light: "#787060", dark: "#404030"),
                scoopTop: ColorPair(light: "#b0a880", dark: "#706848"),
                drip: "#807048"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000021")!,
            name: "Strawberry Balsamic with Black Pepper",
            tags: ["Acid", "Classic Elevated", "Italian"],
            base: "Mascarpone enriched custard",
            primary: "Fresh strawberry — macerated and roasted",
            disruptor: "Acid/Umami — aged balsamic (12-year minimum)",
            texture: "Freeze-dried strawberry powder crust, basil seed caviar",
            aroma: "Fresh basil, lemon zest, black pepper",
            why: "Strawberry and balsamic is a time-tested pairing — balsamic's acetic acid mirrors strawberry's malic acid, creating resonance rather than conflict, while the grape-derived umami in aged vinegar deepens the fruit. Mascarpone adds fat-rich density and a mild lactic tang that bridges vinegar and strawberry. Black pepper's piperine introduces a warming retronasal note that makes the berry finish longer.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f07080", dark: "#c02840"),
                scoopMiddle: ColorPair(light: "#e84858", dark: "#981828"),
                scoopTop: ColorPair(light: "#f8a8b0", dark: "#d07080"),
                drip: "#d83048"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000022")!,
            name: "Matcha White Chocolate & Yuzu",
            tags: ["Floral", "Japanese", "Bitter-Sweet"],
            base: "White chocolate ganache base",
            primary: "Ceremonial grade matcha",
            disruptor: "Acid — yuzu curd ribbon",
            texture: "Matcha langue de chat cookie shards",
            aroma: "Toasted nori (subtle), white chocolate, yuzu",
            why: "Ceremonial matcha's high L-theanine content creates a unique mouth-coating umami that white chocolate's cocoa butter wraps and extends. Yuzu's citrus acid cuts through the richness and resets the palate mid-bite, preventing flavor fatigue. A trace of toasted nori in the aroma layer adds a subtle oceanic note that references the matcha's terroir without being identifiable as seaweed.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#80b858", dark: "#406028"),
                scoopMiddle: ColorPair(light: "#c0e098", dark: "#709848"),
                scoopTop: ColorPair(light: "#f8f0d0", dark: "#d0c090"),
                drip: "#60a038"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000023")!,
            name: "Buckwheat & Caramelized Pear",
            tags: ["Earthy", "Autumnal", "French"],
            base: "Brown butter with buckwheat flour-infused cream",
            primary: "Caramelized Williams pear",
            disruptor: "Salt — fleur de sel and toasted buckwheat groats",
            texture: "Buckwheat crêpe dentelle fragments",
            aroma: "Toasted buckwheat, vanilla, warm nutmeg",
            why: "Buckwheat contains rutin (a flavonoid) and roasted compounds that produce an earthy, almost chocolate-adjacent nuttiness — making it an unexpected bridge between the sweet pear and the brown butter base. Caramelized pear's isoamyl acetate ester has a honeyed quality that aligns with brown butter's diacetyl. Crêpe dentelle delivers both crunch and a familiar French pastry nostalgia cue.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#e8d898", dark: "#c0a858"),
                scoopMiddle: ColorPair(light: "#d4c070", dark: "#987830"),
                scoopTop: ColorPair(light: "#b0880a", dark: "#705010"),
                drip: "#c09030"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000024")!,
            name: "Hibiscus & Cream Cheese",
            tags: ["Acid", "Floral", "Vivid"],
            base: "Philadelphia cream cheese blended into custard",
            primary: "Hibiscus flower concentrate",
            disruptor: "Acid — tamarind and hibiscus dual acid",
            texture: "Candied hibiscus petal ribbon",
            aroma: "Rose geranium, dried hibiscus, lime zest",
            why: "Cream cheese contains lactic acid and casein that act as natural acid buffers — this allows hibiscus's intense tartness (anthocyanins + citric acid) to bloom fully without curdling or over-sharpening. The result is a flavor that reads as intensely fruity-floral rather than sour. Rose geranium oil shares geraniol with hibiscus, creating a resonant aromatic echo that makes the floral note feel intentional and layered.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#e03880", dark: "#900848"),
                scoopMiddle: ColorPair(light: "#c82060", dark: "#780030"),
                scoopTop: ColorPair(light: "#f898c0", dark: "#d04880"),
                drip: "#c01850"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000025")!,
            name: "Olive Oil & Citrus Salt",
            tags: ["Umami", "Mediterranean", "Elegant"],
            base: "High-quality EVOO emulsified into custard",
            primary: "Lemon and Sicilian orange zest-infused base",
            disruptor: "Salt — Sicilian sea salt flakes (finishing)",
            texture: "Candied citrus peel and olive oil granola",
            aroma: "Fresh basil, cold-pressed olive oil, bergamot",
            why: "Extra-virgin olive oil contains oleocanthal (an anti-inflammatory compound) that creates a mild throat-warming sensation similar to black pepper — in frozen form, this finish appears after the cold dissolves, creating a lingering savory warmth. Citrus zest's volatile oils emulsify into the fat base, providing aroma from within rather than on top. Sea salt intensifies both the olive oil and citrus registers simultaneously.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#e8e0a0", dark: "#c0b050"),
                scoopMiddle: ColorPair(light: "#d0d078", dark: "#909030"),
                scoopTop: ColorPair(light: "#f0e8c0", dark: "#d0c060"),
                drip: "#b0a040"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000026")!,
            name: "Ube & Coconut Pandan",
            tags: ["Floral", "Filipino", "Aromatic"],
            base: "Coconut cream and ube halaya (purple yam jam) base",
            primary: "Ube halaya (purple yam)",
            disruptor: "Floral/Umami — pandan leaf extract",
            texture: "Toasted coconut and ube cookie crumble",
            aroma: "Pandan, vanilla, toasted coconut",
            why: "Ube's mild vanilla-like sweetness (2-acetyl pyrroline is the aroma compound it shares with pandan) makes them a reflexive pairing — they share the same aroma molecule. Coconut cream adds fat-rich structure and the tropical sweetness that grounds the floral-starchy combination. Pandan extract is one of few natural flavor compounds that genuinely amplifies vanilla perception rather than masking or competing with it.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#9060c0", dark: "#501888"),
                scoopMiddle: ColorPair(light: "#c090e0", dark: "#7840a8"),
                scoopTop: ColorPair(light: "#60a060", dark: "#204020"),
                drip: "#7838a0"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000027")!,
            name: "Brown Butter Peach & Bourbon",
            tags: ["Boozy", "Southern", "Stone Fruit"],
            base: "Brown butter custard with bourbon reduction",
            primary: "Grilled Georgia peach",
            disruptor: "Heat/Smoke — bourbon whiskey reduction",
            texture: "Candied pecan brittle, peach jam ribbon",
            aroma: "Vanilla oak, toasted almond, brown sugar",
            why: "Bourbon's lactone compounds are chemically similar to those produced during brown butter's Maillard reaction — both produce warm, woody, caramel notes from the same chemical class. Grilling peach introduces furanic compounds that deepen the fruit toward something wine-adjacent and less literal. Candied pecan introduces a Southern nostalgia aroma cue that makes the flavor immediately intuitive.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8b868", dark: "#d07820"),
                scoopMiddle: ColorPair(light: "#e89848", dark: "#c06018"),
                scoopTop: ColorPair(light: "#f8d090", dark: "#d0a040"),
                drip: "#c07018"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000028")!,
            name: "Lychee & Jasmine",
            tags: ["Floral", "Delicate", "Cantonese"],
            base: "Light dairy custard, low fat (let floral speak)",
            primary: "Fresh lychee purée",
            disruptor: "Acid — young verjuice (unfermented grape)",
            texture: "Popping candy (palate surprise), lychee jelly cubes",
            aroma: "Jasmine tea reduction, rose water mist",
            why: "Lychee's dominant aroma compound geraniol is also present in jasmine and rose oil, creating a self-reinforcing floral aromatic cluster. Verjuice adds a soft, grape-derived acidity that is less aggressive than citrus — it brightens the lychee without competing with the floral register. Popping candy introduces a kinetic textural moment that signals playfulness and creates a memorable sensory signature.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#f8d0e0", dark: "#e090b0"),
                scoopMiddle: ColorPair(light: "#f0b8d0", dark: "#d07898"),
                scoopTop: ColorPair(light: "#f8e8f0", dark: "#e0b0c8"),
                drip: "#d08098"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000029")!,
            name: "Masala Chai & Turbinado",
            tags: ["Spice", "Indian", "Warming"],
            base: "Milk tea base (Assam steeped, strained into custard)",
            primary: "Masala chai spice concentrate",
            disruptor: "Heat — fresh ginger, black pepper, clove",
            texture: "Turbinado sugar brittle, cardamom shortbread crumble",
            aroma: "Cinnamon, star anise, black cardamom smoke",
            why: "Traditional chai's spice blend (ginger, cinnamon, clove, cardamom) was engineered over centuries to be palate-activating — each spice stimulates a different receptor (TRPV1 for capsaicin-adjacent ginger, TRPM8 for cooling cardamom, trigeminal for clove eugenol). In frozen form, these receptor effects are delayed and staggered, creating a cascading warmth experience after the initial cold. Turbinado sugar brittle adds raw sugar aroma depth that mirrors the chai's tannins.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#d09060", dark: "#905030"),
                scoopMiddle: ColorPair(light: "#b87040", dark: "#703018"),
                scoopTop: ColorPair(light: "#e8b878", dark: "#b07838"),
                drip: "#a06030"
            ),
            origin: .curated
        ),
        Flavor(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000030")!,
            name: "Roasted Beet & Goat Milk",
            tags: ["Earthy", "Vegetable-Forward", "Umami"],
            base: "Goat milk custard (tangy, light)",
            primary: "Slow-roasted chioggia and red beet",
            disruptor: "Acid — sherry vinegar reduction",
            texture: "Crushed walnut praline, beet leather ribbon",
            aroma: "Fresh dill, black pepper, thyme",
            why: "Roasting beet converts its raw geosmin (the compound responsible for earthiness) into sweeter, caramelized compounds — the earthy note retreats to a background register. Goat milk's caprylic acid sharpness provides the same contrasting role that aged cheese plays against beet in classical preparations. Sherry vinegar's oxidative compounds bridge the roasted beet and the savory dairy note through a shared dry, nutty flavor territory.",
            palette: FlavorPalette(
                scoopBottom: ColorPair(light: "#c03060", dark: "#780020"),
                scoopMiddle: ColorPair(light: "#a01840", dark: "#600010"),
                scoopTop: ColorPair(light: "#e06080", dark: "#b03050"),
                drip: "#901030"
            ),
            origin: .curated
        )
    ]
}
