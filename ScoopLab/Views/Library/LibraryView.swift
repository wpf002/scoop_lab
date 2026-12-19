import SwiftUI

struct LibraryView: View {
    @SceneStorage("librarySearch") private var search = ""

    private var filtered: [Flavor] {
        CuratedFlavors.all.filter { $0.matches(query: search) }
    }

    var body: some View {
        List(filtered) { flavor in
            NavigationLink(value: flavor) { FlavorRowView(flavor: flavor) }
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .overlay {
            if filtered.isEmpty {
                ContentUnavailableView.search(text: search)
            }
        }
        .searchable(text: $search, prompt: "Miso, smoke, citrus")
        .navigationTitle("Library")
        .navigationDestination(for: Flavor.self) { flavor in FlavorDetailView(flavor: flavor) }
    }
}
