import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

class MapRouteScreen extends StatefulWidget {
  final double targetLat;
  final double targetLng;

  const MapRouteScreen({
    super.key,
    required this.targetLat,
    required this.targetLng,
  });

  @override
  State<MapRouteScreen> createState() => _MapRouteScreenState();
}

class _MapRouteScreenState extends State<MapRouteScreen> {
  GoogleMapController? mapController;

  LatLng? currentPosition;
  List<LatLng> polylineCoords = [];
  Set<Polyline> polylines = {};
  Set<Marker> markers = {};

  static const String GOOGLE_MAP_KEY =
      "AIzaSyBGrxlxe_WkPXC_2CGhIZcyEcj7yMvwhB8";

  @override
  void initState() {
    super.initState();
    _initLocationAndRoute();
  }

  Future<void> _initLocationAndRoute() async {
    Position pos = await Geolocator.getCurrentPosition();
    log(pos.latitude.toString());
    log(pos.longitude.toString());
    currentPosition = LatLng(pos.latitude, pos.longitude);

    markers.add(
      Marker(
        markerId: const MarkerId("current"),
        position: currentPosition!,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );

    LatLng target = LatLng(widget.targetLat, widget.targetLng);

    markers.add(
      Marker(
        markerId: const MarkerId("destination"),
        position: target,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );

    // Load polyline data
    final points = await GoogleMapServices.getRoutePoints(
      originLat: currentPosition!.latitude,
      originLng: currentPosition!.longitude,
      destLat: widget.targetLat,
      destLng: widget.targetLng,
      apiKey: GOOGLE_MAP_KEY,
    );

    polylineCoords = points.map((e) => LatLng(e["lat"], e["lng"])).toList();

    polylines.add(
      Polyline(
        polylineId: const PolylineId("route"),
        width: 6,
        color: Colors.blue,
        points: polylineCoords,
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (currentPosition == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(2.0),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(
            target: currentPosition!,
            zoom: 14,
          ),
          onMapCreated: (controller) {
            mapController = controller;
        
            Future.delayed(const Duration(milliseconds: 300), () {
              mapController!.animateCamera(
                CameraUpdate.newLatLngBounds(
                  _boundsFromPoints(polylineCoords),
                  50,
                ),
              );
            });
          },
          markers: markers,
          polylines: polylines,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
        ),
      ),
    );
  }

  LatLngBounds _boundsFromPoints(List<LatLng> points) {
    double x0 = points.first.latitude;
    double x1 = points.first.latitude;
    double y0 = points.first.longitude;
    double y1 = points.first.longitude;

    for (LatLng p in points) {
      if (p.latitude > x1) x1 = p.latitude;
      if (p.latitude < x0) x0 = p.latitude;
      if (p.longitude > y1) y1 = p.longitude;
      if (p.longitude < y0) y0 = p.longitude;
    }

    return LatLngBounds(southwest: LatLng(x0, y0), northeast: LatLng(x1, y1));
  }
}

class GoogleMapServices {
  static Future<List> getRoutePoints({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required String apiKey,
  }) async {
    final url = Uri.parse(
      "https://maps.googleapis.com/maps/api/directions/json?"
      "origin=$originLat,$originLng&destination=$destLat,$destLng&key=$apiKey",
    );

    final response = await http.get(url);
    final data = jsonDecode(response.body);

    if (data["routes"].isEmpty) return [];

    final points = data["routes"][0]["overview_polyline"]["points"];
    return _decodePolyline(points);
  }

  static List _decodePolyline(String encoded) {
    List poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      poly.add({"lat": lat / 1E5, "lng": lng / 1E5});
    }
    return poly;
  }
}
