class PackageModel {
  const PackageModel({
    required this.name,
    required this.category,
    required this.price,
    required this.guests,
    required this.image,
  });

  final String name;
  final String category;
  final String price;
  final String guests;
  final String image;
}

// dummy data
const List<PackageModel> dummyPackages = [
  PackageModel(
    name: 'Minimalist design',
    category: 'Wedding',
    price: 'from NPR 11,50,000',
    guests: '250-400 guests',
    image: 'assets/images/mystic_mountain.jpg',
  ),
  PackageModel(
    name: 'Maximalist decor',
    category: 'Wedding',
    price: 'from NPR 13,00,000',
    guests: '200-300 guests',
    image: 'assets/images/evergreen_aangan.jpg',
  ),
  PackageModel(
    name: 'Pinkish theme',
    category: 'Birthday',
    price: 'from NPR 3,25,000',
    guests: '100-150 guests',
    image: 'assets/images/birthday.jpg',
  ),
  PackageModel(
    name: 'Himalayan Gala',
    category: 'Corporate',
    price: 'from NPR 4,50,000',
    guests: '120-300 guests',
    image: 'assets/images/celebration.png',
  ),
  PackageModel(
    name: 'Table decor',
    category: 'Baby Shower',
    price: 'from NPR 1,20,000',
    guests: '30-80 guests',
    image: 'assets/images/babyshower.jpg',
  ),
  PackageModel(
    name: 'Yellow theme mehendi',
    category: 'Mehendi',
    price: 'from NPR 2,80,000',
    guests: '80-200 guests',
    image: 'assets/images/mehendii.jpg',
  ),
];