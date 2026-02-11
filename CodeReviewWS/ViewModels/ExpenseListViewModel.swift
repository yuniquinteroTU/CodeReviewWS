import Foundation
import Combine

final class ExpenseListViewModel: ObservableObject {

    @Published var expenses: [Expense] = []

    func addExpense(title: String, amount: Double) {
        // ❌ No validation
        // ❌ No error handling
        let expense = Expense(title: title, amount: amount)
        expenses.append(expense)
    }
}
