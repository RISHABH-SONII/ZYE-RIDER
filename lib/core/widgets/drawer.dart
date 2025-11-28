import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';

class DrawerProvider extends StatefulWidget {
  const DrawerProvider({super.key});

  @override
  DrawerProviderState createState() => DrawerProviderState();
}

class DrawerProviderState extends State<DrawerProvider> {
  int _selectedIndex = 0;
  bool _isLoading = true;
  Map<String, String> _userData = {};

  @override
  void initState() {
    super.initState();
    _loadSelectedIndex();
    _loadUserProfile();
  }

  String _extractVehicleId(dynamic user) {
    try {
      final vehicles = user?['vehicles'];
      if (vehicles is List && vehicles.isNotEmpty) {
        final first = vehicles.first;
        if (first is Map<String, dynamic>) {
          return (first['vehicleId'] ??
                  first['id'] ??
                  first['vehicle_id'] ??
                  '')
              .toString();
        }
      }
    } catch (e) {
      print('⚠️ Unable to parse vehicleId from drawer profile: $e');
    }
    return '';
  }

  Future<void> _loadUserProfile() async {
    try {
      bool hasProfile = await SharedPrefHelper.hasUserProfile();
      if (hasProfile) {
        print("📌 Loading profile from SharedPreferences (NO API CALL)");

        final storedProfile = await SharedPrefHelper.getUserProfile();

        setState(() {
          _userData = {
            SharedPrefHelper.keyUserName:
                storedProfile[SharedPrefHelper.keyUserName] ?? '',
            SharedPrefHelper.keyUserPhone:
                storedProfile[SharedPrefHelper.keyUserPhone] ?? '',
            SharedPrefHelper.keyUserEmail:
                storedProfile[SharedPrefHelper.keyUserEmail] ?? '',
          };
          _isLoading = false;
        });

        return; // STOP HERE – no API call needed
      }
      print("🌐 Fetching profile from API (first time)");
      final token = await SharedPrefHelper.getAuthToken();
      final phone = await SharedPrefHelper.getUserMobile();
      final response =
          await http.get(Uri.parse(ApiEndpoints.fetchProfile(phone)), headers: {
        "Authorization": "Bearer $token",
        "accept": "application/json",
      });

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
          profileId: user['id']?.toString() ?? "",
          vehicleId: _extractVehicleId(user),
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
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.85,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.only(
                        left: 20, right: 20, top: 40, bottom: 20),
                    decoration: BoxDecoration(
                      color: kVeryLightPurple.withOpacity(0.3),
                    ),
                    child: SafeArea(
                      bottom: false,
                      child: Column(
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
                                          _userData[SharedPrefHelper
                                                  .keyUserPhone] ??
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
                                          _userData[SharedPrefHelper
                                                  .keyUserEmail] ??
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
                  ),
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
                          title:
                              AppLocalizations.of(context)!.homeText ?? 'Home',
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
                          title:
                              AppLocalizations.of(context)!.drives ?? 'Drives',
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
                          title: AppLocalizations.of(context)!.insight ??
                              'Insight',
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
                          title:
                              AppLocalizations.of(context)!.wallet ?? 'Wallet',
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
                          title: AppLocalizations.of(context)!.support ??
                              'Support',
                          onTap: () {
                            _setSelectedIndex(5);
                            context.go("/support");
                            // Navigator.popAndPushNamed(context, PageRoutes.supportPage,
                            //     arguments: number);
                          },
                        ),
                        _buildElegantMenuItem(
                          context,
                          index: 6,
                          icon: Icons.settings_rounded,
                          title: AppLocalizations.of(context)!.settings ??
                              'Settings',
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
                                    AppLocalizations.of(context)!.logout ??
                                        'Logout',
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
