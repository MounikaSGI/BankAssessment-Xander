import SwiftUI

struct PaymentsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Payments",
                systemImage: "arrow.left.arrow.right",
                description: Text("Payments will be available in a later release.")
            )
            .navigationTitle("Payments")
        }
    }
}

#Preview {
    PaymentsView()
}
