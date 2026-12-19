Add a new curated flavor to `ScoopLab/Data/CuratedFlavors.swift`.

Arguments: $ARGUMENTS (a description like "savory miso corn with honeycomb crunch").

Steps:

1. Design the full spec: name (2-5 words, evocative), 3 tags, base, primary, disruptor, texture, aroma, why-it-works (2-3 sentences), and a 3-scoop palette (6 hex codes + drip color) that evokes the actual ingredients.
2. Append a new `Flavor(...)` entry to the `CuratedFlavors.all` array, matching the exact format of existing entries. Use the next sequential UUID pattern (`00000000-0000-0000-0000-NNNNNNNNNNNN` where N = count+1 zero-padded).
3. Run `xcodebuild build` to verify it compiles.
4. Report the name added and the total new count.
