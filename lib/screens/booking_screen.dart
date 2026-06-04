import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_rental_app/services/firestore_service.dart';
import 'booking_form.dart';

class BookingScreen extends StatelessWidget {
  BookingScreen({super.key});

  final FirestoreService service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bookings"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: service.getBookings(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No bookings found"),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final booking =
              docs[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: ListTile(
                  title: Text(
                    booking['customerName']?.toString() ?? 'No Name',
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Car: ${booking['carType']?.toString() ?? 'No Car'}",
                      ),
                      Text(
                        "Date: ${booking['bookingDate']?.toString() ?? 'N/A'}",
                      ),
                      Text(
                        "Days: ${booking['days']?.toString() ?? '0'}",
                      ),
                      Text(
                        "Cost: ${booking['cost']?.toString() ?? '0'}",
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const BookingForm(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}