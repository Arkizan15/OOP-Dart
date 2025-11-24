class BudgetManager {
  final Map<String, double> _budgetPerCategory = {};
  final Map<String, double> _spentPerCategory = {};

  void setBudget(String category, double amount) {
    _budgetPerCategory[category] = amount;
  }

  double getBudget(String category) {
    return _budgetPerCategory[category] ?? 0;
  }

  void addSpending(String category, double amount) {
    _spentPerCategory[category] = (_spentPerCategory[category] ?? 0) + amount;
  }

  double getSpent(String category) {
    return _spentPerCategory[category] ?? 0;
  }

  bool isOverLimit(String category) {
    return getSpent(category) > getBudget(category);
  }

  bool isNearLimit(String category) {
    final budget = getBudget(category);
    if (budget == 0) return false;
    return getSpent(category) >= budget * 0.8;
  }

  void printBudgetReport() {
    print('=== Laporan Budget ===\n');
    if (_budgetPerCategory.isEmpty) {
      print('Belum ada budget ditetapkan.\n');
      return;
    }

    _budgetPerCategory.forEach((category, budget) {
      final spent = getSpent(category);
      print('- $category');
      print('  Budget: \$${budget.toStringAsFixed(2)}');
      print('  Terpakai: \$${spent.toStringAsFixed(2)}');

      if (spent > budget) {
        print('  ⚠️ Melebihi limit!');
      } else if (spent >= budget * 0.8) {
        print('  ⚠️ Hampir mencapai limit!');
      }
      print('');
    });
  }
}
