//
//  ExpenseListRowView.swift
//  expenseTrackerAppPractice
//
//  Created by kj on 2/19/26.
//

import SwiftUI

struct ExpenseListRowView: View {
	let expense: Expense
	
    var body: some View {
		HStack {
			Text(expense.title)
				.fontWeight(.semibold)
			
			Text(expense.category.rawValue)
				.font(.caption2)
			
			Text(expense.date.formatted(date: .abbreviated, time: .shortened))
				.font(.caption)
				.foregroundStyle(.secondary)
			
			Spacer()
			Text(expense.amount, format: .currency(code: "USD"))
		}
    }
}

#Preview {
	ExpenseListRowView(expense: Constant.mockExpense)
}
