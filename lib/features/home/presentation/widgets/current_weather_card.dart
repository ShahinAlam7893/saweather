import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/utils/weather_formatters.dart';
import 'package:saweather/core/widgets/weather_icon.dart';
import 'package:saweather/features/weather/data/models/current_weather_response.dart';
import 'package:saweather/features/weather/data/models/forecast_response.dart';

class CurrentWeatherCard extends StatelessWidget {
  const CurrentWeatherCard({
    super.key,
    required this.current,
    required this.today,
  });

  final CurrentModel current;
  final DayModel today;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(28.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  current.condition.text,
                  style: AppTextStyles.title.copyWith(color: onPrimary),
                ),
              ),
              WeatherIcon(url: current.condition.icon, size: 64.w),
            ],
          ),
          Text(
            formatTemp(current.tempC),
            style: AppTextStyles.temperatureLarge.copyWith(color: onPrimary),
          ),
          SizedBox(height: 8.h),
          Text(
            'Feels like ${formatTemp(current.feelsLikeC)}',
            style: AppTextStyles.body.copyWith(color: onPrimary),
          ),
          SizedBox(height: 4.h),
          Text(
            'H: ${formatTemp(today.maxTempC)}   L: ${formatTemp(today.minTempC)}',
            style: AppTextStyles.body.copyWith(color: onPrimary),
          ),
        ],
      ),
    );
  }
}