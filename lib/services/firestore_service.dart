import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference cars =
  FirebaseFirestore.instance.collection('cars');

  final CollectionReference bookings =
  FirebaseFirestore.instance.collection('bookings');
  final CollectionReference customers =
  FirebaseFirestore.instance.collection('customers');

  final CollectionReference payments =
  FirebaseFirestore.instance.collection('payments');

  // ADD CAR
  Future<void> addCar(String name, String model, String price) async {
    await cars.add({

        'name': name,
        'model': model,
        'price': price,
        'status': 'Available',

    });
  }

  // GET CARS
  Stream<QuerySnapshot> getCars() {
    return cars.snapshots();
  }

  // DELETE CAR
  Future<void> deleteCar(String id) async {
    await cars.doc(id).delete();
  }
  Future<void> updateCarStatus(
      String carId,
      String status,
      ) async {
    await cars.doc(carId).update({
      'status': status,
    });}

  // ✅ FIXED BOOK CAR (6 PARAMETERS)
  Future<void> bookCar(
      String cnic,
      String customerName,
      String carType,
      String cost,
      String bookingDate,
      String days,
      ) async {
    String bookingId =
        "B${DateTime.now().millisecondsSinceEpoch}";

    await bookings.add({
      'bookingId': bookingId,
      'cnic': cnic,
      'customerName': customerName,
      'carType': carType,
      'cost': cost,
      'bookingDate': bookingDate,
      'days': days,
      'timestamp': FieldValue.serverTimestamp(),
    });

    QuerySnapshot carQuery = await cars
        .where('name', isEqualTo: carType)
        .get();

    if (carQuery.docs.isNotEmpty) {
      await cars.doc(carQuery.docs.first.id).update({
        'status': 'Booked',
      });
    }
  }

  // GET BOOKINGS
  Stream<QuerySnapshot> getBookings() {
    return bookings.snapshots();

  }
  // ================= CUSTOMERS =================

// Add Customer
  Future<void> addCustomer(
      String name,
      String email,
      String phone,
      String address,
      String cnic,
      ) async {
    await customers.add({
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'cnic': cnic,
    });
  }

// Get Customers
  Stream<QuerySnapshot> getCustomers() {
    return customers.snapshots();
  }

// Delete Customer
  Future<void> deleteCustomer(String id) async {
    await customers.doc(id).delete();
  }

// ================= PAYMENTS =================

// Add Payment
  Future<void> addPayment(
      String customerId,
      String bookingId,
      String amount,
      String paymentDate,
      String paymentMethod,
      String status,
      ) async {

    String paymentId =
        "P${DateTime.now().millisecondsSinceEpoch}";

    await payments.add({
      'paymentId': paymentId,
      'customerId': customerId,
      'bookingId': bookingId,
      'amount': amount,
      'paymentDate': paymentDate,
      'paymentMethod': paymentMethod,
      'status': status,
    });
  }

// Get Payments
  Stream<QuerySnapshot> getPayments() {
    return payments.snapshots();
  }

// Delete Payment
  Future<void> deletePayment(String id) async {
    await payments.doc(id).delete();
  }
}