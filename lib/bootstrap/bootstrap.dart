import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saweather/app/app.dart';

Future<void> bootstrap()async{

  //flutter engine ready
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await dotenv.load(fileName: '.env');
debugPrint('KEY LENGTH: ${dotenv.env['WEATHER_API_KEY']?.length}');

  runApp(
    const ProviderScope(
      child: App(),
  ));



}