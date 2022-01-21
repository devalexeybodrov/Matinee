import Foundation

struct Screening: Identifiable, Equatable {
    enum Artwork { case lighthouse, orchard, midnight, mountain }

    let id: Int
    let title: String
    let genre: String
    let start: Int
    let duration: Int
    let artwork: Artwork

    var time: String {
        String(format: "%02d:%02d", start / 60, start % 60)
    }

    var invitation: String {
        "Join me for \(title) at \(time) at the Park Cinema."
    }

    static let saturday = [
        Screening(id: 1, title: "Signal Point", genre: "Mystery", start: 810, duration: 104, artwork: .lighthouse),
        Screening(id: 2, title: "Pear Season", genre: "Comedy", start: 870, duration: 89, artwork: .orchard),
        Screening(id: 3, title: "The Last Bus", genre: "Drama", start: 990, duration: 95, artwork: .midnight),
        Screening(id: 4, title: "Up the Pass", genre: "Documentary", start: 1110, duration: 78, artwork: .mountain),
        Screening(id: 5, title: "Signal Point", genre: "Mystery", start: 1200, duration: 104, artwork: .lighthouse)
    ]
}
