import SwiftUI

struct ProgramView: View {
    @ObservedObject var model: CinemaViewModel

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "magnifyingglass").foregroundColor(.secondary)
                TextField("Find a film", text: $model.query)
                    .disableAutocorrection(true)
                if !model.query.isEmpty {
                    Button { model.query = "" } label: {
                        Image(systemName: "xmark.circle.fill").foregroundColor(.secondary)
                    }
                    .accessibilityLabel("Clear search")
                }
            }
            .padding(10)
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(12)
            Picker("Showings", selection: $model.savedOnly) {
                Text("Saturday").tag(false)
                Text("Saved").tag(true)
            }
            .pickerStyle(.segmented)
            ScrollView {
                LazyVStack(spacing: 18) {
                    if model.results.isEmpty {
                        Text("No showings found.").foregroundColor(.secondary)
                    }
                    ForEach(model.results) { film in
                        FilmRow(
                            film: film,
                            saved: model.saved.contains(film.id),
                            conflict: model.conflict(for: film)
                        ) {
                            model.toggle(film)
                        }
                    }
                }
                .padding(.vertical, 10)
            }
        }
        .padding(.horizontal, 20)
    }
}
