import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Sanitize email for use as a Firestore document ID
  String sanitizeEmail(String email) {
    return email.replaceAll('@', '_at_').replaceAll('.', '_dot_');
  }

  /// Save user data in Firestore
  Future<void> saveUserData(String email) async {
    print("Saving user data for email: $email");
    try {
      String sanitizedEmail = sanitizeEmail(email);
      await _firestore.collection('users').doc(sanitizedEmail).set({
        'email': email,
        'lastLogin': FieldValue.serverTimestamp(),
      });
      print("User data saved successfully.");
    } catch (e) {
      print("Failed to save user data: $e");
      throw Exception('Failed to save user data.');
    }
  }
  

  /// Save guest information in Firestore
  Future<void> saveGuestInfo(String email, Map<String, dynamic> guestInfo) async {
    print("Saving guest information for email: $email");
    try {
      await _firestore.collection('guests').doc(email).set({
        ...guestInfo, // Include all guest info fields
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
      print("Guest information saved successfully.");
    } catch (e) {
      print("Failed to save guest information: $e");
      throw Exception('Failed to save guest information.');
    }
  }

  /// Retrieve guest information from Firestore
  Future<Map<String, dynamic>?> getGuestInfo(String email) async {
    try {
      DocumentSnapshot guestDoc = await _firestore.collection('guests').doc(email).get();

      if (guestDoc.exists) {
        return guestDoc.data() as Map<String, dynamic>?;
      } else {
        print("Guest data does not exist for email: $email");
        return null;
      }
    } catch (e) {
      print("Failed to retrieve guest information: $e");
      throw Exception('Failed to retrieve guest information.');
    }
  }

  /// Save booking data for a user
  Future<void> saveBooking(String email, Map<String, dynamic> bookingData) async {
    try {
      String sanitizedEmail = sanitizeEmail(email);
      await _firestore
          .collection('users')
          .doc(sanitizedEmail)
          .collection('bookings')
          .add(bookingData);
      print("Booking data saved successfully for email: $email");
    } catch (e) {
      print("Failed to save booking data: $e");
      throw Exception('Failed to save booking data.');
    }
  }

  /// Save booking data for a guest
  Future<void> saveGuestBooking(String email, Map<String, dynamic> bookingData) async {
  print('Saving booking data for: $email');
  print('Booking data: $bookingData');
  try {
    final guestRef = FirebaseFirestore.instance.collection('guests').doc(email);
    await guestRef.set({}, SetOptions(merge: true)); // Ensures the document exists
    await guestRef.collection('bookings').add(bookingData); // Adds data to subcollection
    print('Booking data saved successfully');
  } catch (e) {
    print('Error saving booking: $e');
  }
}


  /// Retrieve all bookings for a user
  Future<List<Map<String, dynamic>>> getBookings(String email) async {
    try {
      String sanitizedEmail = sanitizeEmail(email);
      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(sanitizedEmail)
          .collection('bookings')
          .get();

      return snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print("Failed to retrieve bookings: $e");
      throw Exception('Failed to retrieve bookings.');
    }
  }

  /// Retrieve all bookings for a guest
  Future<List<Map<String, dynamic>>> getGuestBookings(String email) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('guests')
          .doc(email)
          .collection('bookings')
          .get();

      return snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print("Failed to retrieve guest bookings: $e");
      throw Exception('Failed to retrieve guest bookings.');
    }
  }

  /// Delete a specific booking for a guest
  Future<void> deleteGuestBooking(String email, String bookingId) async {
    try {
      await _firestore
          .collection('guests')
          .doc(email)
          .collection('bookings')
          .doc(bookingId)
          .delete();
      print("Guest booking deleted successfully for email: $email, bookingId: $bookingId");
    } catch (e) {
      print("Failed to delete guest booking: $e");
      throw Exception('Failed to delete guest booking.');
    }
  }

  /// Update specific guest booking data
  Future<void> updateGuestBooking(
      String email, String bookingId, Map<String, dynamic> updatedData) async {
    try {
      await _firestore
          .collection('guests')
          .doc(email)
          .collection('bookings')
          .doc(bookingId)
          .update(updatedData);
      print("Guest booking updated successfully for email: $email, bookingId: $bookingId");
    } catch (e) {
      print("Failed to update guest booking: $e");
      throw Exception('Failed to update guest booking.');
    }
  }
}
