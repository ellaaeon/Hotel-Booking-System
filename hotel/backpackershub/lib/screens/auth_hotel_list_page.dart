import 'package:flutter/material.dart';
import '../models/hotel.dart';
import 'auth_hotel_details_page.dart';

class AuthHotelListPage extends StatefulWidget {
  const AuthHotelListPage({super.key});

  @override
  State<AuthHotelListPage> createState() => _AuthHotelListPageState();
}

class _AuthHotelListPageState extends State<AuthHotelListPage> {
  List<Hotel> filteredHotels = [];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    filteredHotels = hotels;
  }

  void filterHotels() {
    setState(() {
      filteredHotels = hotels.where((hotel) {
        return hotel.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
            hotel.location.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    });
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(
  title: const Text(
    'Hotels',
    style: TextStyle(
      fontSize: 35, // Font size for the title
      fontWeight: FontWeight.bold, // Optional: Makes the font bold
      color: Colors.white, // Font color for the title
    ),
  ),
  backgroundColor: Colors.transparent, // Make the background transparent for gradient effect
  elevation: 0, // Optional: Removes the shadow for a cleaner look
  flexibleSpace: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Colors.black.withOpacity(0.6), // Top color with opacity
          const Color.fromARGB(255, 26, 68, 25).withOpacity(0.9), // Bottom color with opacity
        ],
        begin: Alignment.topCenter, // Gradient starts from top
        end: Alignment.bottomCenter, // Gradient ends at bottom
      ),
    ),
  ),
  actions: [
    IconButton(
      icon: const Icon(
        Icons.logout,
        color: Colors.grey, // Icon color
      ),
      onPressed: () {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/login',
          (route) => false,
        );
      },
    ),
  ],
),

    body: Stack(
      fit: StackFit.expand, // Ensure the stack fills the screen
      children: [
        // Background image
        Positioned.fill(
          child: Image.asset(
            'images/front.jpg', // Replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        // Gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.6),
                  const Color.fromARGB(255, 26, 68, 25).withOpacity(0.9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        // Main content above the background and gradient overlay
        Column(
          children: [
            // Search Bar
           Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                      onChanged: (value) {
                        searchQuery = value;
                        filterHotels();
                      },
                      decoration: InputDecoration(
                        hintText: 'Where are you going?',
                        hintStyle: const TextStyle(color: Colors.black), // Hint text color
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.grey, // Prefix icon color
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.8), // Background color
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(color: Colors.white, width: 1), // Border color
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(color: Colors.white, width: 1), // Border color when enabled
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(color: Colors.black, width: 1), // Border color when focused
                        ),
                      ),
                    ),
                  ),

            const SizedBox(height: 10),
            // Hotel List
            Expanded(
              child: ListView.builder(
                itemCount: filteredHotels.length,
                itemBuilder: (context, index) {
                  final hotel = filteredHotels[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.25,
                        child: Image.asset(hotel.imageUrl, fit: BoxFit.cover),
                      ),
                      title: Text(hotel.name),
                      subtitle:
                          Text('${hotel.location} - \$${hotel.pricePerNight}/night'),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AuthHotelDetailsPage(hotel: hotel),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

}
