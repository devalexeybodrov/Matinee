import Combine
import Foundation

final class CinemaViewModel: ObservableObject {
    @Published var query = ""
    @Published var savedOnly = false
    @Published private(set) var saved: Set<Int> = []
    @Published private(set) var results: [Screening] = []

    private let showings: [Screening]

    init(program: [Screening] = Screening.saturday) {
        let sorted = program.sorted { $0.start < $1.start }
        showings = sorted
        let text = $query
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()

        Publishers.CombineLatest3(text, $savedOnly, $saved)
            .map { query, savedOnly, saved in
                sorted.filter { item in
                    let matches = query.isEmpty || item.title.localizedCaseInsensitiveContains(query)
                    return matches && (!savedOnly || saved.contains(item.id))
                }
            }
            .removeDuplicates()
            .assign(to: &$results)
    }

    func conflict(for item: Screening) -> Screening? {
        showings.first { other in
            other.id != item.id && saved.contains(other.id) &&
                item.start < other.start + other.duration &&
                other.start < item.start + item.duration
        }
    }

    func toggle(_ screening: Screening) {
        if saved.contains(screening.id) {
            saved.remove(screening.id)
        } else {
            saved.insert(screening.id)
        }
    }
}
