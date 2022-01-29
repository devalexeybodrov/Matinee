@testable import Matinee
import XCTest

final class CinemaTests: XCTestCase {
    func testSearchIgnoresSpacesAndCase() {
        let model = CinemaViewModel(program: Screening.saturday.reversed())
        model.query = "  SIGNAL  "
        XCTAssertEqual(model.results.map(\.time), ["13:30", "20:00"])
    }

    func testOnlyTheSavedShowingAppears() throws {
        let model = CinemaViewModel()
        let late = try XCTUnwrap(model.results.last)
        model.toggle(late)
        model.query = "Signal Point"
        model.savedOnly = true
        XCTAssertEqual(model.results, [late])
        model.query = "Pear"
        XCTAssertTrue(model.results.isEmpty)
        model.query = ""
        XCTAssertEqual(model.results, [late])
        model.toggle(late)
        XCTAssertTrue(model.results.isEmpty)
        model.savedOnly = false
        XCTAssertEqual(model.results, Screening.saturday)
    }

    func testSubscriptionDoesNotKeepTheModelAlive() {
        weak var reference: CinemaViewModel?
        autoreleasepool {
            let model = CinemaViewModel()
            reference = model
            model.query = "pass"
            XCTAssertEqual(model.results.count, 1)
        }
        XCTAssertNil(reference)
    }

    func testFilteringOutASavedFilmDoesNotHideAConflict() throws {
        let model = CinemaViewModel()
        let first = try XCTUnwrap(model.results.first)
        model.toggle(first)
        XCTAssertNil(model.conflict(for: first))
        model.query = "pear"
        let pear = try XCTUnwrap(model.results.first)
        XCTAssertEqual(model.conflict(for: pear), first)
        model.toggle(first)
        XCTAssertNil(model.conflict(for: pear))
    }

    func testTwoFilmsCanMeetAtTheSameMinute() {
        let first = Screening(id: 1, title: "A", genre: "Drama", start: 780, duration: 90, artwork: .mountain)
        let next = Screening(id: 2, title: "B", genre: "Drama", start: 870, duration: 90, artwork: .orchard)
        let model = CinemaViewModel(program: [first, next])
        model.toggle(first)
        XCTAssertNil(model.conflict(for: next))
        model.toggle(next)
        XCTAssertNil(model.conflict(for: first))
    }
}
