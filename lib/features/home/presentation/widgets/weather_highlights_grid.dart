import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/widgets/section_title.dart';
import 'package:saweather/features/weather/data/models/current_weather_response.dart';

class WeatherHighlightsGrid extends StatelessWidget {
  const WeatherHighlightsGrid({super.key, required this.current});

  final CurrentModel current;

  @override
  Widget build(BuildContext context) {
    final items = [
      _Metric(Icons.water_drop_outlined, 'Humidity', '${current.humidity}%'),
      _Metric(Icons.air, 'Wind',
          '${current.windKph.round()} km/h ${current.windDir}'),
      _Metric(Icons.wb_sunny_outlined, 'UV index', current.uv.toStringAsFixed(1)),
      _Metric(Icons.visibility_outlined, 'Visibility',
          '${current.visKm.toStringAsFixed(1)} km'),
      _Metric(Icons.speed, 'Pressure', '${current.pressureMb.round()} mb'),
      _Metric(Icons.cloud_outlined, 'Cloud cover', '${current.cloud}%'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Highlights'),
        SizedBox(height: 12.h),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10.h,
          crossAxisSpacing: 10.w,
          childAspectRatio: 1.7,
          children: items.map((m) => _MetricCard(metric: m)).toList(),
        ),
      ],
    );
  }
}

class _Metric {
  const _Metric(this.icon, this.label, this.value);
  final IconData icon;
  final String label;
  final String value;
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric});
  final _Metric metric;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(metric.icon, size: 18.w, color: c.weatherInfo),
              SizedBox(width: 6.w),
              Text(metric.label,
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary)),
            ],
          ),
          Text(metric.value, style: AppTextStyles.title),
        ],
      ),
    );
  }
}