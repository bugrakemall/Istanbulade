import XCTest
@testable import IstanbulExplorer

final class FavoriteToggleTests: XCTestCase {
    func testTogglingGalataAddsThenRemovesOnlyGalata() throws {
        let galata = try XCTUnwrap(ExplorerPlace.all.first { $0.name == "Galata Tower" })
        let existing = "Hagia Sophia"

        let added = galata.togglingFavorite(in: existing)
        XCTAssertEqual(added, "Hagia Sophia|Galata Tower")
        XCTAssertEqual(galata.togglingFavorite(in: added), existing)
    }
}
