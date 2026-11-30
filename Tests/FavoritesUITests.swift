import XCTest

final class FavoritesUITests: XCTestCase {
    @MainActor
    func testGalataCanBeAddedAndRemovedFromFavorites() throws {
        let app = XCUIApplication()
        // Test temiz favori listesiyle başlar ve kullanıcının kayıtlarına dokunmaz.
        app.launchArguments = ["--isolated-ui-test-favorites"]
        app.launch()
        try enterHome(in: app)

        let galata = app.buttons["Galata Tower"]
        if !galata.isHittable { app.swipeUp() }
        XCTAssertTrue(galata.waitForExistence(timeout: 5))
        galata.tap()

        let add = app.buttons["Add to favorites"]
        XCTAssertTrue(add.waitForExistence(timeout: 5))
        add.tap()

        app.tabBars.buttons["Favorites"].tap()
        XCTAssertTrue(app.navigationBars["My Favorites"].waitForExistence(timeout: 5))
        let saved = app.staticTexts["Galata Tower"]
        XCTAssertTrue(saved.waitForExistence(timeout: 5))
        saved.swipeLeft()
        let delete = app.buttons["Delete"]
        if delete.waitForExistence(timeout: 2) { delete.tap() }

        XCTAssertTrue(app.staticTexts["Your Istanbul collection"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["Galata Tower"].exists)
    }
}
