import XCTest

final class GalleryUITests: XCTestCase {
    @MainActor
    func testGalleryPhotoOpensAndDoneReturnsToGallery() throws {
        let app = XCUIApplication()
        app.launch()
        try enterHome(in: app)

        let place = app.buttons["Hagia Sophia"]
        if !place.isHittable { app.swipeUp() }
        XCTAssertTrue(place.waitForExistence(timeout: 5))
        place.tap()
        XCTAssertTrue(app.staticTexts["place.detail.title"].waitForExistence(timeout: 5))

        let gallery = app.buttons["place.openGallery"]
        if !gallery.isHittable { app.swipeUp() }
        XCTAssertTrue(gallery.waitForExistence(timeout: 5))
        gallery.tap()
        XCTAssertTrue(app.navigationBars["Gallery"].waitForExistence(timeout: 5))

        let photo = app.buttons["gallery.photo.6"]
        XCTAssertTrue(photo.waitForExistence(timeout: 5))
        photo.tap()
        XCTAssertTrue(app.staticTexts["gallery.preview.title"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.staticTexts["gallery.preview.title"].label, "Spice Bazaar")

        app.buttons["Done"].tap()
        XCTAssertTrue(photo.waitForExistence(timeout: 5))
        XCTAssertTrue(photo.isHittable)
        XCTAssertFalse(app.staticTexts["gallery.preview.title"].exists)
    }
}
