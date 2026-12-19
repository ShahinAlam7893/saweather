class ConditionModel {
  const ConditionModel({
    required this.text,
    required this.icon,
    required this.code,
  });

  final String text;
  final String icon;
  final int code;

  factory ConditionModel.fromJson(Map<String, dynamic> json) {
    return ConditionModel(
      text: json['text'] as String,
      icon: json['icon'] as String,
      code: json['code'] as int,
    );
  }
}


class LocationModel {
  const LocationModel({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tzId,
    required this.localtime,
  });

  final String name;
  final String region;
  final String country;
  final double lat;
  final double lon;
  final String tzId;
  final String localtime;

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      tzId: json['tz_id'] as String,
      localtime: json['localtime'] as String,
    );
  }
}

class CurrentModel {
  const CurrentModel({
    required this.lastUpdated,
    required this.tempC,
    required this.feelsLikeC,
    required this.isDay,
    required this.condition,
    required this.windKph,
    required this.windDir,
    required this.pressureMb,
    required this.humidity,
    required this.cloud,
    required this.visKm,
    required this.uv,
  });

  final String lastUpdated;
  final double tempC;
  final double feelsLikeC;
  final bool isDay;
  final ConditionModel condition;
  final double windKph;
  final String windDir;
  final double pressureMb;
  final int humidity;
  final int cloud;
  final double visKm;
  final double uv;

  factory CurrentModel.fromJson(Map<String, dynamic> json) {
    return CurrentModel(
      lastUpdated: json['last_updated'] as String,
      tempC: (json['temp_c'] as num).toDouble(),
      feelsLikeC: (json['feelslike_c'] as num).toDouble(),
      isDay: json['is_day'] == 1,
      condition: ConditionModel.fromJson(
        json['condition'] as Map<String, dynamic>,
      ),
      windKph: (json['wind_kph'] as num).toDouble(),
      windDir: json['wind_dir'] as String,
      pressureMb: (json['pressure_mb'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      cloud: (json['cloud'] as num).toInt(),
      visKm: (json['vis_km'] as num).toDouble(),
      uv: (json['uv'] as num).toDouble(),
    );
  }
}
class CurrentWeatherResponse {
  const CurrentWeatherResponse({
    required this.location,
    required this.current,
  });

  final LocationModel location;
  final CurrentModel current;

  factory CurrentWeatherResponse.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherResponse(
      location: LocationModel.fromJson(
        json['location'] as Map<String, dynamic>,
      ),
      current: CurrentModel.fromJson(
        json['current'] as Map<String, dynamic>,
      ),
    );
  }
}