// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Auth/login_navigator.dart';
// import 'package:zye_rides/Components/bottom_bar.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class RegisterPage extends StatelessWidget {
//   const RegisterPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xFFF5F7FA),
//         automaticallyImplyLeading: true,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios,
//             color: Theme.of(context).primaryColor,
//             size: 20,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           AppLocalizations.of(context)!.register!,
//           style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Theme.of(context).primaryColor,
//               ),
//         ),
//       ),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.easeOutQuint,
//         child: const RegisterForm(),
//       ),
//     );
//   }
// }

// class RegisterForm extends StatefulWidget {
//   const RegisterForm({super.key});

//   @override
//   RegisterFormState createState() => RegisterFormState();
// }

// class RegisterFormState extends State<RegisterForm> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();

//   String? _nameError;
//   String? _phoneError;
//   String? _emailError;
//   String? _selectedVehicleType;
//   String? _vehicleError;

//   // Vehicle type options with icons and colors
//   final List<Map<String, dynamic>> _vehicleOptions = [
//     {
//       'value': 'Auto',
//       'icon': Icons.electric_rickshaw,
//       'color': Color(0xFFFFA726), // Orange
//     },

//     {
//       'value': 'Car',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF42A5F5), // Blue
//     },
//   ];

//   // Track if dropdown is open
//   bool _isDropdownOpen = false;

//   @override
//   void initState() {
//     super.initState();
//     _selectedVehicleType = null;
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     super.dispose();
//   }

//   bool _validateEmail(String email) {
//     if (email.isEmpty) return true; // Optional field
//     final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return emailRegExp.hasMatch(email);
//   }

//   bool _validateIndianPhone(String phone) {
//     RegExp regExp = RegExp(r'^[6-9]\d{9}$');
//     return regExp.hasMatch(phone);
//   }

//   void _validateFields() {
//     setState(() {
//       // Name validation
//       _nameError = _nameController.text.trim().isEmpty
//           ? 'Please enter your name'
//           : null;

//       // Phone validation
//       if (_phoneController.text.trim().isEmpty) {
//         _phoneError = 'Please enter your phone number';
//       } else if (!_validateIndianPhone(_phoneController.text.trim())) {
//         _phoneError = 'Please enter a valid Indian mobile number';
//       } else {
//         _phoneError = null;
//       }

//       // Email validation (optional but must be valid if provided)
//       _emailError = !_validateEmail(_emailController.text.trim())
//           ? 'Please enter a valid email address'
//           : null;

//       // Vehicle type validation
//       _vehicleError = _selectedVehicleType == null
//           ? 'Please select a vehicle type'
//           : null;
//     });
//   }

//   Widget _buildNeumorphicField({
//     required String label,
//     required Widget child,
//     String? imagePath,
//     IconData? iconData,
//     Color? iconColor,
//     String? errorText,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Theme.of(context).primaryColor.withOpacity(0.8),
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(14),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.1),
//                 offset: const Offset(0, 3),
//                 blurRadius: 6,
//                 spreadRadius: 1,
//               ),
//               const BoxShadow(
//                 color: Colors.white,
//                 offset: Offset(-3, -3),
//                 blurRadius: 6,
//                 spreadRadius: 1,
//               ),
//             ],
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
//             child: Row(
//               children: [
//                 if (imagePath != null) ...[
//                   Image.asset(
//                     imagePath,
//                     width: 18,
//                     height: 18,
//                     color: Theme.of(context).primaryColor.withOpacity(0.7),
//                   ),
//                   const SizedBox(width: 12),
//                 ] else if (iconData != null) ...[
//                   Icon(
//                     iconData,
//                     size: 20,
//                     color: iconColor ?? Theme.of(context).primaryColor.withOpacity(0.7),
//                   ),
//                   const SizedBox(width: 12),
//                 ],
//                 Expanded(child: child),
//               ],
//             ),
//           ),
//         ),
//         if (errorText != null)
//           Padding(
//             padding: const EdgeInsets.only(left: 4.0, top: 6.0),
//             child: Text(
//               errorText,
//               style: TextStyle(
//                 color: Colors.red[700],
//                 fontSize: 12.0,
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   // A modern custom dropdown widget for vehicle selection
//   Widget _buildCustomVehicleDropdown() {
//     return InkWell(
//       onTap: () {
//         setState(() {
//           _isDropdownOpen = !_isDropdownOpen;
//         });
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Dropdown header
//           Container(
//             height: 48,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: _isDropdownOpen
//                   ? const BorderRadius.vertical(top: Radius.circular(14))
//                   : BorderRadius.circular(14),
//               boxShadow: _isDropdownOpen ? [] : [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   offset: const Offset(0, 3),
//                   blurRadius: 6,
//                   spreadRadius: 1,
//                 ),
//               ],
//             ),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12.0),
//               child: Row(
//                 children: [
//                   // Vehicle icon
//                   _selectedVehicleType == null
//                       ? Icon(
//                           Icons.directions_transit,
//                           size: 20,
//                           color: Theme.of(context).primaryColor.withOpacity(0.7),
//                         )
//                       : _getSelectedVehicleIcon(),
//                   const SizedBox(width: 12),

//                   // Vehicle text
//                   Expanded(
//                     child: Text(
//                       _selectedVehicleType ?? 'Select vehicle type',
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: _selectedVehicleType == null ? Colors.black38 : Colors.black87,
//                       ),
//                     ),
//                   ),

//                   // Dropdown indicator
//                   AnimatedRotation(
//                     turns: _isDropdownOpen ? 0.5 : 0,
//                     duration: const Duration(milliseconds: 300),
//                     child: Icon(
//                       Icons.keyboard_arrow_down_rounded,
//                       color: Theme.of(context).primaryColor,
//                       size: 24,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Dropdown items
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 300),
//             height: _isDropdownOpen ? _vehicleOptions.length * 55.0 : 0,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: const BorderRadius.vertical(
//                 bottom: Radius.circular(14),
//               ),
//               boxShadow: _isDropdownOpen ? [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   offset: const Offset(0, 3),
//                   blurRadius: 6,
//                   spreadRadius: 1,
//                 ),
//               ] : [],
//             ),
//             child: ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 bottom: Radius.circular(14),
//               ),
//               child: SingleChildScrollView(
//                 physics: const NeverScrollableScrollPhysics(),
//                 child: Column(
//                   children: _vehicleOptions.map((vehicle) {
//                     final bool isSelected = _selectedVehicleType == vehicle['value'];
//                     return InkWell(
//                       onTap: () {
//                         setState(() {
//                           _selectedVehicleType = vehicle['value'];
//                           _isDropdownOpen = false;
//                           _vehicleError = null;
//                         });
//                       },
//                       child: Container(
//                         height: 55,
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         decoration: BoxDecoration(
//                           color: isSelected ? vehicle['color'].withOpacity(0.1) : Colors.white,
//                           border: Border(
//                             bottom: BorderSide(
//                               color: Colors.grey.withOpacity(0.1),
//                               width: 1,
//                             ),
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                               width: 32,
//                               height: 32,
//                               decoration: BoxDecoration(
//                                 color: vehicle['color'].withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Icon(
//                                 vehicle['icon'],
//                                 color: vehicle['color'],
//                                 size: 18,
//                               ),
//                             ),
//                             const SizedBox(width: 16),
//                             Text(
//                               vehicle['value'],
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                                 color: isSelected
//                                     ? vehicle['color']
//                                     : Colors.black87,
//                               ),
//                             ),
//                             const Spacer(),
//                             if (isSelected)
//                               Icon(
//                                 Icons.check_circle,
//                                 color: vehicle['color'],
//                                 size: 20,
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Get icon for selected vehicle
//   Widget _getSelectedVehicleIcon() {
//     final selectedVehicle = _vehicleOptions.firstWhere(
//       (vehicle) => vehicle['value'] == _selectedVehicleType,
//       orElse: () => {
//         'value': '',
//         'icon': Icons.directions_transit,
//         'color': Theme.of(context).primaryColor,
//       },
//     );

//     return Container(
//       width: 26,
//       height: 26,
//       decoration: BoxDecoration(
//         color: selectedVehicle['color'].withOpacity(0.1),
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Icon(
//         selectedVehicle['icon'],
//         color: selectedVehicle['color'],
//         size: 16,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         GestureDetector(
//           onTap: () {
//             setState(() {
//               _isDropdownOpen = false;
//             });
//           },
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 80.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   const SizedBox(height: 16),
//                   Text(
//                     'Create your account',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).primaryColor,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     'Please fill in the details below to continue',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                   const SizedBox(height: 24),

//                   // Name Field
//                   _buildNeumorphicField(
//                     label: AppLocalizations.of(context)!.fullName!,
//                     imagePath: 'images/icons/ic_name.png',
//                     errorText: _nameError,
//                     child: TextField(
//                       controller: _nameController,
//                       style: const TextStyle(fontSize: 15),
//                       textCapitalization: TextCapitalization.words,
//                       decoration: const InputDecoration(
//                         hintText: 'Enter your full name',
//                         hintStyle: TextStyle(
//                           fontSize: 15,
//                           color: Colors.black38,
//                         ),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 18),

//                   // Phone Field
//                   _buildNeumorphicField(
//                     label: AppLocalizations.of(context)!.mobileNumber!,
//                     imagePath: 'images/icons/ic_phone.png',
//                     errorText: _phoneError,
//                     child: TextField(
//                       controller: _phoneController,
//                       style: const TextStyle(fontSize: 15),
//                       keyboardType: TextInputType.phone,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                         LengthLimitingTextInputFormatter(10),
//                       ],
//                       decoration: const InputDecoration(
//                         hintText: 'Enter 10-digit mobile number',
//                         hintStyle: TextStyle(
//                           fontSize: 15,
//                           color: Colors.black38,
//                         ),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 18),

//                   // Email Field
//                   _buildNeumorphicField(
//                     label: AppLocalizations.of(context)!.emailAddress!,
//                     imagePath: 'images/icons/ic_mail.png',
//                     errorText: _emailError,
//                     child: TextField(
//                       controller: _emailController,
//                       style: const TextStyle(fontSize: 15),
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(
//                         hintText: 'Enter your email address (optional)',
//                         hintStyle: TextStyle(
//                           fontSize: 15,
//                           color: Colors.black38,
//                         ),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 18),

//                   // Vehicle Type Field (Label)
//                   Padding(
//                     padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
//                     child: Text(
//                       AppLocalizations.of(context)!.vehicleType!,
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: Theme.of(context).primaryColor.withOpacity(0.8),
//                       ),
//                     ),
//                   ),

//                   // Custom Vehicle Dropdown
//                   _buildCustomVehicleDropdown(),

//                   // Vehicle Error Text
//                   if (_vehicleError != null)
//                     Padding(
//                       padding: const EdgeInsets.only(left: 4.0, top: 6.0),
//                       child: Text(
//                         _vehicleError!,
//                         style: TextStyle(
//                           color: Colors.red[700],
//                           fontSize: 12.0,
//                         ),
//                       ),
//                     ),

//                   const SizedBox(height: 20),

//                   // Verification Text
//                   Padding(
//                     padding: const EdgeInsets.only(left: 4.0),
//                     child: Text(
//                       AppLocalizations.of(context)!.verificationText!,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         // Continue Button
//         PositionedDirectional(
//           bottom: 0,
//           start: 0,
//           end: 0,
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   spreadRadius: 1,
//                   blurRadius: 5,
//                   offset: const Offset(0, -3),
//                 ),
//               ],
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: ElevatedButton(
//                 onPressed: () {
//                   setState(() {
//                     _isDropdownOpen = false;
//                   });
//                   _validateFields();
//                   if (_nameError == null &&
//                       _phoneError == null &&
//                       (_emailError == null) &&
//                       _vehicleError == null) {
//                     Navigator.pushNamed(context, LoginRoutes.verification);
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Theme.of(context).primaryColor,
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   elevation: 0,
//                 ),
//                 child: Text(
//                   AppLocalizations.of(context)!.continueText!.toUpperCase(),
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/features/auth/presentation/service/login_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ContactDetailsScreen extends StatefulWidget {
  const ContactDetailsScreen({super.key});

  @override
  State<ContactDetailsScreen> createState() => _ContactDetailsScreenState();
}

class _ContactDetailsScreenState extends State<ContactDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    // Get the mobile number from route arguments
    final String mobileNumber =
        GoRouterState.of(context).extra as String?  ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF5F7FA),
        automaticallyImplyLeading: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Theme.of(context).primaryColor,
            size: 20,
          ),
          onPressed: () => context.pop(context),
        ),
        title: Text(
          AppLocalizations.of(context)!.register!,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.easeOutQuint,
        child: RegisterForm(mobileNumber: mobileNumber),
      ),
    );
  }
}


class RegisterForm extends StatefulWidget {
  final String mobileNumber;

  const RegisterForm({super.key, required this.mobileNumber});

  @override
  RegisterFormState createState() => RegisterFormState();
}

class RegisterFormState extends State<RegisterForm> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String? _nameError;
  String? _phoneError;
  String? _emailError;
  String? _selectedVehicleType;
  String? _vehicleError;

  // Vehicle type options with icons and colors
  final List<Map<String, dynamic>> _vehicleOptions = [
    {
      'value': 'Auto',
      'icon': Icons.electric_rickshaw,
      'color': Color(0xFFFFA726), // Orange
    },
    {
      'value': 'Car',
      'icon': Icons.directions_car,
      'color': Color(0xFF42A5F5), // Blue
    },
  ];

  // Track if dropdown is open
  bool _isDropdownOpen = false;

  @override
  void initState() {
    super.initState();
    _selectedVehicleType = null;

    // Populate phone field with received mobile number
    _phoneController.text = widget.mobileNumber;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool _validateEmail(String email) {
    if (email.isEmpty) return true; // Optional field
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegExp.hasMatch(email);
  }

  bool _validateIndianPhone(String phone) {
    RegExp regExp = RegExp(r'^[6-9]\d{9}$');
    return regExp.hasMatch(phone);
  }

  void _validateFields() {
    setState(() {
      // Name validation
      _nameError =
          _nameController.text.trim().isEmpty ? 'Please enter your name' : null;

      // Phone validation
      if (_phoneController.text.trim().isEmpty) {
        _phoneError = 'Please enter your phone number';
      } else if (!_validateIndianPhone(_phoneController.text.trim())) {
        _phoneError = 'Please enter a valid Indian mobile number';
      } else {
        _phoneError = null;
      }

      // Email validation (optional but must be valid if provided)
      _emailError = !_validateEmail(_emailController.text.trim())
          ? 'Please enter a valid email address'
          : null;

      // Vehicle type validation
      _vehicleError =
          _selectedVehicleType == null ? 'Please select a vehicle type' : null;
    });
  }

  // Save user data to local storage
  Future<void> _saveUserData() async {
    try {
      // Use the UserProfileManager to save data
      bool success = await SharedPrefHelper.saveUserProfile(
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        vehicleType: _selectedVehicleType ?? '',
      );

      if (success) {
        print('User data saved successfully to local storage');
      } else {
        print('Failed to save user data');
      }
    } catch (e) {
      print('Error saving user data: $e');
    }
  }

  Widget _buildNeumorphicField({
    required String label,
    required Widget child,
    String? imagePath,
    IconData? iconData,
    Color? iconColor,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColor.withOpacity(0.8),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                offset: const Offset(0, 3),
                blurRadius: 6,
                spreadRadius: 1,
              ),
              const BoxShadow(
                color: Colors.white,
                offset: Offset(-3, -3),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
            child: Row(
              children: [
                if (imagePath != null) ...[
                  Image.asset(
                    imagePath,
                    width: 18,
                    height: 18,
                    color: Theme.of(context).primaryColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: 12),
                ] else if (iconData != null) ...[
                  Icon(
                    iconData,
                    size: 20,
                    color: iconColor ??
                        Theme.of(context).primaryColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(child: child),
              ],
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 4.0, top: 6.0),
            child: Text(
              errorText,
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 12.0,
              ),
            ),
          ),
      ],
    );
  }

  // A modern custom dropdown widget for vehicle selection
  Widget _buildCustomVehicleDropdown() {
    return InkWell(
      onTap: () {
        setState(() {
          _isDropdownOpen = !_isDropdownOpen;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dropdown header
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: _isDropdownOpen
                  ? const BorderRadius.vertical(top: Radius.circular(14))
                  : BorderRadius.circular(14),
              boxShadow: _isDropdownOpen
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        offset: const Offset(0, 3),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  // Vehicle icon
                  _selectedVehicleType == null
                      ? Icon(
                          Icons.directions_transit,
                          size: 20,
                          color:
                              Theme.of(context).primaryColor.withOpacity(0.7),
                        )
                      : _getSelectedVehicleIcon(),
                  const SizedBox(width: 12),

                  // Vehicle text
                  Expanded(
                    child: Text(
                      _selectedVehicleType ?? 'Select vehicle type',
                      style: TextStyle(
                        fontSize: 15,
                        color: _selectedVehicleType == null
                            ? Colors.black38
                            : Colors.black87,
                      ),
                    ),
                  ),

                  // Dropdown indicator
                  AnimatedRotation(
                    turns: _isDropdownOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Theme.of(context).primaryColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Dropdown items
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _isDropdownOpen ? _vehicleOptions.length * 55.0 : 0,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(14),
              ),
              boxShadow: _isDropdownOpen
                  ? [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        offset: const Offset(0, 3),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(14),
              ),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  children: _vehicleOptions.map((vehicle) {
                    final bool isSelected =
                        _selectedVehicleType == vehicle['value'];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedVehicleType = vehicle['value'];
                          _isDropdownOpen = false;
                          _vehicleError = null;
                        });
                      },
                      child: Container(
                        height: 55,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? vehicle['color'].withOpacity(0.1)
                              : Colors.white,
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.grey.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: vehicle['color'].withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                vehicle['icon'],
                                color: vehicle['color'],
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              vehicle['value'],
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isSelected
                                    ? vehicle['color']
                                    : Colors.black87,
                              ),
                            ),
                            const Spacer(),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: vehicle['color'],
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Get icon for selected vehicle
  Widget _getSelectedVehicleIcon() {
    final selectedVehicle = _vehicleOptions.firstWhere(
      (vehicle) => vehicle['value'] == _selectedVehicleType,
      orElse: () => {
        'value': '',
        'icon': Icons.directions_transit,
        'color': Theme.of(context).primaryColor,
      },
    );

    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: selectedVehicle['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(
        selectedVehicle['icon'],
        color: selectedVehicle['color'],
        size: 16,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isDropdownOpen = false;
            });
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 80.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 16),
                  Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Please fill in the details below to continue',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Name Field
                  _buildNeumorphicField(
                    label: AppLocalizations.of(context)!.fullName!,
                    imagePath: AppImages.icName,
                    errorText: _nameError,
                    child: TextField(
                      controller: _nameController,
                      style: const TextStyle(fontSize: 15),
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        hintText: 'Enter your full name',
                        hintStyle: TextStyle(
                          fontSize: 15,
                          color: Colors.black38,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Phone Field
                  _buildNeumorphicField(
                    label: AppLocalizations.of(context)!.mobileNumber!,
                    imagePath: AppImages.icPhone,
                    errorText: _phoneError,
                    child: TextField(
                      controller: _phoneController,
                      style: const TextStyle(fontSize: 15),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      decoration: const InputDecoration(
                        hintText: 'Enter 10-digit mobile number',
                        hintStyle: TextStyle(
                          fontSize: 15,
                          color: Colors.black38,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Email Field
                  _buildNeumorphicField(
                    label: AppLocalizations.of(context)!.emailAddress!,
                    imagePath: AppImages.icMail,
                    errorText: _emailError,
                    child: TextField(
                      controller: _emailController,
                      style: const TextStyle(fontSize: 15),
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Enter your email address (optional)',
                        hintStyle: TextStyle(
                          fontSize: 15,
                          color: Colors.black38,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Vehicle Type Field (Label)
                  Padding(
                    padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
                    child: Text(
                      AppLocalizations.of(context)!.vehicleType!,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor.withOpacity(0.8),
                      ),
                    ),
                  ),

                  // Custom Vehicle Dropdown
                  _buildCustomVehicleDropdown(),

                  // Vehicle Error Text
                  if (_vehicleError != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 4.0, top: 6.0),
                      child: Text(
                        _vehicleError!,
                        style: TextStyle(
                          color: Colors.red[700],
                          fontSize: 12.0,
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Verification Text
                  Padding(
                    padding: const EdgeInsets.only(left: 4.0),
                    child: Text(
                      AppLocalizations.of(context)!.verificationText!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Continue Button
        PositionedDirectional(
          bottom: 0,
          start: 0,
          end: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _isDropdownOpen = false;
                  });
                  _validateFields();
                  if (_nameError == null &&
                      _phoneError == null &&
                      (_emailError == null) &&
                      _vehicleError == null) {
                    // Save user data to SharedPreferences
                    await _saveUserData();

                    // Navigate to verification screen
                    // Navigator.pushNamed(context, LoginRoutes.verification);
                    context.go("/login/otp");
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                child: Text(
                  AppLocalizations.of(context)!.continueText!.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
