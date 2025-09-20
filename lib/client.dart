


import 'my_oop_project.dart';

class Client {
  String address, name, phoneNumber;
  late BankAccount account;

  Client({
    required this.name,
    required this.address,
    required this.phoneNumber,
  });

  void viewDetails() {
    print("Name: $name");
    print("Address: $address");
    print("Phone number: $phoneNumber");
  }
}

