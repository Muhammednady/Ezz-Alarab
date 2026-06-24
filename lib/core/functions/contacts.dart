import 'package:map_launcher/map_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

void launchWebsite(String webUrl) async {
  final Uri url = Uri.parse(webUrl);
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch $url';
  }
}

void callNumber(String number) async {
  final Uri phoneUri = Uri(scheme: 'tel', path: number);
  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  } else {
    throw 'Could not call number';
  }
}

Future<void> openWhatsApp(String phoneNumber, String message) async {
  // Remove +, -, spaces, parentheses, etc.
  String normalizedNumber = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');

  final Uri url = Uri.parse(
    'https://wa.me/$normalizedNumber?text=${Uri.encodeComponent(message)}',
  );

  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw Exception('Could not launch WhatsApp');
  }
}

Future<void> openMaps(double latitude, double longitude, String name) async {
  final availableMaps = await MapLauncher.installedMaps;
  print("Available maps: $latitude, $longitude, $name");

  if (availableMaps.isNotEmpty) {
    await availableMaps.first.showMarker(
      coords: Coords(latitude, longitude),
      title: name ?? "Location",
    );
  }
}
