import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class MapData {
  final GeoPoint thaparCenter = GeoPoint(latitude: 30.3541, longitude: 76.3700);

  final BoundingBox thaparBounds = BoundingBox(
    north: 30.3562,
    south: 30.3522,
    east: 76.3650,
    west: 76.3590,
  );

  final List<GeoPoint> thaparBox = [
    GeoPoint(latitude: 30.3555, longitude: 76.3685), // Top-left (NW)
    GeoPoint(latitude: 30.3555, longitude: 76.3715), // Top-right (NE)
    GeoPoint(latitude: 30.3527, longitude: 76.3715), // Bottom-right (SE)
    GeoPoint(latitude: 30.3527, longitude: 76.3685), // Bottom-left (SW)
  ];

  final List<StaticPositionGeoPoint> staticMarkers = [
    StaticPositionGeoPoint(
      "main_gate",
      MarkerIcon(icon: Icon(Icons.location_on, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.352102, longitude: 76.373548)],
    ),
    StaticPositionGeoPoint(
      "tan",
      MarkerIcon(icon: Icon(Icons.public, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.3536, longitude: 76.3686)],
    ),
    StaticPositionGeoPoint(
      "library",
      MarkerIcon(
        icon: Icon(Icons.local_library, color: AppPallete.mapItem, size: 36),
      ),
      [GeoPoint(latitude: 30.3544, longitude: 76.3699)],
    ),
    StaticPositionGeoPoint(
      "tejas_hall",
      MarkerIcon(icon: Icon(Icons.home, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.3529, longitude: 76.3633)],
    ),
    StaticPositionGeoPoint(
      "ananta_hall",
      MarkerIcon(icon: Icon(Icons.home, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.3544, longitude: 76.3676)],
    ),
    StaticPositionGeoPoint(
      "cos",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.35398, longitude: 76.36219)],
    ),
    StaticPositionGeoPoint(
      "gBlock",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.3528, longitude: 76.3691)],
    ),
    StaticPositionGeoPoint(
      "waterbody",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.3550, longitude: 76.3700)],
    ),
    StaticPositionGeoPoint(
      "csed",
      MarkerIcon(icon: Icon(Icons.public, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.35531, longitude: 76.36997)],
    ),
    StaticPositionGeoPoint(
      "aahaar",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.353000, longitude: 76.372181)],
    ),
    StaticPositionGeoPoint(
      "jaggi",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.352727, longitude: 76.370799)],
    ),
    StaticPositionGeoPoint(
      "kravings",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.353602, longitude: 76.367108)],
    ),
    StaticPositionGeoPoint(
      "nescafe",
      MarkerIcon(icon: Icon(Icons.table_restaurant_outlined, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.352592, longitude: 76.369976)],
    ),
    StaticPositionGeoPoint(
      "lt",
      MarkerIcon(icon: Icon(Icons.public, color: AppPallete.mapItem, size: 36)),
      [GeoPoint(latitude: 30.354583, longitude: 76.369118)],
    ),
  ];

  final Map<String, String> markerLabels = {
    "main_gate": "Main Gate",
    "tan": "TAN Complex",
    "library": "Central Library",
    "tejas_hall": "Tejas Hall (Hostel J: Boys Hostel)",
    "ananta_hall": "Ananta Hall (Hostel N: Girls Hostel)",
    "cos": "COS Complex (Eateries & Cafes)",
    "gBlock": "G Block (Eateries & Cafes)",
    "waterbody": "Waterbody Cafe (CSED)",
    "csed": "CSED Department (Main Hack Venue)",
    "aahaar": "Aahaar & Amritsari Kulche (H-Block)",
    "jaggi": "Jaggi & Streat Cafe",
    "kravings": "Kravings (Intercontinental Franchise Restraunts & Cafes)",
    "nescafe": "Nescafe TIET",
    "lt": "Lecture Theatre (LT) Complex: LT101, LT102, LT103, LT104",
  };

  String? getMarkerLabel(GeoPoint point) {
    for (var entry in MapData().staticMarkers) {
      if (entry.geoPoints.first.latitude == point.latitude &&
          entry.geoPoints.first.longitude == point.longitude) {
        return MapData().markerLabels[entry.id];
      }
    }
    return null;
  }
}