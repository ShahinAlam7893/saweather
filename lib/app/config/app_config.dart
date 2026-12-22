import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract final class AppConfig {
  static const weatherApiBaseUrl = 'https://api.weatherapi.com/v1/';

  static String get weatherApiKey =>
      (dotenv.env['WEATHER_API_KEY'] ?? '').trim();
  
  static const connectionTimeOut = Duration(seconds: 10);
  static const receiveTimeOut = Duration(seconds: 15);
}

