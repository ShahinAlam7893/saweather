import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/core/errors/error.dart'; // তোমার Failure ফাইল
import 'package:saweather/core/widgets/weather_error.dart';
import 'package:saweather/features/weather/presentation/providers/weather_providers.dart';

import '../widgets/current_weather_card.dart';
import '../widgets/daily_forecast_section.dart';
import '../widgets/home_loading.dart';
import '../widgets/hourly_forecast_section.dart';
import '../widgets/location_gate.dart';
import '../widgets/location_header.dart';
import '../widgets/sun_moon_card.dart';
import '../widgets/weather_highlights_grid.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = ref.watch(selectedLocationProvider);

    // location না থাকলে weather নয়, গেট দেখাও
    if (location == null) {
      return const Scaffold(body: SafeArea(child: LocationGate()));
    }

    final forecast = ref.watch(forecastProvider);

    return Scaffold(
      body: SafeArea(
        child: forecast.when(
          loading: () => const HomeLoading(),
          error: (e, _) => WeatherError(
            message: e is Failure ? e.message : 'Something went wrong.',
            onRetry: () => ref.invalidate(forecastProvider),
          ),
          data: (data) => RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(forecastProvider);
              try {
                await ref.read(forecastProvider.future);
              } catch (_) {}
            },
            child: ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                LocationHeader(
                  name: data.location.name,
                  country: data.location.country,
                  localtime: data.location.localtime,
                ),
                SizedBox(height: 16.h),
                CurrentWeatherCard(
                  current: data.current,
                  today: data.days.first.day,
                ),
                SizedBox(height: 24.h),
                HourlyForecastSection(hours: data.upcomingHours),
                SizedBox(height: 24.h),
                WeatherHighlightsGrid(current: data.current),
                SizedBox(height: 24.h),
                SunMoonCard(astro: data.days.first.astro),
                SizedBox(height: 24.h),
                DailyForecastSection(days: data.days),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}