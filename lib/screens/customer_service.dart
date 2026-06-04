import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerService {
  final customers = FirebaseFirestore.instance.collection("customers");

  addCustomer(String name, String phone, String cnic) {
    return customers.add({
      "name": name,
      "phone": phone,
      "cnic": cnic,
    });
  }

  Stream getCustomers() {
    return customers.snapshots();
  }
}