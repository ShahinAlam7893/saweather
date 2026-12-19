import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/utils/weather_formatters.dart';
import 'package:saweather/core/widgets/section_title.dart';
import 'package:saweather/core/widgets/weather_icon.dart';
import 'package:saweather/features/weather/data/models/forecast_response.dart';

class DailyForecastSection extends StatelessWidget {
  const DailyForecastSection({super.key, required this.days});

  final List<ForecastDayModel> days;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('${days.length}-day forecast'),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: c.border),
          ),
          child: Column(
            children: [
              for (var i = 0; i < days.length; i++)
                _DayRow(day: days[i], isToday: i == 0),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day, required this.isToday});

  final ForecastDayModel day;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          SizedBox(
            width: 56.w,
            child: Text(formatWeekday(day.date, isToday: isToday),
                style: AppTextStyles.body),
          ),
          WeatherIcon(url: day.day.condition.icon, size: 36.w),
          SizedBox(width: 8.w),
          SizedBox(
            width: 40.w,
            child: Text('${day.day.chanceOfRain}%',
                style: AppTextStyles.caption.copyWith(color: c.weatherInfo)),
          ),
          const Spacer(),
          Text(formatTemp(day.day.minTempC),
              style: AppTextStyles.body.copyWith(color: c.textSecondary)),
          SizedBox(width: 12.w),
          Text(formatTemp(day.day.maxTempC),
              style:
                  AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}