import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_bloc.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_state.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_bloc.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_state.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/utils/map_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:zye_rides/core/services/driver_service.dart';

import '../../../../core/services/mqtt_service.dart';
import '../bloc/map_screen_event.dart';

class Account extends StatefulWidget {
  final String? phone;
  const Account({super.key, this.phone});

  @override
  AccountState createState() => AccountState();
}

class AccountState extends State<Account> {
  String? number;
  int _selectedIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSelectedIndex();
  }

  Future<void> _loadSelectedIndex() async {
    final selectedIndex = await SharedPrefHelper.getSelectedMenuIndex();
    setState(() {
      _selectedIndex = selectedIndex;
      _isLoading = false;
    });
  }

  Future<void> _setSelectedIndex(int index) async {
    setState(() {
      _selectedIndex = index;
    });
    await SharedPrefHelper.saveSelectedMenuIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapScreenBloc,MapScreenState>(
      builder: (context, state) {
        return Drawer(
          width: MediaQuery.of(context).size.width * 0.85,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Column(
              children: <Widget>[
                UserProfileHeader(phone: widget.phone),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    children: <Widget>[
                      const SizedBox(height: 16),

                      // Main Menu Section
                      Padding(
                        padding: const EdgeInsets.only(left: 24, bottom: 12),
                        child: Text(
                          'MAIN MENU',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[500],
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      _buildElegantMenuItem(
                        context,
                        index: 0,
                        icon: Icons.home_rounded,
                        title: AppLocalizations.of(context)!.homeText ?? 'Home',
                        onTap: () {
                          _setSelectedIndex(0);
                          context.go("/account");
                          // Navigator.popAndPushNamed(
                          //     context, PageRoutes.accountPage);
                        },
                      ),
                      _buildElegantMenuItem(
                        context,
                        index: 1,
                        icon: Icons.directions_car_filled_rounded,
                        title: AppLocalizations.of(context)!.drives ?? 'Drives',
                        onTap: () {
                          _setSelectedIndex(1);
                          context.go("/drives");
                          // Navigator.popAndPushNamed(context, PageRoutes.drivesPage);
                        },
                      ),
                      _buildElegantMenuItem(
                        context,
                        index: 2,
                        icon: Icons.insert_chart_rounded,
                        title: AppLocalizations.of(context)!.insight ?? 'Insight',
                        onTap: () {
                          _setSelectedIndex(2);
                          context.go("/insights");
                          // Navigator.popAndPushNamed(
                          //     context, PageRoutes.insightPage);
                        },
                      ),
                      _buildElegantMenuItem(
                        context,
                        index: 3,
                        icon: Icons.account_balance_wallet_rounded,
                        title: AppLocalizations.of(context)!.wallet ?? 'Wallet',
                        onTap: () {
                          _setSelectedIndex(3);
                          context.go("/wallet");
                          // Navigator.popAndPushNamed(context, PageRoutes.walletPage);
                        },
                      ),

                      const SizedBox(height: 20),

                      // Others Section
                      Padding(
                        padding: const EdgeInsets.only(left: 24, bottom: 12),
                        child: Text(
                          'OTHERS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[500],
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      _buildElegantMenuItem(
                        context,
                        index: 4,
                        icon: Icons.description_rounded,
                        title: AppLocalizations.of(context)!.tnc ??
                            'Terms & Conditions',
                        onTap: () {
                          _setSelectedIndex(4);
                          context.go("/tnc");
                          // Navigator.popAndPushNamed(context, PageRoutes.tncPage);
                        },
                      ),
                      _buildElegantMenuItem(
                        context,
                        index: 5,
                        icon: Icons.headset_mic_rounded,
                        title: AppLocalizations.of(context)!.support ?? 'Support',
                        onTap: () {
                          _setSelectedIndex(5);
                          context.go("/support", extra: number);
                          // Navigator.popAndPushNamed(context, PageRoutes.supportPage,
                          //     arguments: number);
                        },
                      ),
                      _buildElegantMenuItem(
                        context,
                        index: 6,
                        icon: Icons.settings_rounded,
                        title: AppLocalizations.of(context)!.settings ?? 'Settings',
                        onTap: () {
                          _setSelectedIndex(6);
                          context.go("/settings");
                          // Navigator.popAndPushNamed(context, PageRoutes.setting);
                        },
                      ),

                      const SizedBox(height: 24),

                      // Logout Option
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: InkWell(
                          onTap: () => _showLogoutDialog(context),
                          borderRadius: BorderRadius.circular(10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.logout_rounded,
                                  color: Colors.red[700],
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  AppLocalizations.of(context)!.logout ?? 'Logout',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.red[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
                // App version at bottom
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.grey.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Version 1.0.0',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // Open app info
                        },
                        child: Text(
                          'ZYE Rides',
                          style: TextStyle(
                            color: kMainColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildElegantMenuItem(
    BuildContext context, {
    required int index,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    bool isSelected = _selectedIndex == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: isSelected ? kMainColor.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(0),
      ),
      child: InkWell(
        onTap: onTap,
        splashColor: kMainColor.withOpacity(0.1),
        highlightColor: kMainColor.withOpacity(0.05),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? kMainColor.withOpacity(0.2)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? kMainColor : Colors.grey[600],
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? kMainColor : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: kMainColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                )
              ]
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.logout_rounded,
                color: Colors.red[700],
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.loggingOut ?? 'Logging Out',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: Text(
            AppLocalizations.of(context)!.areYouSure ??
                'Are you sure you want to logout?',
            style: const TextStyle(fontSize: 15),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => context.pop(),
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: Text(
                AppLocalizations.of(context)!.no ?? 'Cancel',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Phoenix.rebirth(context);
                SharedPrefHelper.clearUserProfile();
                context.go("/login");
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.red[700],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: Text(
                AppLocalizations.of(context)!.yes ?? 'Logout',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          actionsPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        );
      },
    );
  }
}

class UserProfileHeader extends StatefulWidget {
  final String? phone;
  const UserProfileHeader({super.key, this.phone});

  @override
  UserProfileHeaderState createState() => UserProfileHeaderState();
}

class UserProfileHeaderState extends State<UserProfileHeader> {
  bool _isLoading = true;
  Map<String, String> _userData = {};

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final token = await SharedPrefHelper.getAuthToken();

      final response = await http.get(
        Uri.parse(ApiEndpoints.fetchProfile(widget.phone.toString())),
        headers: {
          "Authorization": "Bearer $token",
          "accept": "application/json",
        }
      );

      print("PROFILE API STATUS: ${response.statusCode}");
      print("PROFILE API BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final user = data; // Adjust if your response differs

        await SharedPrefHelper.saveUserProfile(
          name: user["name"] ?? "",
          phone: user["phoneNumber"] ?? "",
          email: user["email"] ?? "",
          vehicleType: user["vehicleType"] ?? "",
          gender: user["gender"] ?? "",
          dob: user["dateOfBirth"] ?? "",
          address: user["detailedAddress"] ?? "",
          city: user["city"] ?? "",
          state: user["state"] ?? "",
          country: user["country"] ?? "",
          id: user['id'] ?? "",
        );

        print("userData ::: $user");
        // UPDATE UI MAP FOR DISPLAY
        setState(() {
          _userData = {
            SharedPrefHelper.keyUserName: user["name"] ?? "",
            SharedPrefHelper.keyUserPhone: user["phoneNumber"] ?? "",
            SharedPrefHelper.keyUserEmail: user["email"] ?? "",
          };
          _isLoading = false;
        });

      }
      // Fetch user profile data using UserProfileManager
    } catch (e) {
      print('Fetching profile failed: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 20),
      decoration: BoxDecoration(
        color: kVeryLightPurple.withOpacity(0.3),
      ),
      child: SafeArea(
        bottom: false,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Row(
                    children: [
                      // Profile Image
                      CircleAvatar(
                        radius: 30.0,
                        backgroundColor: Colors.purple.shade50,
                        backgroundImage: const NetworkImage(
                          AppImages.netWorkImages,
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Name and ID
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _userData[SharedPrefHelper.keyUserName] ??
                                  'User Name',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: kMainColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Driver ID: #DR5842',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: kMainColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Edit Button
                      Container(
                        decoration: BoxDecoration(
                          color: kMainColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: IconButton(
                          onPressed: () {
                            context.push("/profile");
                          },
                          // onPressed: () => Navigator.pushNamed(
                          //   context,
                          //   PageRoutes.editProfile,
                          // ),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                          tooltip: 'Edit',
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Contact Info - Simple Row
                  Row(
                    children: [
                      // Phone
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.phone_android,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _userData[SharedPrefHelper.keyUserPhone] ??
                                      'No Phone',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[800],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Email
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.email_outlined,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _userData[SharedPrefHelper.keyUserEmail] ??
                                      'No Email',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[800],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

Widget _buildProfileInfoItem(
  BuildContext context, {
  required IconData icon,
  required String value,
}) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: kMainColor,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ),
  );
}

class AccountPageState extends StatelessWidget {
  final String? phone;
  const AccountPageState({super.key, this.phone});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderMapBloc>(
      create: (context) => OrderMapBloc()..loadMap(),
      child: AccountPageBody(phone: phone),
    );
  }
}

class AccountPageBody extends StatefulWidget {
  final String? phone;
  const AccountPageBody({super.key, this.phone});

  @override
  AccountPageBodyState createState() => AccountPageBodyState();
}

class AccountPageBodyState extends State<AccountPageBody> {
  final Completer<GoogleMapController> _mapController = Completer();
  late GoogleMapController? mapStyleController;
  final Set<Marker> _markers = {};
  CameraPosition _initialCameraPosition = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 15,
  );
  LatLng? _currentLocation;
  final DriverService driverService = DriverService();
  StreamSubscription<Position>? _positionStream;


  @override
  void initState() {
    rootBundle.loadString('images/map_style.txt').then((string) {
      mapStyle = string;
    });
    super.initState();
    //_getCurrentLocation();
    MapUtils.getMarkerPic();
    _listenToLocationUpdates();

  }

  void _listenToLocationUpdates() async {
    print("🛰️ Starting location listener...");

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Location services are disabled.');
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('🚫 Location permissions denied.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('❌ Location permissions permanently denied.');
      return;
    }

    // Get initial position
    try {
      Position initialPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
      print("✅ Initial Position: ${initialPosition.latitude}, ${initialPosition.longitude}");
      _updateCurrentLocation(initialPosition);
    } catch (e) {
      print("⚠️ Failed to get initial location: $e");
    }

    // Start listening for live updates
    print("📡 Listening for live location updates...");
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation, // most precise
        distanceFilter: 5, // every 5 meters
      ),
    ).listen((Position position) {
      _updateCurrentLocation(position);
    });
  }

  void _updateCurrentLocation(Position position) async {
    print("📍 Updated Location: ${position.latitude}, ${position.longitude}");

    LatLng newLocation = LatLng(position.latitude, position.longitude);

    setState(() {
      _currentLocation = newLocation;
      _markers.removeWhere((m) => m.markerId.value == 'currentLocation');
      _markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: newLocation,
          icon: markerss.isNotEmpty
              ? markerss.first
              : BitmapDescriptor.defaultMarker,
        ),
      );
    });

    if (_mapController.isCompleted) {
      final controller = await _mapController.future;
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: newLocation,
            zoom: 17,
            tilt: 45,
            bearing: position.heading,
          ),
        ),
      );
    } else {
      print("⚠️ MapController not ready yet.");
    }
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _initialCameraPosition = CameraPosition(
        target: _currentLocation!,
        zoom: 15,
      );

      // Add marker at current position
      _markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: _currentLocation!,
          icon: markerss.first,
        ),
      );
    });
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  String getDriverId() {
    return 'YOUR_DRIVER_ID';
  }

  bool isoffline = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MapScreenBloc(
          mqttService: MqttService()),
      child: BlocBuilder<MapScreenBloc,MapScreenState>(
        builder: (context, state) {
          final bloc = context.read<MapScreenBloc>();
          return Scaffold(
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Colors.white,
              centerTitle: false,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isoffline
                        ? AppLocalizations.of(context)!.offlineText ?? 'Offline'
                        : AppLocalizations.of(context)!.onlineText ?? 'Online',
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    isoffline
                        ? 'You are currently offline'
                        : 'You are available to accept rides',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: _buildStatusToggle(bloc),
                ),
              ],
            ),
            drawer: Account(phone: widget.phone),
            body: Stack(
              children: <Widget>[
                BlocBuilder<OrderMapBloc, OrderMapState>(
                  builder: (context, state) {
                    return GoogleMap(
                      zoomControlsEnabled: false,
                      mapType: MapType.normal,
                      initialCameraPosition: _initialCameraPosition,
                      markers: _markers,
                      style: mapStyle,
                      onMapCreated: (GoogleMapController controller) async {
                        _mapController.complete(controller);
                        mapStyleController = controller;
                      },
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                    );
                  },
                ),

                // Location Button
                Positioned(
                  right: 16,
                  bottom: isoffline ? 250 : 100,
                  child: FloatingActionButton.small(
                    heroTag: 'locationButton',
                    backgroundColor: Colors.white,
                    elevation: 2,
                    onPressed: () async {
                      if (_currentLocation != null) {
                        final GoogleMapController controller =
                        await _mapController.future;
                        controller.animateCamera(
                          CameraUpdate.newCameraPosition(
                            CameraPosition(
                              target: _currentLocation!,
                              zoom: 18,
                            ),
                          ),
                        );
                      }
                    },
                    child: Icon(
                      Icons.my_location_rounded,
                      color: kMainColor,
                      size: 20,
                    ),
                  ),
                ),

                if (isoffline)
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: _buildStatsSummaryCard(),
                  ),
              ],
            ),
            floatingActionButton: isoffline
                ? null
                : FloatingActionButton.extended(
              onPressed: () {
                context.push("/ride/new");
              },
              // onPressed: () =>
              //     Navigator.pushNamed(context, PageRoutes.newRidePage),
              backgroundColor: kMainColor,
              foregroundColor: Colors.white,
              elevation: 2,
              icon: const Icon(Icons.list_alt_rounded, color: Colors.white),
              label: const Text('New Rides',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          );
        },
      ),
    );
  }

  Widget _buildStatusToggle(bloc) {
    return isoffline
        ? AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  isoffline = false;
                });
                bloc.add(ToggleDriverOnline());
                driverService.setDriverAvailability(true, getDriverId());
              },
              icon: const Icon(Icons.play_circle_fill_rounded, size: 16),
              label: Text(
                AppLocalizations.of(context)!.goOnline ?? 'Go Online',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: kMainColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          )
        : AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  isoffline = true;
                });
                driverService.setDriverAvailability(false, getDriverId());
              },
              icon: const Icon(Icons.stop_circle_rounded, size: 16),
              label: Text(
                AppLocalizations.of(context)!.goOffline ?? 'Go Offline',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffff3939),
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          );
  }

  Widget _buildStatsSummaryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: kLightGradient,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.insights_rounded,
                  color: kMainColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  "Today's Summary",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kMainColor,
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'May 14, 2025',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: kMainColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Stats
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildSummaryItem(
                  context,
                  icon: Icons.delivery_dining,
                  value: '64',
                  label: AppLocalizations.of(context)!.orders ?? 'Orders',
                ),
                _buildDivider(),
                _buildSummaryItem(
                  context,
                  icon: Icons.directions_car,
                  value: '68 km',
                  label: AppLocalizations.of(context)!.ride ?? 'Ride',
                ),
                _buildDivider(),
                _buildSummaryItem(
                  context,
                  icon: Icons.account_balance_wallet,
                  value: '\$302.50',
                  label: AppLocalizations.of(context)!.earnings ?? 'Earnings',
                ),
              ],
            ),
          ),

          // View details button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Center(
              child: TextButton.icon(
                onPressed: () {
                  context.push("/insights");
                  // Navigator.pushNamed(context, PageRoutes.insightPage);
                },
                icon: Icon(
                  Icons.analytics_outlined,
                  size: 16,
                  color: kMainColor,
                ),
                label: Text(
                  'View Full Statistics',
                  style: TextStyle(
                    color: kMainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey[300],
    );
  }

  Widget _buildSummaryItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kMainColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: kMainColor,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
