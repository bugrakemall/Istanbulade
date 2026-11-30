import XCTest

final class WelcomeFlowUITests: XCTestCase {
    @MainActor
    func testShortDragStaysOnWelcomeAndFullDragOpensHome() throws {
        let app = XCUIApplication()
        app.launch()

        try dragWelcomeSlider(in: app, to: 0.50)
        XCTAssertTrue(app.sliders["welcome.slider"].exists)
        XCTAssertFalse(app.tabBars.buttons["Home"].exists)

        try enterHome(in: app)
        XCTAssertFalse(app.sliders["welcome.slider"].exists)
    }
}

// Aynı giriş hareketini diğer testler de kullanır.
@MainActor
func dragWelcomeSlider(in app: XCUIApplication, to horizontalPosition: CGFloat) throws {
    let slider = app.sliders["welcome.slider"]
    let readySlider = try XCTUnwrap(slider.waitForExistence(timeout: 10) ? slider : nil,
                                    "Giriş kaydırıcısı bulunamadı.")
    let start = readySlider.coordinate(withNormalizedOffset: CGVector(dx: 0.05, dy: 0.5))
    let end = readySlider.coordinate(withNormalizedOffset: CGVector(dx: horizontalPosition, dy: 0.5))
    start.press(forDuration: 0.15, thenDragTo: end)
}

@MainActor
func enterHome(in app: XCUIApplication) throws {
    try dragWelcomeSlider(in: app, to: 0.98)
    let home = app.tabBars.buttons["Home"]
    _ = try XCTUnwrap(home.waitForExistence(timeout: 5) ? home : nil, "Home açılmadı.")
}
