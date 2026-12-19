import 'package:flutter/material.dart';

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fixed = (url.startsWith('//') ? 'https:$url' : url)
        .replaceFirst('64x64', '128x128');

    return Image.network(
      fixed,
      width: size,
      height: size,
      errorBuilder: (_, __, ___) => Icon(Icons.cloud_outlined, size: size),
    );
  }
}