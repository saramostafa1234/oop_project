
import 'dart:io';

import 'client.dart';
import 'my_oop_project.dart';
import 'saving_bank_account.dart';

class BankingSystem {
  late List<BankAccount> allAccounts;
  late List<Client> allClients;

  BankingSystem() {
    allAccounts = [];
    allClients = [];
  }

  void addDummyData() {
    for (int i = 0; i < 5; i++) {
      var owner = Client(
        name: "Client${i + 1}",
        address: "Cairo",
        phoneNumber: "01275592865",
      );
      BankAccount account = BankAccount(i * 1000);
      owner.account = account;
      account.owner = owner;
      allAccounts.add(account);
      allClients.add(owner);
    }
  }

  BankAccount? getAccountByID(int accountId) {
    for (var element in allAccounts) {
      if (element.accountID == accountId) {
        return element;
      }
    }
    return null;
  }

  void createAccount() {
    print("Enter client Name:");
    String name = stdin.readLineSync()!;
    print("Enter client Address:");
    String address = stdin.readLineSync()!;
    print("Enter client Phone Number:");
    String phoneNumber = stdin.readLineSync()!;

    var owner = Client(name: name, address: address, phoneNumber: phoneNumber);

    print("Select account type: ");
    print("1- Basic Account\n2- Savings Account");
    String option = stdin.readLineSync()!;
    late BankAccount account;

    print("Enter account Balance:");
    double balance = double.parse(stdin.readLineSync()!);

    if (option == "1") {
      account = BankAccount(balance);
    } else if (option == "2") {
      account = SavingBankAccount(balance);
    } else {
      print("Invalid option");
      return;
    }

    account.owner = owner;
    owner.account = account;
    allAccounts.add(account);
    allClients.add(owner);
    print("Account created successfully");
  }

  void showAllAccounts() {
    for (var element in allAccounts) {
      element.viewDetails();
      print("--------------------------");
    }
  }

  void showSpecificAccount() {
    print("Enter Client account Id: ");
    int accountId = int.parse(stdin.readLineSync()!);
    BankAccount? account = getAccountByID(accountId);
    if (account == null) {
      print("Account not found");
      return;
    }
    account.viewDetails();
  }

  void deleteAccount() {
    print("Enter Client account Id: ");
    int accountId = int.parse(stdin.readLineSync()!);
    BankAccount? account = getAccountByID(accountId);
    if (account == null) {
      print("Account not found");
      return;
    }
    allAccounts.remove(account);
    print("Account Deleted Successfully");
  }

  void withdraw() {
    print("Enter Client account Id: ");
    int accountId = int.parse(stdin.readLineSync()!);
    BankAccount? account = getAccountByID(accountId);
    if (account == null) {
      print("Account not found");
      return;
    }
    print("Please enter amount: ");
    double amount = double.parse(stdin.readLineSync()!);
    if (account.withdraw(amount)) {
      print("Transaction Successful");
    }
  }

  void deposit() {
    print("Enter Client account Id: ");
    int accountId = int.parse(stdin.readLineSync()!);
    BankAccount? account = getAccountByID(accountId);
    if (account == null) {
      print("Account not found");
      return;
    }
    print("Please enter amount: ");
    double amount = double.parse(stdin.readLineSync()!);
    if (account.deposite(amount)) {
      print("Transaction Successful");
    }
  }

  void showMenu() {
    addDummyData(); // علشان يبقى فيه داتا افتراضية

    while (true) {
      print('''\n==== Banking System Menu ====
1- Create account
2- Show all accounts
3- Show specific account
4- Delete account
5- Withdraw
6- Deposit
7- Exit
''');

      String option = stdin.readLineSync()!;

      if (option == "1") {
        createAccount();
      } else if (option == "2") {
        showAllAccounts();
      } else if (option == "3") {
        showSpecificAccount();
      } else if (option == "4") {
        deleteAccount();
      } else if (option == "5") {
        withdraw();
      } else if (option == "6") {
        deposit();
      } else if (option == "7") {
        print("Exiting...");
        return;
      } else {
        print("Invalid option");
      }
    }
  }
}
