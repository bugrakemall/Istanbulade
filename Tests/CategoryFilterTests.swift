import XCTest
@testable import IstanbulExplorer

final class CategoryFilterTests: XCTestCase {
    func testMuseumsIncludesTopkapiButExcludesGalata() {
        let names = ExplorerPlace.places(in: .museums).map(\.name)

        XCTAssertTrue(names.contains("Topkapı Palace"))
        XCTAssertFalse(names.contains("Galata Tower"))
    }
}
