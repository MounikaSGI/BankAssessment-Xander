# Harbor Bank

A simplified retail banking iOS app built to demonstrate architecture, networking, navigation, and unit testing. It is not a production banking client.

## Features

- Native launch screen and in-app splash that transitions as soon as session restore finishes
- Mock login with validation (`testuser` / `Password123`)
- Home account summary using the public JSONPlaceholder Users API
- Locally mocked account type, masked number, and GBP balance
- Bottom tabs for Home, Payments, Cards, and Profile after login
- Bonus: logout, pull to refresh, account details, retry, session restore, dark mode, accessibility, and one UI test

## Architecture

The app follows **Clean Architecture** with **MVVM**:

| Layer | Responsibility |
| --- | --- |
| Domain | Entities, repository protocols, and use cases (`LoginUseCase`, `GetAccountSummaryUseCase`, session restore/logout) |
| Data | `URLSession` API client, DTO mapping, mock authentication, local account data, `UserDefaults` session store |
| Presentation | SwiftUI views and `ObservableObject` view models |
| App | Composition root (`AppContainer`) and session-driven root navigation |

Dependencies point inward: Presentation and Data depend on Domain protocols. `AppContainer` is the only place that constructs live implementations, using initializer injection.

## Technology choices

- **SwiftUI** for declarative screens, `TabView`, and `NavigationStack`
- **async/await** and `URLSession` instead of a third-party networking library
- **`ObservableObject`** view models with `@Published` state
- **Swift Testing** for unit tests with fakes, so tests do not hit the live network
- No extra packages; the project builds with Xcode and the system SDK

JSONPlaceholder has no banking fields, so the first returned user is treated as the signed-in customer. Account numbers and balances are local fixtures.

The Home view model is owned by the authenticated session. Switching tabs reuses cached customer data and does not repeat the Users API call. Pull to refresh and Retry fetch again.

Passwords are never persisted. Only the mock username is stored so a login session can be restored.

## Build and run

1. Open `Practice.xcodeproj` in Xcode 16 or later.
2. Select the **Practice** scheme and an iPhone simulator.
3. Run the app.
4. Sign in with **testuser** / **Password123**.

Command line:

```bash
xcodebuild -scheme Practice -destination 'platform=iOS Simulator,name=iPhone 16,OS=26.3.1' build
xcodebuild -scheme Practice -destination 'platform=iOS Simulator,name=iPhone 16,OS=26.3.1' test
```

## Tests

Unit tests cover:

- Valid login succeeds and stores the username
- Invalid credentials and empty fields return validation errors
- Successful customer retrieval and API failure
- Home loading/error state
- Cached summary is not fetched again when the same session revisits Home

The UI test covers validation, mock login, account summary, tab switching, and logout.

## Limitations

- Authentication is mocked; there is no real identity provider, token handling, or Keychain storage.
- Account data is static and not tied to the JSONPlaceholder user.
- Payments and Cards are placeholders.
- The Users API is a public demo endpoint and can fail or change independently of this app.
- Session restore stores only a username flag, which is enough for this mock but not for production security.
