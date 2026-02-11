import SwiftUI

struct AddExpenseView: View {

    @ObservedObject var viewModel: ExpenseListViewModel

    @State private var title: String = ""
    @State private var amount: String = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("Title", text: $title)

                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)

                Button("Save") {
                    // ❌ Force unwrap
                    // ❌ No validation
                    let value = Double(amount)
                    viewModel.addExpense(title: title, amount: value!)
                }
            }
            .navigationTitle("Add Expense")
        }
    }
}
