import Combine
import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case loaded(AccountSummary)
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    private let getAccountSummaryUseCase: GetAccountSummaryUseCase
    private var hasLoadedSuccessfully = false

    init(getAccountSummaryUseCase: GetAccountSummaryUseCase) {
        self.getAccountSummaryUseCase = getAccountSummaryUseCase
    }

    var customer: Customer? {
        if case .loaded(let summary) = state {
            return summary.customer
        }
        return nil
    }

    func loadIfNeeded() async {
        guard !hasLoadedSuccessfully else { return }
        await load(force: false)
    }

    func refresh() async {
        await load(force: true)
    }

    private func load(force: Bool) async {
        if !force, hasLoadedSuccessfully {
            return
        }

        if case .loading = state {
            return
        }

        state = .loading

        do {
            let summary = try await getAccountSummaryUseCase.execute()
            state = .loaded(summary)
            hasLoadedSuccessfully = true
        } catch {
            hasLoadedSuccessfully = false
            state = .failed(error.localizedDescription)
        }
    }
}
