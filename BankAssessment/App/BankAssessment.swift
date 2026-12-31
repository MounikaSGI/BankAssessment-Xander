import SwiftUI

@main
struct BankAssessment: App {
    @StateObject private var session: AppSessionController

    init() {
        if ProcessInfo.processInfo.arguments.contains("-resetSession") {
            UserDefaultsSessionRepository().clear()
        }
        _session = StateObject(wrappedValue: AppSessionController(container: .live()))
    }

    var body: some Scene {
        WindowGroup {
            AppRootView(session: session)
        }
    }
}
