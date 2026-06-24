import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationGuard {
  static Future<bool> ensureLocation(BuildContext context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await _showEnableLocationDialog(context);
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      await _showPermissionDialog(context);
      return false;
    }

    return true;
  }

  static Future<void> _showEnableLocationDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Location Disabled"),
            content: const Text("Please enable location to use this feature."),
            actions: [
              TextButton(
                onPressed: () async {
                  await Geolocator.openLocationSettings();
                },
                child: const Text("Open Settings"),
              ),
            ],
          ),
    );
  }

  static Future<void> _showPermissionDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder:
          (_) => const AlertDialog(
            title: Text("Permission Required"),
            content: Text("Location permission is needed for this feature."),
          ),
    );
  }
}
