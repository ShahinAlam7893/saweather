import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/utils/weather_formatters.dart';
import 'package:saweather/core/widgets/section_title.dart';
import 'package:saweather/core/widgets/weather_icon.dart';
import 'package:saweather/features/weather/data/models/forecast_response.dart';

class HourlyForecastSection extends StatelessWidget {
  const HourlyForecastSection({super.key, required this.hours});

  final List<HourModel> hours;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Hourly forecast'),
        SizedBox(height: 12.h),
        SizedBox(
          height: 130.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: hours.length,
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemBuilder: (context, i) {
              final h = hours[i];
              return Container(
                width: 68.w,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: c.border),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(i == 0 ? 'Now' : formatHour(h.time),
                        style: AppTextStyles.caption),
                    WeatherIcon(url: h.condition.icon, size: 36.w),
                    Text(formatTemp(h.tempC),
                        style: AppTextStyles.body
                            .copyWith(fontWeight: FontWeight.w600)),
                    Text('${h.chanceOfRain}%',
                        style: AppTextStyles.caption
                            .copyWith(color: c.weatherInfo)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}