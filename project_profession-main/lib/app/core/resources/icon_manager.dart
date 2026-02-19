import 'package:flutter/material.dart';

class IconManager {
  static IconData getIcon(String name) {
    switch (name) {
      case 'Icons.construction':
        return Icons.construction;
      case 'Icons.electrical_services_outlined':
      case 'Icons.electrical_services':
        return Icons.electrical_services_outlined;
      case 'Icons.devices_other':
        return Icons.devices_other;
      case 'Icons.ac_unit_outlined':
      case 'Icons.ac_unit_rounded':
        return Icons.ac_unit_outlined;
      case 'Icons.lightbulb':
        return Icons.lightbulb;
      case 'Icons.bolt':
        return Icons.bolt;
      case 'Icons.home':
        return Icons.home;
      case 'Icons.tune':
        return Icons.tune;
      case 'Icons.location_on_outlined':
        return Icons.location_on_outlined;
      default:
        return Icons.home;
    }
  }
}
