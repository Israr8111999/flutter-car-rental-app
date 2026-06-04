import 'package:flutter/material.dart';
import 'package:car_rental_app/services/firestore_service.dart';

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key});

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {

  final nameController = TextEditingController();
  final modelController = TextEditingController();
  final priceController = TextEditingController();

  final service = FirestoreService();

  void saveCar() async {

    await service.addCar(
      nameController.text,
      modelController.text,
      priceController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Car Added")),
    );

    nameController.clear();
    modelController.clear();
    priceController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Car")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Car Name",
              ),
            ),

            TextField(
              controller: modelController,
              decoration: const InputDecoration(
                labelText: "Model",
              ),
            ),

            TextField(
              controller: priceController,
              decoration: const InputDecoration(
                labelText: "Price Per Day",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveCar,
              child: const Text("Save Car"),
            ),
          ],
        ),
      ),
    );
  }
}