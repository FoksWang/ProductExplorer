import XCTest

final class ProductExplorerUITests: XCTestCase {

    @MainActor
    func testTogglesThemeAndOpensProductDetails() {
        let app = XCUIApplication()
        app.launch()

        // Toggle theme
        let button = app.buttons["themeToggle"]
        XCTAssertTrue(button.waitForExistence(timeout: 5))

        let initialLabel = button.label

        button.tap()
        XCTAssertNotEqual(button.label, initialLabel)

        button.tap()
        XCTAssertTrue(
            button.wait(for: \.label, toEqual: initialLabel, timeout: 5)
        )

        // Open product details
        let predicate = NSPredicate(
            format: "identifier BEGINSWITH 'productRow_'"
        )

        let row = app.buttons.matching(predicate).firstMatch

        XCTAssertTrue(row.waitForExistence(timeout: 10))
        row.tap()

        let title = app.staticTexts["productDetailTitle"]

        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertFalse(title.label.isEmpty)
    }
}
