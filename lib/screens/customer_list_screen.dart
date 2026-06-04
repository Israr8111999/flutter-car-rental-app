import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';

class CustomerListScreen extends StatelessWidget {
  CustomerListScreen({super.key});

  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Customers")),

      body: StreamBuilder<QuerySnapshot>(
        stream: service.getCustomers(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {

              final customer = docs[index];

              return Card(
                child: ListTile(
                  title: Text(customer['name']),
                  subtitle: Text(customer['phone']),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      service.deleteCustomer(customer.id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}