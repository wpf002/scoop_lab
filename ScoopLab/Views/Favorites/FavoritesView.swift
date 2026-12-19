import SwiftData
import SwiftUI

struct FavoritesView: View {
    var onOpenLab: () -> Void = {}

    @Environment(\.modelContext) private var modelContext
    @Query(sort: \FavoriteFlavor.savedAt, order: .reverse) private var favorites: [FavoriteFlavor]
    @State private var deleteError: String?

    private var rows: [(FavoriteFlavor, Flavor)] {
        FavoritesStore.flavors(from: favorites)
    }

    var body: some View {
        Group {
            if favorites.isEmpty {
                emptyState
            } else {
                List {
                    ForEach(rows, id: \.0.id) { _, flavor in
                        NavigationLink(value: flavor) { FlavorRowView(flavor: flavor) }
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                    }
                    .onDelete(perform: delete)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .navigationTitle("Favorites")
        .navigationDestination(for: Flavor.self) { flavor in FlavorDetailView(flavor: flavor) }
        .toolbar { if !favorites.isEmpty { EditButton() } }
        .alert(
            "Couldn't Delete",
            isPresented: Binding(get: { deleteError != nil }, set: { _ in deleteError = nil })
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(deleteError ?? "")
        }
    }

    private var emptyState: some View {
        VStack(spacing: AppTheme.spacing4) {
            ConeView(palette: AppTheme.emptyPalette, isPressed: false)
                .frame(width: 96, height: 160)
            Text("No Favorites Yet")
                .font(AppTheme.display(size: 24, weight: .semibold))
            Button(action: onOpenLab) {
                Text("Open the Lab")
                    .font(AppTheme.body(size: 16, weight: .semibold))
                    .padding(.horizontal, AppTheme.spacing4)
                    .frame(minHeight: AppTheme.minimumTouchTarget)
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func delete(at offsets: IndexSet) {
        let currentRows = rows
        do {
            try FavoritesStore.delete(offsets.map { currentRows[$0].0 }, in: modelContext)
        } catch {
            deleteError = "Try again in a moment."
        }
    }
}
