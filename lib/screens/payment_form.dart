import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class PaymentForm extends StatefulWidget {
  const PaymentForm({super.key});

  @override
  State<PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends State<PaymentForm> {
  final service = FirestoreService();

  final customerIdController = TextEditingController();
  final bookingIdController = TextEditingController();
  final amountController = TextEditingController();
  final dateController = TextEditingController();

  String method = "Cash";
  String status = "Paid";

  Future<void> savePayment() async {
    await service.addPayment(
      customerIdController.text,
      bookingIdController.text,
      amountController.text,
      dateController.text,
      method,
      status,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Saved")),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    customerIdController.dispose();
    bookingIdController.dispose();
    amountController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Payment")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            TextField(
              controller: customerIdController,
              decoration: const InputDecoration(
                labelText: "Customer ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: bookingIdController,
              decoration: const InputDecoration(
                labelText: "Booking ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: amountController,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 10),

            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: "Payment Date",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: method,
              decoration: const InputDecoration(
                labelText: "Payment Method",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Cash",
                  child: Text("Cash"),
                ),
                DropdownMenuItem(
                  value: "Card",
                  child: Text("Card"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  method = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: savePayment,
                child: const Text("Save Payment"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}