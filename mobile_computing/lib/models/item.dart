class Bus {
  final String name;
  final String classType;

  // Departure Info
  final String departureTime;
  final String departureTerminal;
  final String departureCity;

  // Trip Info
  final String duration;
  final String dateOffset; // e.g. "+1 Hari"

  // Arrival Info
  final String arrivalTime;
  final String arrivalTerminal;
  final String arrivalCity;

  // Pricing & Rewards
  final int originalPrice;
  final int promoPrice;
  final int points;

  // Facilities & Image
  final List<String> facilities;
  final String imageUrl;

  const Bus({
    required this.name,
    required this.classType,
    required this.departureTime,
    required this.departureTerminal,
    required this.departureCity,
    required this.duration,
    required this.dateOffset,
    required this.arrivalTime,
    required this.arrivalTerminal,
    required this.arrivalCity,
    required this.originalPrice,
    required this.promoPrice,
    required this.points,
    required this.facilities,
    required this.imageUrl,
  });

  /// Curated list of mock buses based on ticket schedule.
  static const List<Bus> mockBuses = [
    Bus(
      name: 'Bus Simulator - Bisa Rebahan',
      classType: 'Bisa Rebahan',
      departureTime: '15:00',
      departureTerminal: 'Halte Busway',
      departureCity: 'Jakarta Timur',
      duration: '12 Jam',
      dateOffset: '+1 Hari',
      arrivalTime: '03:00',
      arrivalTerminal: 'Terminal Bungurasih',
      arrivalCity: 'Surabaya',
      originalPrice: 700000,
      promoPrice: 550000,
      points: 100,
      facilities: ['AC', 'WiFi', 'Colokan USB', 'Servis Makan', 'Toilet'],
      imageUrl:
          'https://down-id.img.susercontent.com/file/id-11134207-7r98o-lvd2rtanj2fb79',
    ),
    Bus(
      name: 'Rosalia Indah - Double Decker',
      classType: 'Super Top',
      departureTime: '07:30',
      departureTerminal: 'Terminal Pulogebang',
      departureCity: 'Jakarta Timur',
      duration: '10 Jam',
      dateOffset: '',
      arrivalTime: '17:30',
      arrivalTerminal: 'Terminal Tirtonadi',
      arrivalCity: 'Solo',
      originalPrice: 450000,
      promoPrice: 380000,
      points: 80,
      facilities: ['AC', 'WiFi', 'Colokan USB', 'Servis Makan', 'Toilet'],
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTh3VDkPD4RnJvI-m_-XtijcbmBf0_jP3mg8Q&s',
    ),
    Bus(
      name: 'Sinar Jaya - Suite Class',
      classType: 'Sleeper',
      departureTime: '21:00',
      departureTerminal: 'Terminal Kampung Rambutan',
      departureCity: 'Jakarta Selatan',
      duration: '11 Jam 30 Menit',
      dateOffset: '+1 Hari',
      arrivalTime: '08:30',
      arrivalTerminal: 'Terminal Bungurasih',
      arrivalCity: 'Surabaya',
      originalPrice: 650000,
      promoPrice: 500000,
      points: 120,
      facilities: ['AC', 'WiFi', 'Colokan USB', 'Servis Makan', 'Toilet'],
      imageUrl:
          'https://i.pinimg.com/736x/57/cd/f3/57cdf32cdd6f92a7ebc4b679ae45e4bf.jpg',
    ),
    Bus(
      name: 'Primajasa - Bandara Soetta',
      classType: 'Executive',
      departureTime: '13:00',
      departureTerminal: 'Terminal Pasar Rebo',
      departureCity: 'Jakarta Timur',
      duration: '13 Jam',
      dateOffset: '+1 Hari',
      arrivalTime: '02:00',
      arrivalTerminal: 'Terminal Arjosari',
      arrivalCity: 'Malang',
      originalPrice: 500000,
      promoPrice: 420000,
      points: 90,
      facilities: ['AC', 'Colokan USB', 'Servis Makan', 'Toilet'],
      imageUrl:
          'https://i.pinimg.com/1200x/e2/8e/ee/e28eee2fc17e65d893fbf647427dc62f.jpg',
    ),
  ];
}
