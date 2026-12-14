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

    @MainActor
    private func enterHome(in app: XCUIApplication) throws {
        let slider = app.sliders["welcome.slider"]
        let readySlider = try XCTUnwrap(slider.waitForExistence(timeout: 10) ? slider : nil,
                                       "Giriş kaydırıcısı bulunamadı.")
        let start = readySlider.coordinate(withNormalizedOffset: CGVector(dx: 0.05, dy: 0.5))
        let end = readySlider.coordinate(withNormalizedOffset: CGVector(dx: 0.98, dy: 0.5))
        start.press(forDuration: 0.15, thenDragTo: end)

        let home = app.tabBars.buttons["Home"]
        _ = try XCTUnwrap(home.waitForExistence(timeout: 5) ? home : nil, "Home açılmadı.")
    }
}

extension GalleryUITests {
    // Yardımcı: bir öğenin ekrandan kaybolmasını belirtilen süre kadar bekler.
    @MainActor
    private func waitForDisappearance(of element: XCUIElement, timeout: TimeInterval) -> Bool {
        let gone = XCTNSPredicateExpectation(predicate: NSPredicate(format: "exists == false"),
                                             object: element)
        return XCTWaiter().wait(for: [gone], timeout: timeout) == .completed
    }
}
