import SwiftUI

struct CardsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Cards",
                systemImage: "creditcard",
                description: Text("Card management will be available in a later release.")
            )
            .navigationTitle("Cards")
        }
    }
}

#Preview {
    CardsView()
}
