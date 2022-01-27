@testable import Matinee
import XCTest

final class InvitationTests: XCTestCase {
    func testTwoShowingsGetDifferentInvitations() throws {
        let films = Screening.saturday.filter { $0.title == "Signal Point" }
        let early = try XCTUnwrap(films.first)
        let late = try XCTUnwrap(films.last)
        XCTAssertEqual(early.invitation, "Join me for Signal Point at 13:30 at the Park Cinema.")
        XCTAssertEqual(late.invitation, "Join me for Signal Point at 20:00 at the Park Cinema.")
    }
}
