import SwiftUI

struct ExpenseListView: View {

    @StateObject private var viewModel = ExpenseListViewModel()
    @State private var showAddExpense = false

    var body: some View {
        NavigationView {
            List(viewModel.expenses) { expense in
                HStack {
                    Text(expense.title)
                    Spacer()
                    Text("€\(expense.amount)")
                }
            }
            .navigationTitle("Expenses")
            .toolbar {
                Button("Add") {
                    showAddExpense = true
                }
            }
            .sheet(isPresented: $showAddExpense) {
                AddExpenseView(viewModel: viewModel)
            }
        }
    }
}
