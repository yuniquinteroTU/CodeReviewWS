import Foundation

struct Expense: Identifiable {
    let id = UUID()
    let title: String
    let amount: Double
}
