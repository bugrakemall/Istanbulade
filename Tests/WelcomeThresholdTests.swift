import XCTest
@testable import IstanbulExplorer

final class WelcomeThresholdTests: XCTestCase {
    func testWelcomeAcceptsTheThresholdButNotBelowIt() {
        XCTAssertFalse(SlideToExplore.canEnter(at: 0.89))
        XCTAssertTrue(SlideToExplore.canEnter(at: 0.90))
    }
}
