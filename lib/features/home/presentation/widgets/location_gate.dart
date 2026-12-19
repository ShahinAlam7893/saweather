import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:saweather/app/theme/app_text_styles.dart';
import 'package:saweather/app/theme/app_theme.dart';
import 'package:saweather/features/weather/presentation/providers/startup_location_provider.dart';
import 'package:saweather/features/weather/presentation/providers/weather_providers.dart';

class LocationGate extends ConsumerStatefulWidget {
  const LocationGate({super.key});

  @override
  ConsumerState<LocationGate> createState() => _LocationGateState();
}

class _LocationGateState extends ConsumerState<LocationGate>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Settings থেকে অ্যাপে ফিরলে নিজে নিজে আবার যাচাই
  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) {
      ref.read(startupLocationProvider.notifier).resolve();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(startupLocationProvider);
    final controller = ref.read(startupLocationProvider.notifier);
    final service = ref.read(locationServiceProvider);

    if (state == StartupLocationState.checking) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            SizedBox(height: 16.h),
            Text('Finding your location…', style: AppTextStyles.body),
          ],
        ),
      );
    }

    final (icon, title, message, buttonLabel, onPressed) = switch (state) {
      StartupLocationState.needsPrimer => (
          Icons.location_searching,
          'See weather where you are',
          'Allow location access so we can show your local forecast. '
              'We only check once and never track you.',
          'Allow location',
          controller.requestPermission,
        ),
      StartupLocationState.serviceOff => (
          Icons.location_off_outlined,
          'Location is turned off',
          'Turn on location services to see weather for where you are.',
          'Turn on location',
          service.openLocationSettings,
        ),
      StartupLocationState.denied => (
          Icons.lock_outline,
          'Location permission needed',
          'Without it we can\'t find your local weather. '
              'You can allow it, or pick a city yourself.',
          'Try again',
          controller.requestPermission,
        ),
      StartupLocationState.deniedForever => (
          Icons.settings_outlined,
          'Location is blocked',
          'Enable location for this app in Settings, '
              'or pick a city yourself.',
          'Open settings',
          service.openAppSettings,
        ),
      _ => (
          Icons.cloud_off_outlined,
          'Couldn\'t get your location',
          'Check your signal and try again, or pick a city.',
          'Retry',
          controller.resolve,
        ),
    };

    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72.w, color: context.colors.accent),
            SizedBox(height: 24.h),
            Text(title,
                textAlign: TextAlign.center, style: AppTextStyles.headline),
            SizedBox(height: 12.h),
            Text(message,
                textAlign: TextAlign.center,
                style: AppTextStyles.body
                    .copyWith(color: context.colors.textSecondary)),
            SizedBox(height: 28.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onPressed,
                child: Text(buttonLabel),
              ),
            ),
            SizedBox(height: 8.h),
            TextButton(
              onPressed: () => _pickCity(context),
              child: const Text('Choose a city instead'),
            ),
          ],
        ),
      ),
    );
  }

  void _pickCity(BuildContext context) {
    // Search feature আসার আগ পর্যন্ত সাময়িক তালিকা
    const cities = [
      ('Dhaka', 23.8103, 90.4125),
      ('Chattogram', 22.3569, 91.7832),
      ('London', 51.5072, -0.1276),
      ('New York', 40.7128, -74.0060),
      ('Tokyo', 35.6762, 139.6503),
      ('Dubai', 25.2048, 55.2708),
    ];

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (name, lat, lon) in cities)
              ListTile(
                leading: const Icon(Icons.location_city),
                title: Text(name),
                onTap: () {
                  ref.read(selectedLocationProvider.notifier).select(lat, lon);
                  Navigator.pop(sheetContext);
                },
              ),
          ],
        ),
      ),
    );
  }
}