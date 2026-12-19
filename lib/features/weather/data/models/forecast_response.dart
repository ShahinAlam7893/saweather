import 'package:saweather/core/utils/time_utils.dart';
import 'current_weather_response.dart';

class HourModel {
  const HourModel({
    required this.time,
    required this.tempC,
    required this.condition,
    required this.chanceOfRain,
  });

  final String time;
  final double tempC;
  final ConditionModel condition;
  final int chanceOfRain;

  factory HourModel.fromJson(Map<String, dynamic> json) {
    return HourModel(
      time: json['time'] as String,
      tempC: (json['temp_c'] as num).toDouble(),
      condition:
          ConditionModel.fromJson(json['condition'] as Map<String, dynamic>),
      chanceOfRain: (json['chance_of_rain'] as num).toInt(),
    );
  }
}

class DayModel {
  const DayModel({
    required this.maxTempC,
    required this.minTempC,
    required this.chanceOfRain,
    required this.condition,
  });

  final double maxTempC;
  final double minTempC;
  final int chanceOfRain;
  final ConditionModel condition;

  factory DayModel.fromJson(Map<String, dynamic> json) {
    return DayModel(
      maxTempC: (json['maxtemp_c'] as num).toDouble(),
      minTempC: (json['mintemp_c'] as num).toDouble(),
      chanceOfRain: (json['daily_chance_of_rain'] as num).toInt(),
      condition:
          ConditionModel.fromJson(json['condition'] as Map<String, dynamic>),
    );
  }
}

class AstroModel {
  const AstroModel({
    required this.sunrise,
    required this.sunset,
    required this.moonPhase,
  });

  final String sunrise;
  final String sunset;
  final String moonPhase;

  factory AstroModel.fromJson(Map<String, dynamic> json) {
    return AstroModel(
      sunrise: json['sunrise'] as String,
      sunset: json['sunset'] as String,
      moonPhase: json['moon_phase'] as String,
    );
  }
}

class ForecastDayModel {
  const ForecastDayModel({
    required this.date,
    required this.day,
    required this.astro,
    required this.hours,
  });

  final String date;
  final DayModel day;
  final AstroModel astro;
  final List<HourModel> hours;

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    return ForecastDayModel(
      date: json['date'] as String,
      day: DayModel.fromJson(json['day'] as Map<String, dynamic>),
      astro: AstroModel.fromJson(json['astro'] as Map<String, dynamic>),
      hours: (json['hour'] as List)
          .map((e) => HourModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class ForecastResponse {
  const ForecastResponse({
    required this.location,
    required this.current,
    required this.days,
  });

  final LocationModel location;
  final CurrentModel current;
  final List<ForecastDayModel> days;

  factory ForecastResponse.fromJson(Map<String, dynamic> json) {
    final forecast = json['forecast'] as Map<String, dynamic>;
    return ForecastResponse(
      location:
          LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      current: CurrentModel.fromJson(json['current'] as Map<String, dynamic>),
      days: (forecast['forecastday'] as List)
          .map((e) => ForecastDayModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// এখনকার ঘণ্টা থেকে পরের ২৪ ঘণ্টা (আজ + কাল মিলিয়ে)
  List<HourModel> get upcomingHours {
    final now = parseApiTime(location.localtime);
    final start = DateTime(now.year, now.month, now.day, now.hour);
    return days
        .expand((d) => d.hours)
        .where((h) => !parseApiTime(h.time).isBefore(start))
        .take(24)
        .toList();
  }
}