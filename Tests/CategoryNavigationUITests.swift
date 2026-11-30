import XCTest

final class CategoryNavigationUITests: XCTestCase {
    @MainActor
    func testHistoricalPlacesOpensHagiaSophiaDetails() throws {
        let app = XCUIApplication()
        app.launch()
        try enterHome(in: app)

        app.tabBars.buttons["Categories"].tap()
        let card = app.buttons["category.Historical Places"]
        XCTAssertTrue(card.waitForExistence(timeout: 5))
        card.tap()
        XCTAssertTrue(app.navigationBars["Historical Places"].waitForExistence(timeout: 5))

        let place = app.staticTexts["Hagia Sophia"]
        XCTAssertTrue(place.waitForExistence(timeout: 5))
        place.tap()
        XCTAssertTrue(app.staticTexts["place.detail.title"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.staticTexts["place.detail.title"].label, "Hagia Sophia")
    }
}
