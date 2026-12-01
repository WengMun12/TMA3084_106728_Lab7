import 'package:flutter/material.dart';

const Map<String, IconData> kServiceIcons = {
  'cleaning': Icons.cleaning_services,
  'plumbing': Icons.plumbing,
  'electrical': Icons.electrical_services,
  'repair': Icons.build,
  'delivery': Icons.local_shipping,
  'garden': Icons.yard,
  'laundry': Icons.local_laundry_service,
  'painting': Icons.format_paint,
  'car': Icons.directions_car,
  'tech': Icons.computer,
};

const String kDefaultIconKey = 'repair';

IconData iconForKey(String? key) => kServiceIcons[key] ?? kServiceIcons[kDefaultIconKey]!;