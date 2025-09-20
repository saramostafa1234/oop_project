
import 'client.dart';

class BankAccount {
  static int counter = 1000;

  late int accountID;
  late double balance;
  late Client owner;

  BankAccount([this.balance = 0]) {
    accountID = counter;
    counter++;
  }

  bool withdraw(double amount) {
    if (amount < 0) {
      print('Error: invalid value');
      return false;
    }
    if (amount > balance) {
      print("Error: insufficient balance");
      return false;
    }
    balance -= amount;
    return true;
  }

  bool deposite(double amount) {
    if (amount < 0) {
      print('Error: invalid value');
      return false;
    }
    balance += amount;
    return true;
  }

  void viewDetails() {
    print("Basic Bank Account");
    print("AccountId: $accountID");
    print("AccountBalance: $balance");
    owner.viewDetails();
  }
}
