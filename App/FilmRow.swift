import SwiftUI

struct FilmRow: View {
    let film: Screening
    let saved: Bool
    let toggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Poster(style: film.artwork)
            VStack(alignment: .leading, spacing: 6) {
                Text(film.title).font(.headline)
                Text("\(film.genre) · \(film.duration) min")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(film.time).font(.headline.monospacedDigit())
            }
            Spacer(minLength: 0)
            Button(action: toggle) {
                Image(systemName: saved ? "bookmark.fill" : "bookmark")
                    .font(.title3)
                    .foregroundColor(.indigo)
                    .frame(width: 44, height: 44)
            }
            .accessibilityLabel(saved ? "Remove from saved" : "Save showing")
        }
    }
}
