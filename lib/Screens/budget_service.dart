class BudgetService {
  static double monthlyBudget = 10000; // default budget

  static double getBudget() => monthlyBudget;

  static void setBudget(double value) {
    monthlyBudget = value;
  }
}
