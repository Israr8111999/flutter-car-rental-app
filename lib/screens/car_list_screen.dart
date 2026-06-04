import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_rental_app/services/firestore_service.dart';
import 'booking_form.dart';

class CarListScreen extends StatelessWidget {

  CarListScreen({super.key});

  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cars")),

      body: StreamBuilder<QuerySnapshot>(
        stream: service.getCars(),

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

              final car = docs[index];

              return Card(
                child: ListTile(
                  title: Text(car['name']),
                  subtitle: Text(
                    "${car['model']} - ${car['price']}\nStatus: ${car.data().toString().contains('status') ? car['status'] : 'Available'}",
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.assignment_return),
                        onPressed: () {
                          service.updateCarStatus(
                            car.id,
                            'Available',
                          );
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.book_online),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BookingForm()
                            ),
                          );
                        },
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          service.updateCarStatus(
                            car.id,
                            value,
                          );
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: "Available",
                            child: Text("Available"),
                          ),
                          PopupMenuItem(
                            value: "Booked",
                            child: Text("Booked"),
                          ),
                          PopupMenuItem(
                            value: "Returned",
                            child: Text("Returned"),
                          ),
                        ],
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          service.deleteCar(car.id);
                        },
                      ),
                    ],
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