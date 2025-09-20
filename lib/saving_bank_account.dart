
import 'my_oop_project.dart';

class SavingBankAccount extends BankAccount {
  late double minimumBalance;

  SavingBankAccount(double balance) : super(balance) {
    minimumBalance = 1000;
  }

  @override
  bool withdraw(double amount) {
    if (balance - amount < minimumBalance) {
      print("Error: balance must be >= minimum balance");
      return false;
    }
    return super.withdraw(amount);
  }

  @override
  bool deposite(double amount) {
    if (amount < 100) {
      print("Error: amount must be >= 100");
      return false;
    }
    return super.deposite(amount);
  }

  @override
  void viewDetails() {
    print("Saving Bank Account");
    print("AccountId: $accountID");
    print("AccountBalance: $balance");
    owner.viewDetails();
  }
}
