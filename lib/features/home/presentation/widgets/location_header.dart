import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:saweather/app/router/route_name.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/core/utils/weather_formatters.dart';

class LocationHeader extends StatelessWidget {
  const LocationHeader({
    super.key,
    required this.name,
    required this.country,
    required this.localtime,
  });

  final String name;
  final String country;
  final String localtime;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      children: [
        Icon(Icons.location_on, color: c.accent),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppTextStyles.headline),
              Text(
                '$country • ${formatDateTimeLabel(localtime)}',
                style: AppTextStyles.caption.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Search',
          icon: const Icon(Icons.search),
          onPressed: () => context.pushNamed(RouteNames.search),
        ),
      ],
    );
  }
}
