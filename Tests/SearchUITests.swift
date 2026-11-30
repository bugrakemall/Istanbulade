import XCTest

final class SearchUITests: XCTestCase {
    @MainActor
    func testSearchShowsGalataAndHandlesNoResults() throws {
        let app = XCUIApplication()
        app.launch()
        try enterHome(in: app)

        app.buttons["Search places"].tap()
        let search = app.textFields["home.placeSearch"]
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Galata")

        XCTAssertTrue(app.staticTexts["Search Results"].exists)
        XCTAssertTrue(app.buttons["Galata Tower"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Hagia Sophia"].exists)

        search.typeText("zzzz")
        XCTAssertTrue(app.staticTexts["No matching places."].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Galata Tower"].exists)
    }
}
