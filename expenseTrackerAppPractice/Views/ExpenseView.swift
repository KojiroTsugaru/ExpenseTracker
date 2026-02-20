//
//  ContentView.swift
//  expenseTrackerAppPractice
//
//  Created by kj on 2/19/26.
//

import SwiftUI

struct ExpenseView: View {
	@StateObject private var vm = ExpenseViewModel()
	@State private var showCreateSheet: Bool = false
	
	var body: some View {
		NavigationStack {
			VStack(alignment: .leading, spacing: 0) {
				HStack {
					Text("Total: \(vm.totalExpense, format: .currency(code: "USD"))")
						.font(.largeTitle)
						.fontWeight(.bold)
						.padding()
					Spacer()
					Picker("Category", selection: $vm.selectedCategory) {
						Text("All").tag(Category?.none)
						ForEach(Category.allCases, id: \.self) { category in
							Text(category.rawValue.capitalized).tag(Optional(category))
						}
					}
					.pickerStyle(.menu)
					.padding(.horizontal)
				}
				
				if vm.expenses.isEmpty {
					ContentUnavailableView(
						"No Expenses",
						systemImage: "dollarsign.circle",
						description: Text("Tap + to add your first expense")
					)
				} else {
					List {
						ForEach(vm.filteredExpenses) { e in
							ExpenseListRowView(expense: e)
						}
						.onDelete { offset in
							vm.removeExpense(offset: offset)
						}
					}
				}
			}
			.toolbar {
				ToolbarItem(placement: .topBarTrailing) {
					Button {
						showCreateSheet = true
					} label: {
						Image(systemName: "plus.circle.fill")
							.resizable()
							.frame(width: 36, height: 36)
							.foregroundStyle(.blue)
					}
				}
			}
		}
		.sheet(isPresented: $showCreateSheet) {
			CreateExpenseView(vm: vm)
		}
	}
}

#Preview {
	ExpenseView()
}
