import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class CustomerForm extends StatefulWidget {
  const CustomerForm({super.key});

  @override
  State<CustomerForm> createState() => _CustomerFormState();
}

class _CustomerFormState extends State<CustomerForm> {
  final service = FirestoreService();


  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cnicController = TextEditingController();

  Future<void> saveCustomer() async {
    await service.addCustomer(
      nameController.text,
      emailController.text,
      phoneController.text,
      addressController.text,
      cnicController.text,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Customer")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [

            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: addressController, decoration: const InputDecoration(labelText: "Address")),
            TextField(controller: cnicController, decoration: const InputDecoration(labelText: "CNIC")),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveCustomer,
              child: const Text("Save Customer"),
            )
          ],
        ),
      ),
    );
  }
}