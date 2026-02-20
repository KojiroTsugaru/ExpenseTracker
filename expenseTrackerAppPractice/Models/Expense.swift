//
//  Expense .swift
//  expenseTrackerAppPractice
//
//  Created by kj on 2/19/26.
//

import Foundation

struct Expense: Identifiable {
	var id = UUID()
	var title: String
	var amount: Decimal
	var category: Category
	var date: Date
}
