//
//  createExpenseView.swift
//  expenseTrackerAppPractice
//
//  Created by kj on 2/19/26.
//

import SwiftUI

struct CreateExpenseView: View {
	@State private var title: String = ""
	@State private var amount: Decimal = 0.0
	@State private var date: Date = Date()
	@State private var category: Category = .grocery
	
	@ObservedObject var vm: ExpenseViewModel
	@Environment(\.dismiss) private var dismiss
	
	var isFormValid: Bool {
		!title.trimmingCharacters(in: .whitespaces).isEmpty && amount > 0
	}
	
	var body: some View {
		NavigationStack {
			Form {
				Section("Details") {
					TextField("Title", text: $title)
					TextField("Amount", value: $amount, format: .currency(code: "USD"))
						.keyboardType(.decimalPad)
				}
				
				Section {
					DatePicker("Date", selection: $date, displayedComponents: .date)
					Picker("Category", selection: $category) {
						ForEach(Category.allCases, id: \.self) { category in
							Text(category.rawValue.capitalized)
						}
					}
				}
			}
			.navigationTitle("Add Expense")
			.navigationBarTitleDisplayMode(.inline)
			.toolbar {
				ToolbarItem(placement: .cancellationAction) {
					Button("Cancel") { dismiss() }
				}
				ToolbarItem(placement: .confirmationAction) {
					Button("Save") {
						vm.addExpense(title: title, amount: amount, category: category, date: date)
						dismiss()
					}
					.disabled(!isFormValid)
				}
			}
		}
	}
}
