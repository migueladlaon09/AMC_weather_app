class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather ({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    // Safely determine the description by checking if the list exists and is not empty
    String desc = 'Unknown';
    if (json['weather'] != null && (json['weather'] as List).isNotEmpty) {
      desc = json['weather'][0]?['main'] ?? 'Unknown';
    }

    return Weather (
      city: json['name'] ?? 'Unknown',
      // CORRECTED: Replaced json['main']?.['temp'] with json['main']?['temp']
      temperature: (json['main']?['temp'] ?? 0.0).toDouble(),
      description: desc, // Use the safely determined description
      // CORRECTED: Replaced json['main']?.['humidity'] with json['main']?['humidity']
      humidity: (json['main']?['humidity'] ?? 0),
      // CORRECTED: Replaced json['wind']?.['speed'] with json['wind']?['speed']
      windSpeed: (json['wind']?['speed'] ?? 0.0).toDouble(),
    );
  }
}
