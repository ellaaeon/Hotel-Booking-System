import 'package:flutter/material.dart';
import '../models/hotel.dart';
import 'hotel_details_page.dart';

class HotelListPage extends StatefulWidget {
  final VoidCallback onLoginRequired;

  const HotelListPage({super.key, required this.onLoginRequired});

  @override
  _HotelListPageState createState() => _HotelListPageState();
}

class _HotelListPageState extends State<HotelListPage> {
  List<Hotel> filteredHotels = [];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Initialize filteredHotels with all available hotels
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
                  Colors.black.withOpacity(0.5),
                  const Color.fromARGB(255, 26, 68, 25).withOpacity(0.7),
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
            // AppBar-style top section
            Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.1),
                          const Color.fromARGB(255, 26, 68, 25).withOpacity(0.9),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Hotels",
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.logout, color: Colors.grey),
                          onPressed: widget.onLoginRequired,
                        ),
                      ],
                    ),
                  ),

            const SizedBox(height: 16),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                onChanged: (value) {
                  searchQuery = value;
                  filterHotels();
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9),
                  hintText: 'Where are you going?',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Hotel List
            Expanded(
              child: ListView.builder(
                itemCount: filteredHotels.length,
                itemBuilder: (context, index) {
                  final hotel = filteredHotels[index];
                  return Card(
                    color: Colors.white.withOpacity(0.9),
                    margin: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.25,
                          child: Image.asset(
                            hotel.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        hotel.name,
                        style: const TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Text(
                        '${hotel.location} - \$${hotel.pricePerNight}/night',
                        style: const TextStyle(color: Colors.black87),
                      ),
                      trailing: const Icon(Icons.arrow_forward, color: Colors.black),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                HotelDetailsPage(hotel: hotel),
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
