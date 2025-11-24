class Expense {
  final double amount;
  final String category;
  final String note;

  Expense(this.amount, this.category, this.note);

  @override
  String toString() {
    return '$category - $amount - $note';
  }
}

class User {
  final String username;
  final String password;
  final List<Expense> expenses = [];
  Map<String, dynamic> settings = {};

  User(this.username, this.password);

  void addExpense(Expense expense) {
    expenses.add(expense);
  }

  List<Expense> get allExpenses => List.unmodifiable(expenses);
}

class UserManager {
  final List<User> _users = [];
  User? _currentUser;

  void register(String username, String password) {
    if (_users.any((u) => u.username == username)) {
      throw Exception('Username sudah dipakai');
    }
    _users.add(User(username, password));
  }

  bool login(String username, String password) {
    final user = _users.firstWhere(
      (u) => u.username == username && u.password == password,
      orElse: () => throw Exception('User tidak ditemukan'),
    );
    _currentUser = user;
    return true;
  }

  void logout() {
    _currentUser = null;
  }

  User? get currentUser => _currentUser;
}

class MultiUserExpenseManager {
  final UserManager userManager;

  MultiUserExpenseManager(this.userManager);

  void addExpense(double amount, String category, String note) {
    final user = userManager.currentUser;
    if (user == null) throw Exception('Belum login');
    user.addExpense(Expense(amount, category, note));
  }

  List<Expense> getExpenses() {
    final user = userManager.currentUser;
    if (user == null) throw Exception('Belum login');
    return user.allExpenses;
  }
}

void main() {
  final userManager = UserManager();
  final app = MultiUserExpenseManager(userManager);

  userManager.register('kiki', '12345');
  userManager.register('beni', 'abcde');

  userManager.login('kiki', '12345');
  app.addExpense(15000, 'Makanan', 'Nasi goreng');
  app.addExpense(5000, 'Transportasi', 'Ojol');

  print(app.getExpenses());

  userManager.logout();
}
