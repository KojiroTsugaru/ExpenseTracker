//
//  ExpenseViewModel.swift
//  expenseTrackerAppPractice
//
//  Created by kj on 2/19/26.
//

import Combine
import Foundation
import SwiftUI

@MainActor
class ExpenseViewModel: ObservableObject {
	@Published var expenses: [Expense] = []
	@Published var selectedCategory: Category? = nil
	
	var filteredExpenses: [Expense] {
		expenses
			.filter { selectedCategory == nil || $0.category == selectedCategory }
			.sorted { $0.date > $1.date }
	}
	
	var totalExpense: Decimal {
		expenses.reduce(0) { $0 + $1.amount }
	}
	
	func addExpense(title: String, amount: Decimal, category: Category, date: Date) {
		let expense = Expense(title: title, amount: amount, category: category, date: date)
		expenses.append(expense)
	}
	
	func removeExpense(offset: IndexSet) {
		expenses.remove(atOffsets: offset)
	}
}
