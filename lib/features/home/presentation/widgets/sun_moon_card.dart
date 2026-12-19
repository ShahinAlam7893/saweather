import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/features/weather/data/models/forecast_response.dart';

class SunMoonCard extends StatelessWidget {
  const SunMoonCard({super.key, required this.astro});

  final AstroModel astro;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    Widget item(IconData icon, String label, String value) => Expanded(
          child: Column(
            children: [
              Icon(icon, color: c.accent),
              SizedBox(height: 6.h),
              Text(label,
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary)),
              SizedBox(height: 2.h),
              Text(value,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body
                      .copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        );

    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [
          item(Icons.wb_twilight, 'Sunrise', astro.sunrise),
          item(Icons.nights_stay_outlined, 'Sunset', astro.sunset),
          item(Icons.brightness_2_outlined, 'Moon', astro.moonPhase),
        ],
      ),
    );
  }
}