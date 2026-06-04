import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_rental_app/services/firestore_service.dart';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final TextEditingController cnicController = TextEditingController();
  final TextEditingController customerNameController =
  TextEditingController();
  final TextEditingController costController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController daysController = TextEditingController();

  final FirestoreService service = FirestoreService();

  String? selectedCar;
  bool isLoading = false;

  Future<void> bookNow() async {
    if (selectedCar == null ||
        cnicController.text.isEmpty ||
        customerNameController.text.isEmpty ||
        costController.text.isEmpty ||
        dateController.text.isEmpty ||
        daysController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await service.bookCar(
        cnicController.text,
        customerNameController.text,
        selectedCar!,
        costController.text,
        dateController.text,
        daysController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Booking Saved Successfully"),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    cnicController.dispose();
    customerNameController.dispose();
    costController.dispose();
    dateController.dispose();
    daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Car"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: service.getCars(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                final cars = snapshot.data!.docs;

                return DropdownButtonFormField<String>(
                  value: selectedCar,
                  decoration: const InputDecoration(
                    labelText: "Select Car",
                    border: OutlineInputBorder(),
                  ),
                  items: cars.map((car) {
                    final data =
                    car.data() as Map<String, dynamic>;

                    return DropdownMenuItem<String>(
                      value: data['name'].toString(),
                      child: Text(
                        data['name'].toString(),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCar = value;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cnicController,
              decoration: const InputDecoration(
                labelText: "CNIC",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: customerNameController,
              decoration: const InputDecoration(
                labelText: "Customer Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: costController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Cost",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: "Booking Date",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: daysController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Days",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : bookNow,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Confirm Booking"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}