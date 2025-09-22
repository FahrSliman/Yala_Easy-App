// import 'dart:async';
// import 'package:YalaEasy/ui/views/mapView/map_controller.dart';
// import 'package:flutter/material.dart';
// // import 'package:food/ui/views/mapView/map_controller.dart';
// import 'package:get/get_state_manager/get_state_manager.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:location/location.dart';

// import '../../../core/enum/request_status.dart';

// class MapView extends StatefulWidget {
//   final LocationData currentLocation;
//   const MapView({super.key, required this.currentLocation});

//   @override
//   State<MapView> createState() => MapViewState();
// }

// class MapViewState extends State<MapView> {
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder(
//         init: MapController(widget.currentLocation),
//         builder: (mapController) {
//           return Scaffold(
//             body: GoogleMap(
//               myLocationButtonEnabled: true,
//               myLocationEnabled: true,
//               mapType: MapType.normal,
//               initialCameraPosition: mapController.currentPosition,
//               onMapCreated: (GoogleMapController controller) async {
//                 mapController.controller.complete(controller);

//                 mapController.addMarker(
//                     imageName: 'coins.svg',
//                     position: LatLng(
//                         widget.currentLocation.latitude ?? 37.42796133580664,
//                         widget.currentLocation.longitude ?? -122.085749655962),
//                     id: 'current');
//               },
//               markers: mapController.markers,
//               onTap: (latlong) {
//                 mapController.selecteLocation = latlong;

//                 mapController.addMarker(
//                     imageUrl: 'https://www.fluttercampus.com/img/car.png',
//                     position: LatLng(latlong.latitude, latlong.longitude),
//                     id: 'current');
//               },
//             ),
//             floatingActionButton:
//                 mapController.requestStatus == RequestStatus.LOADING
//                     ? CircularProgressIndicator()
//                     : FloatingActionButton.extended(
//                         onPressed: _goToTheLake,
//                         label: Text(mapController.streetName.value),
//                         icon: const Icon(Icons.directions_boat),
//                       ),
//           );
//         });
//   }

//   Future<void> _goToTheLake() async {
//     // final GoogleMapController controller = await _controller.future;
//     // await controller.animateCamera(CameraUpdate.newCameraPosition(_kLake));
//   }
// }



import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  late LocationData _currentLocation;
  late Marker _userMarker;

  @override
  void initState() {
    super.initState();
    _userMarker = Marker(
      markerId: MarkerId('user_location'),
      position: LatLng(0.0, 0.0),
      infoWindow: InfoWindow(title: 'Your Location'),
    );
  }

  Future<void> getUserLocationAndShowOnMap() async {
    Location location = Location();
    LocationData locationData = await location.getLocation();
    setState(() {
      _currentLocation = locationData;
      _userMarker = _userMarker.copyWith(
        positionParam: LatLng(locationData.latitude!, locationData.longitude!),
      );
    });
    _mapController.animateCamera(
      CameraUpdate.newLatLngZoom(
        LatLng(locationData.latitude!, locationData.longitude!),
        14.0,
      ),
    );
  }
void goToUserLocation() {
  _mapController.animateCamera(
    CameraUpdate.newLatLngZoom(
      LatLng(_currentLocation.latitude!, _currentLocation.longitude!),
      14.0,
    ),
  );
  setState(() {
    _userMarker = _userMarker.copyWith(
      positionParam: LatLng(_currentLocation.latitude!, _currentLocation.longitude!),
    );
  });
}

  void onMapTap(LatLng position) {
    setState(() {
      _userMarker = _userMarker.copyWith(positionParam: position);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            GoogleMap(
              mapType: MapType.hybrid,
              onMapCreated: (controller) {
                _mapController = controller;
                getUserLocationAndShowOnMap();
              },
              initialCameraPosition: CameraPosition(
                target: LatLng(0.0, 0.0),
                zoom: 14.0,
              ),
              markers: {_userMarker},
              onTap: onMapTap,
            ),
            Positioned(
              bottom: 16,
              left: 16,
              child: FloatingActionButton(
                onPressed: goToUserLocation,
                child: Icon(Icons.location_searching),
              ),
            ),
          ],
        ),
      ),
    );
  }
}