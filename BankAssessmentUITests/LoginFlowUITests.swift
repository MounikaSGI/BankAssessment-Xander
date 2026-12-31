import XCTest

final class LoginFlowUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testInvalidLoginShowsErrorAndValidLoginShowsTabs() throws {
        let app = XCUIApplication()
        app.launchArguments.append("-resetSession")
        app.launch()

        let loginButton = app.buttons["Login"]
        XCTAssertTrue(loginButton.waitForExistence(timeout: 5))

        loginButton.tap()
        XCTAssertTrue(app.staticTexts["Error: Enter your username."].waitForExistence(timeout: 2))

        let usernameField = app.textFields["Username"]
        let passwordField = app.secureTextFields["Password"]
        usernameField.tap()
        usernameField.typeText("testuser")
        passwordField.tap()
        passwordField.typeText("Password123")
        loginButton.tap()

        XCTAssertTrue(app.tabBars.buttons["Home"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.tabBars.buttons["Payments"].exists)
        XCTAssertTrue(app.tabBars.buttons["Cards"].exists)
        XCTAssertTrue(app.tabBars.buttons["Profile"].exists)

        XCTAssertTrue(app.descendants(matching: .any)["welcomeMessage"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["Current Account"].exists)
        XCTAssertTrue(app.staticTexts["Savings Account"].exists)
        XCTAssertTrue(app.staticTexts["Credit Card"].exists)

        app.tabBars.buttons["Payments"].tap()
        XCTAssertTrue(app.navigationBars["Payments"].waitForExistence(timeout: 2))

        app.tabBars.buttons["Cards"].tap()
        XCTAssertTrue(app.navigationBars["Cards"].waitForExistence(timeout: 2))

        app.tabBars.buttons["Profile"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["profileCustomer"].waitForExistence(timeout: 5))
        app.buttons["Log out"].tap()
        XCTAssertTrue(app.buttons["Login"].waitForExistence(timeout: 5))
    }
}
