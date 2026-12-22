class SearchResultModel {
  const SearchResultModel({
    required this.id,
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
  });

  final int id;
  final String name;
  final String region;
  final String country;
  final double lat;
  final double lon;

  factory SearchResultModel.fromJson(Map<String, dynamic> json) {
    return SearchResultModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      region: (json['region'] as String?) ?? '',
      country: json['country'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
    );
  }


  String get subtitle {
    if (region.isEmpty || region == name) return country;
    return '$region, $country';
  }
}