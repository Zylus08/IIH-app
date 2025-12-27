import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:india_israel_hack_app/core/navigation/view/drawer_scaffold.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/features/map/model/map_data.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late MapController controller;
  final mapData = MapData();
  Key mapKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    controller = _createController();
  }

  MapController _createController() {
    return MapController.withUserPosition(
      trackUserLocation: const UserTrackingOption(
        enableTracking: true,
        unFollowUser: false,
      ),
    );
  }

  void _refreshMap() {
    setState(() {
      mapKey = UniqueKey(); // Triggers widget rebuild
      controller = _createController(); // Use same tracking config
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return DrawerScaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 36),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text16(
          text: 'Thapar University Map',
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_sharp, size: 30),
            onPressed: _refreshMap,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: OSMFlutter(
            key: mapKey, // ✅ Add key here to force rebuild
            controller: controller,
            mapIsLoading: const Center(child: CircularProgressIndicator()),
            osmOption: OSMOption(
              zoomOption: ZoomOption(minZoomLevel: 16, maxZoomLevel: 18),
              staticPoints: mapData.staticMarkers,
              showDefaultInfoWindow: true,
              userTrackingOption: const UserTrackingOption(
                enableTracking: true,
                unFollowUser: false,
              ),
              userLocationMarker: UserLocationMaker(
                personMarker: MarkerIcon(
                  icon: Icon(
                    Icons.my_location_outlined,
                    color: AppPallete.currentLocation,
                    size: 36,
                  ),
                ),
                directionArrowMarker: MarkerIcon(
                  icon: Icon(Icons.double_arrow, color: AppPallete.currentLocation, size: 48),
                ),
              ),
            ),
            onGeoPointClicked: (GeoPoint tappedPoint) {
              final String? label = mapData.getMarkerLabel(tappedPoint);
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Location Info'),
                  content: Text(label ?? 'Unknown'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
