import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/income_model.dart';

class IncomeController extends GetxController {
  final _storage = GetStorage();
  final _storageKeyIncomes = 'incomes_data';
  final _storageKeyGoal = 'monthly_goal';

  // State Variables
  final RxList<Income> incomes = <Income>[].obs;
  final RxDouble monthlyGoal = 3000.0.obs;

  // Filter States
  final RxString selectedCategoryFilter = 'All'.obs;
  final RxString selectedPeriodFilter = 'Month'.obs; // All, Week, Month, Year
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFromStorage();
  }

  // Load persistent data
  void _loadFromStorage() {
    // Load Goal
    if (_storage.hasData(_storageKeyGoal)) {
      monthlyGoal.value = _storage.read<double>(_storageKeyGoal) ?? 3000.0;
    }

    // Load Incomes
    if (_storage.hasData(_storageKeyIncomes)) {
      final List<dynamic> rawList = _storage.read<List<dynamic>>(_storageKeyIncomes) ?? [];
      incomes.assignAll(rawList.map((item) {
        if (item is String) {
          return Income.fromJson(item);
        } else {
          // If stored as Map
          return Income.fromMap(Map<String, dynamic>.from(item));
        }
      }).toList());
    }
  }

  // Save persistent data
  void _saveToStorage() {
    final List<Map<String, dynamic>> mapList = incomes.map((income) => income.toMap()).toList();
    _storage.write(_storageKeyIncomes, mapList);
  }

  // CRUD Operations
  void addIncome(Income income) {
    incomes.add(income);
    incomes.sort((a, b) => b.date.compareTo(a.date)); // Keep latest first
    _saveToStorage();
  }

  void updateIncome(Income updatedIncome) {
    final index = incomes.indexWhere((element) => element.id == updatedIncome.id);
    if (index != -1) {
      incomes[index] = updatedIncome;
      incomes.sort((a, b) => b.date.compareTo(a.date));
      _saveToStorage();
    }
  }

  void deleteIncome(String id) {
    incomes.removeWhere((element) => element.id == id);
    _saveToStorage();
  }

  void setMonthlyGoal(double goal) {
    monthlyGoal.value = goal;
    _storage.write(_storageKeyGoal, goal);
  }

  void clearAllData() {
    incomes.clear();
    _storage.remove(_storageKeyIncomes);
  }

  // Calculated Getters
  double get totalIncome {
    return incomes.fold(0.0, (sum, item) => sum + item.amount);
  }

  // Filtered income for the current calendar month
  double get incomeThisMonth {
    final now = DateTime.now();
    return incomes
        .where((item) => item.date.month == now.month && item.date.year == now.year)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Goal Progress (0.0 to 1.0+)
  double get goalProgress {
    if (monthlyGoal.value <= 0.0) return 0.0;
    return incomeThisMonth / monthlyGoal.value;
  }

  // Filtered Incomes List based on Category, Period, and Search
  List<Income> get filteredIncomes {
    final now = DateTime.now();
    
    return incomes.where((item) {
      // 1. Search Query Filter
      if (searchQuery.value.isNotEmpty) {
        final query = searchQuery.value.toLowerCase();
        final matchesSource = item.source.toLowerCase().contains(query);
        final matchesCategory = item.category.toLowerCase().contains(query);
        final matchesDesc = item.description.toLowerCase().contains(query);
        if (!matchesSource && !matchesCategory && !matchesDesc) {
          return false;
        }
      }

      // 2. Category Filter
      if (selectedCategoryFilter.value != 'All') {
        if (item.category.toLowerCase() != selectedCategoryFilter.value.toLowerCase()) {
          return false;
        }
      }

      // 3. Period Filter
      if (selectedPeriodFilter.value == 'Week') {
        // Within past 7 days
        final difference = now.difference(item.date).inDays;
        if (difference < 0 || difference >= 7) {
          return false;
        }
      } else if (selectedPeriodFilter.value == 'Month') {
        // Current calendar month
        if (item.date.month != now.month || item.date.year != now.year) {
          return false;
        }
      } else if (selectedPeriodFilter.value == 'Year') {
        // Current calendar year
        if (item.date.year != now.year) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  // Sum by Category
  Map<String, double> get categoryTotals {
    final Map<String, double> totals = {};
    // Calculate for filtered or current month depending on dashboard needs.
    // Let's base it on current month for a cleaner dashboard overview.
    final now = DateTime.now();
    final currentMonthIncomes = incomes.where((item) => item.date.month == now.month && item.date.year == now.year);

    for (var item in currentMonthIncomes) {
      totals[item.category] = (totals[item.category] ?? 0.0) + item.amount;
    }
    return totals;
  }

  // Calculate monthly stats for the last 6 months (for chart)
  Map<String, double> get monthlyTrend {
    final Map<String, double> trend = {};
    final now = DateTime.now();
    final List<String> monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    // Initialize past 6 months
    for (int i = 5; i >= 0; i--) {
      final targetDate = DateTime(now.year, now.month - i, 1);
      final key = "${monthNames[targetDate.month - 1]} ${targetDate.year.toString().substring(2)}";
      trend[key] = 0.0;
    }

    for (var item in incomes) {
      final itemDate = item.date;
      for (int i = 5; i >= 0; i--) {
        final targetDate = DateTime(now.year, now.month - i, 1);
        if (itemDate.month == targetDate.month && itemDate.year == targetDate.year) {
          final key = "${monthNames[targetDate.month - 1]} ${targetDate.year.toString().substring(2)}";
          trend[key] = (trend[key] ?? 0.0) + item.amount;
          break;
        }
      }
    }
    return trend;
  }
}
