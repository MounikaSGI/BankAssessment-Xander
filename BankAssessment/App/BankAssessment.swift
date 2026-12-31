import SwiftUI

@main
struct BankAssessment: App {
    @State private var session: AppSessionController

    init() {
        if ProcessInfo.processInfo.arguments.contains("-resetSession") {
            UserDefaultsSessionRepository().clear()
        }
        _session = State(initialValue: AppSessionController(container: .live()))
    }

    var body: some Scene {
        WindowGroup {
            AppRootView(session: session)
        }
    }
}
