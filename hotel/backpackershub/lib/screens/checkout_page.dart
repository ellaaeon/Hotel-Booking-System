import 'package:flutter/material.dart';
import '../models/hotel.dart';
import 'package:intl/intl.dart';
import 'database.dart';

class CheckoutPage extends StatefulWidget {
  final Hotel hotel;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int guests;
  final int rooms;

  const CheckoutPage({
    super.key,
    required this.hotel,
    required this.checkInDate,
    required this.checkOutDate,
    required this.guests,
    required this.rooms,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool isProcessing = false;
  String selectedRoomType = "Standard";

  // Room type additional costs
  final Map<String, double> roomTypeCosts = {
    "Standard": 0.0,
    "Queen": 20.0,
    "King": 50.0,
    "Suite": 100.0,
  };

  // Controllers for personal information inputs
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController cardholderNameController =
      TextEditingController();

  final DatabaseService _databaseService = DatabaseService();

  @override
  void dispose() {
    // Dispose controllers to avoid memory leaks
    lastNameController.dispose();
    firstNameController.dispose();
    middleNameController.dispose();
    ageController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    cardholderNameController.dispose();
    super.dispose();
  }

  Future<void> simulatePayment() async {
    if (!validateInputs()) return;

    setState(() {
      isProcessing = true;
    });

    try {
      // Simulate a payment delay
      await Future.delayed(const Duration(seconds: 3));

      // Save booking details
      final bookingData = {
        'hotelName': widget.hotel.name,
        'location': widget.hotel.location,
        'checkInDate': widget.checkInDate.toIso8601String(),
        'checkOutDate': widget.checkOutDate.toIso8601String(),
        'totalNights': getTotalNights(),
        'guests': widget.guests,
        'rooms': widget.rooms,
        'totalCost': calculateTotalCost(),
        'roomType': selectedRoomType,
        'lastName': lastNameController.text.trim(),
        'firstName': firstNameController.text.trim(),
        'age': ageController.text.trim(),
      };

      // Save as a guest booking or user booking
      final String email =
          "Guest"; // Replace with the actual email or guest identifier
      await _databaseService.saveGuestBooking(email, bookingData);

      // Simulated success
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment successful! Booking confirmed.')),
      );

      // Navigate to the authorized hotel list page
      Navigator.pushNamedAndRemoveUntil(
          context, '/auth-home', (route) => false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment failed. Please try again.')),
      );
    } finally {
      setState(() {
        isProcessing = false;
      });
    }
  }

  bool validateInputs() {
    final String lastName = lastNameController.text.trim();
    final String firstName = firstNameController.text.trim();
    final String ageText = ageController.text.trim();

    if (lastName.isEmpty || firstName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please fill in your first and last name.')),
      );
      return false;
    }

    if (ageText.isEmpty ||
        int.tryParse(ageText) == null ||
        int.parse(ageText) < 18) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Please enter a valid age. You must be 18 or above.')),
      );
      return false;
    }

    // Skipping validation for payment details
    return true;
  }

  int getTotalNights() {
    return widget.checkOutDate.difference(widget.checkInDate).inDays;
  }

  double calculateTotalCost() {
    int nights = getTotalNights();
    double baseCost = widget.hotel.pricePerNight;
    double roomTypeCost = roomTypeCosts[selectedRoomType] ?? 0.0;

    // Total cost = (Base Cost + Room Type Cost) * Nights * Rooms
    double totalCost = (baseCost + roomTypeCost) * nights * widget.rooms;

    return totalCost;
  }

  @override
  Widget build(BuildContext context) {
    int totalNights = getTotalNights();
    double totalCost = calculateTotalCost();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildBookingSummaryCard(totalNights, totalCost),
              const SizedBox(height: 24),
              _buildPersonalInfoSection(),
              const SizedBox(height: 24),
              _buildRoomTypeSelector(),
              const SizedBox(height: 24),
              _buildPaymentSection(),
              const SizedBox(height: 24),
              _buildConfirmationButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        Image.asset(widget.hotel.imageUrl,
            fit: BoxFit.cover, height: 200, width: double.infinity),
        Container(
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: Text(
            'Checkout - ${widget.hotel.name}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingSummaryCard(int totalNights, double totalCost) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Booking Summary',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(),
            _buildSummaryRow('Check-in',
                DateFormat('MMM dd, yyyy').format(widget.checkInDate)),
            _buildSummaryRow('Check-out',
                DateFormat('MMM dd, yyyy').format(widget.checkOutDate)),
            _buildSummaryRow('Guests', '${widget.guests} guests'),
            _buildSummaryRow('Rooms', '${widget.rooms} rooms'),
            _buildSummaryRow('Total Nights', '$totalNights nights'),
            const Divider(),
            _buildSummaryRow('Total', '\$${totalCost.toStringAsFixed(2)}',
                isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Theme.of(context).primaryColor : null,
            ),
          ),
        ],
      ),
    );
  }

 Widget _buildPersonalInfoSection() {
  return Card(
    margin: const EdgeInsets.all(16),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: lastNameController,
            decoration: InputDecoration(
              labelText: 'Last Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: firstNameController,
            decoration: InputDecoration(
              labelText: 'First Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: middleNameController,
            decoration: InputDecoration(
              labelText: 'Middle Name (Optional)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: ageController,
            decoration: InputDecoration(
              labelText: 'Age',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.cake),
            ),
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    ),
  );
}
Widget _buildRoomTypeSelector() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Room Type',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: roomTypeCosts.keys.map((roomType) {
          bool isSelected = roomType == selectedRoomType;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedRoomType = roomType;
              });
            },
            child: Card(
              elevation: isSelected ? 8 : 2,
              color: isSelected ? Colors.blue[50] : Colors.white,
              child: Container(
                width: 150,
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'images/$roomType.jpg',
                      height: 80,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      roomType,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.blue : Colors.black,
                      ),
                    ),
                    Text(
                      '+\$${roomTypeCosts[roomType]!.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 14,
                        color: isSelected ? Colors.blue : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ],
  );
}

Widget _buildPaymentSection() {
  return Card(
    margin: const EdgeInsets.all(16),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: cardNumberController,
            decoration: InputDecoration(
              labelText: 'Card Number',
              hintText: '1234 5678 9012 3456',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.credit_card),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: expiryDateController,
                  decoration: InputDecoration(
                    labelText: 'Expiry Date',
                    hintText: 'MM/YY',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.date_range),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: cvvController,
                  decoration: InputDecoration(
                    labelText: 'CVV',
                    hintText: '123',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: cardholderNameController,
            decoration: InputDecoration(
              labelText: 'Cardholder Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget _buildConfirmationButton() {
  return Center(
    child: isProcessing
        ? const CircularProgressIndicator()
        : SizedBox(
            width: double.infinity, 
            child: ElevatedButton.icon(
              onPressed: simulatePayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              icon: const Icon(Icons.check, size: 24),
              label: const Text('Confirm Payment', style: TextStyle(color: Colors.white)),
            ),
          ),
  );
}
}
