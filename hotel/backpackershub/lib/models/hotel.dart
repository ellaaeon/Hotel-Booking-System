class Hotel {
  final String name;
  final String location;
  final String imageUrl;
  final double pricePerNight;
  final String description; // New field
  final List<String> additionalImages; // New field
  final List<String> amenities; // New field

  Hotel({
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.pricePerNight,
    required this.description,
    required this.additionalImages,
    required this.amenities,
  });
}


// Dummy hotel data
final List<Hotel> hotels = [
  Hotel(
    name: 'Luxury Hotel',
    location: 'Paris',
    imageUrl: 'images/hotel1.jpg',
    pricePerNight: 120.0,
    description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel1.jpg',
      'images/hotel1.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
  ),
  Hotel(
    name: 'Beachside Resort',
    location: 'Maldives',
    imageUrl: 'images/hotel2.jpg',
    pricePerNight: 200.0,
    description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel1.jpg',
      'images/hotel1.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
  ),
  Hotel(
    name: 'City Center Inn',
    location: 'New York',
    imageUrl: 'images/hotel4.jpg',
    pricePerNight: 100.0,
    description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
  ),
  Hotel(
    name: 'Cozy Mountain Retreat',
    location: 'Alaska',
    pricePerNight: 180.0,
    imageUrl: 'images/hotel5.jpg',
    description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
  ),
  Hotel(
    name: 'City Lights Hotel',
    location: 'Las Vegas',
    pricePerNight: 320.0,
    imageUrl: 'images/hotel6.jpg',
    description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
  ),
      Hotel(
      name: 'Lakeview Resort',
      location: 'Michigan',
      pricePerNight: 220.0,
      imageUrl: 'images/hotel7.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Sunny Sands Hotel',
      location: 'Hawaii',
      pricePerNight: 400.0,
      imageUrl: 'images/hotel8.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Urban Stay Hotel',
      location: 'San Francisco',
      pricePerNight: 290.0,
      imageUrl: 'images/hotel9.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Luxury Downtown Hotel',
      location: 'Chicago',
      pricePerNight: 350.0,
      imageUrl: 'images/hotel10.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Seaside Escape',
      location: 'Malibu',
      pricePerNight: 410.0,
      imageUrl: 'images/hotel11.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Mountain Peaks Hotel',
      location: 'Wyoming',
      pricePerNight: 270.0,
      imageUrl: 'images/hotel12.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
    Hotel(
      name: 'Desert Oasis Hotel',
      location: 'Arizona',
      pricePerNight: 190.0,
      imageUrl: 'images/hotel13.jpg',
      description: 'A luxurious stay in the heart of Paris with modern rooms and exceptional service.',
    additionalImages: [
      'images/hotel1.jpg',
      'images/hotel2.jpg',
      'images/hotel3.jpg',
    ],
    amenities: [
      'Free Wi-Fi',
      'Swimming Pool',
      'Spa & Wellness Center',
      'Restaurant',
      'Gym',
    ],
    ),
];
