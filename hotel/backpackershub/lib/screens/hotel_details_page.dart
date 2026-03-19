import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../models/hotel.dart';
import 'checkout_page.dart';
import 'login_page.dart';

class HotelDetailsPage extends StatefulWidget {
  final Hotel hotel;
  const HotelDetailsPage({super.key, required this.hotel});

  @override
  State<HotelDetailsPage> createState() => _HotelDetailsPageState();
}

class _HotelDetailsPageState extends State<HotelDetailsPage> {
  DateTime? checkInDate;
  DateTime? checkOutDate;
  int guests = 1;
  int rooms = 1;
  bool isLoggedIn = false;
  bool isDescriptionExpanded = false;
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentImageIndex = 0;

  Future<void> selectDateRange(BuildContext context) async {
    DateTimeRange? dateRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (dateRange != null) {
      setState(() {
        checkInDate = dateRange.start;
        checkOutDate = dateRange.end;
      });
    }
  }

 void selectGuestsAndRooms() {
  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter dialogSetState) {
          return AlertDialog(
            title: const Text('Guests and Rooms'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Guests:'),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            if (guests > 1) {
                              dialogSetState(() => guests--);
                            }
                          },
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (Widget child, Animation<double> animation) {
                            return ScaleTransition(scale: animation, child: child);
                          },
                          child: Text(
                            guests.toString(),
                            key: ValueKey<int>(guests),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            dialogSetState(() => guests++);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Rooms:'),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            if (rooms > 1) {
                              dialogSetState(() => rooms--);
                            }
                          },
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (Widget child, Animation<double> animation) {
                            return ScaleTransition(scale: animation, child: child);
                          },
                          child: Text(
                            rooms.toString(),
                            key: ValueKey<int>(rooms),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            dialogSetState(() => rooms++);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  setState(() {}); // Update parent widget
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    },
  );
}

  void proceedToCheckout() {
    if (checkInDate == null || checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select check-in and check-out dates.')),
      );
      return;
    }

    if (!isLoggedIn) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(
            onLoginSuccess: () {
              // Navigate to checkout after login
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutPage(
                    hotel: widget.hotel,
                    checkInDate: checkInDate!,
                    checkOutDate: checkOutDate!,
                    guests: guests,
                    rooms: rooms,
                  ),
                ),
              );
            },
          ),
        ),
      );
    } else {
      // Directly proceed to checkout
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CheckoutPage(
            hotel: widget.hotel,
            checkInDate: checkInDate!,
            checkOutDate: checkOutDate!,
            guests: guests,
            rooms: rooms,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildHeroSection(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildPriceCard(),
                _buildInfoSection(),
                _buildAmenitiesGrid(),
                _buildGallerySection(),
                _buildBookingSection(),
              ],
            ),
          ),
        ],
      ),
    
    );
  }

  Widget _buildHeroSection() {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CarouselSlider(
              carouselController: _carouselController,
              options: CarouselOptions(
                height: 400,
                viewportFraction: 1.0,
                autoPlay: true,
                onPageChanged: (index, reason) {
                  setState(() => _currentImageIndex = index);
                },
              ),
              items: [
                widget.hotel.imageUrl,
                ...widget.hotel.additionalImages
              ].map((image) => Image.asset(image, fit: BoxFit.cover)).toList(),
            ),
            _buildGradientOverlay(),
            _buildHotelNameAndRating(),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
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
    );
  }

  Widget _buildHotelNameAndRating() {
    return Positioned(
      bottom: 20,
      left: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.hotel.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: List.generate(5, (index) {
              return const Icon(Icons.star, color: Colors.yellow, size: 20);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceCard() {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 8,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.blue[700]!, Colors.blue[900]!],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '\$${widget.hotel.pricePerNight}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'per night',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
           
          ],
        ),
      ),
    );
  }

 
  Widget _buildInfoSection() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLocationInfo(),
            const Divider(),
            _buildExpandableDescription(),
            const Divider(),
            _buildRatingSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationInfo() {
    return ListTile(
      leading: const Icon(Icons.location_on, color: Colors.blue),
      title: Text(widget.hotel.location),
      subtitle: const Text('View on map'),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {/* Open Map */},
    );
  }

  Widget _buildExpandableDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          widget.hotel.description,
          maxLines: isDescriptionExpanded ? null : 3,
          overflow: isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        TextButton(
          onPressed: () {
            setState(() {
              isDescriptionExpanded = !isDescriptionExpanded;
            });
          },
          child: Text(isDescriptionExpanded ? 'Show less' : 'Show more'),
        ),
      ],
    );
  }

  Widget _buildRatingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Guest Reviews',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(5, (index) {
            return const Icon(Icons.star, color: Colors.yellow, size: 20);
          }),
        ),
        const SizedBox(height: 8),
        const Text('4.5 out of 5 stars (200 reviews)'),
      ],
    );
  }

  Widget _buildAmenitiesGrid() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Amenities',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: widget.hotel.amenities.map((amenity) {
                return Column(
                  children: [
                    Icon(Icons.hotel, size: 30),
                    Text(amenity),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGallerySection() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Gallery',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 200.0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.hotel.additionalImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Image.asset(
                      widget.hotel.additionalImages[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingSection() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
              onPressed: () => selectDateRange(context),
              child: Text(checkInDate == null ? 'Select Dates' : 'Change Dates',style: TextStyle(color: Colors.white),),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blue,
                
              ),
              onPressed: selectGuestsAndRooms,
              child: Text('Guests: $guests, Rooms: $rooms'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blue,
              ),
              onPressed: proceedToCheckout,
              child: const Text('Book Now',
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }


}