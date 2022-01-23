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
}
