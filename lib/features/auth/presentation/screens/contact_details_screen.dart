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
import 'dart:io';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/utils/local_data.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_event.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_state.dart';
import 'package:zye_rides/features/auth/presentation/service/login_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zye_rides/features/auth/presentation/service/register_model.dart';

class ContactDetailsScreen extends StatefulWidget {
  const ContactDetailsScreen({super.key});

  @override
  State<ContactDetailsScreen> createState() => _ContactDetailsScreenState();
}

class _ContactDetailsScreenState extends State<ContactDetailsScreen> {
  @override
  Widget build(BuildContext context) {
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
        child: const RegisterForm(),
      ),
    );
  }
}

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  RegisterFormState createState() => RegisterFormState();
}

class RegisterFormState extends State<RegisterForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _addressController =
      TextEditingController(text: 'No. 12, MG Road, Indiranagar');

// Add controllers
  final TextEditingController _vehicleModelController = TextEditingController();
  final TextEditingController _vehicleRegNoController = TextEditingController();

  bool _isVehicleDropdownOpen = false;
  bool _isGenderDropdownOpen = false;

  String? _nameError;
  String? _genderError;
  String? _phoneError;
  String? _emailError;
  String? _dobError;
  String? _addressError;
  String? _selectedVehicleType;
  String? _vehicleError;
  String? _vehicleModelError;
  String? _vehicleRegError;
  String? _govIdError;
  String? _driveLicenseError;
  String? _insuranceError;
  String? _carPhotoWithNumberPlateError;
  String? _rcBookError;
  String? _businessLicenseError;
  String? _tradeLicenseError;
  String? _uploadPhotoError;

  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    _selectedVehicleType = null;
    _loadPhoneNumber();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    _vehicleModelController.dispose();
    _vehicleRegNoController.dispose();

    _nameError = null;
    _genderError = null;
    _phoneError = null;
    _emailError = null;
    _selectedVehicleType = null;
    _vehicleError = null;
    _dobError = null;
    _addressError = null;
    _vehicleModelError = null;
    _vehicleRegError = null;
    _govIdError = null;
    _driveLicenseError = null;
    _insuranceError = null;
    _carPhotoWithNumberPlateError = null;
    _rcBookError = null;
    _businessLicenseError = null;
    _tradeLicenseError = null;
    _uploadPhotoError = null;

    super.dispose();
  }

  Future<void> _loadPhoneNumber() async {
    final savedPhone = await SharedPrefHelper.getUserMobile();
    setState(() {
      _phoneController.text = savedPhone;
    });
  }

  // File tracking - store both file names and File objects
  final Map<String, String?> _fileNames = {
    'photo': null,
    'govtID': null,
    'licence': null,
    'insurance': null,
    'carPhoto': null,
    'rc': null,
    'businessLicense': null,
    'tradeLicense': null,
  };

  final Map<String, File?> _files = {
    'photo': null,
    'govtID': null,
    'licence': null,
    'insurance': null,
    'carPhoto': null,
    'rc': null,
    'businessLicense': null,
    'tradeLicense': null,
  };

  // Gender options with icons and colors
  final List<Map<String, dynamic>> _genderOptions = [
    {
      'value': 'Male',
      'icon': Icons.man,
      'color': Color(0xFF42A5F5), // Blue
    },
    {
      'value': 'Female',
      'icon': Icons.woman,
      'color': Color(0xFFEC407A), // Pink
    },
    {
      'value': 'Other',
      'icon': Icons.people,
      'color': kMainColor, // Theme color
    },
  ];

  bool _validateEmail(String email) {
    if (email.isEmpty) return true; // Optional field

    final emailRegExp = RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@'
        r'((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|'
        r'(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$'
    );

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

      _genderError = _selectedGender == null ? "Please select gender" : null;

      // Phone validation
      if (_phoneController.text.trim().isEmpty) {
        _phoneError = 'Please enter your phone number';
      } else if (!_validateIndianPhone(_phoneController.text.trim())) {
        _phoneError = 'Please enter a valid Indian mobile number';
      } else {
        _phoneError = null;
      }

      // Email validation (optional but must be valid if provided)
      _emailError = _validateEmail(_emailController.text.trim())
          ? 'Please enter a valid email address'
          : null;

      _dobError = _dobController.text.trim().isEmpty
          ? 'Please enter date of birth'
          : null;

      _addressError = _addressController.text.trim().isEmpty
          ? 'Please enter your address'
          : null;

      // Vehicle type validation
      _vehicleError =
          _selectedVehicleType == null ? 'Please select a vehicle type' : null;

      _vehicleModelError = _vehicleModelController.text.trim().isEmpty
          ? 'Enter vehicle model'
          : null;

      _vehicleRegError = _vehicleRegNoController.text.trim().isEmpty
          ? 'Enter registration number'
          : null;

      _govIdError = (_fileNames["govtID"] == null && _files["govtID"] == null)
          ? "Please upload the government Id proof"
          : null;
      _driveLicenseError =
          (_fileNames["licence"] == null && _files["licence"] == null)
              ? "Please upload your driving license"
              : null;
      _insuranceError =
          (_fileNames["insurance"] == null && _files["insurance"] == null)
              ? "Please upload insurance document"
              : null;
      _carPhotoWithNumberPlateError =
          (_fileNames["carPhoto"] == null && _files["carPhoto"] == null)
              ? "Please upload vehicle picture with number plate"
              : null;
      _rcBookError = (_fileNames["rc"] == null && _files["rc"] == null)
          ? "Please upload vehicle's registration certificate"
          : null;
      _businessLicenseError = (_fileNames["businessLicense"] == null &&
              _files["businessLicense"] == null)
          ? "Please upload business license document"
          : null;
      _tradeLicenseError =
          (_fileNames["tradeLicense"] == null && _files["tradeLicense"] == null)
              ? "Please upload trade license document"
              : null;
      _uploadPhotoError =
          (_fileNames["photo"] == null && _files["photo"] == null)
              ? "Please upload your picture"
              : null;
    });
  }

  Future<void> _selectDOB() async {
    final ThemeData theme = Theme.of(context);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime(DateTime.now().year - 18, 12, 31),
      helpText: "Select Date of Birth",
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: theme.primaryColor, // Header background
              onPrimary: Colors.white, // Header text color
              onSurface: Colors.black87, // Body text color
            ),
            dialogBackgroundColor: const Color(0xFFF5F7FA), // Dialog BG
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: theme.primaryColor, // OK/CANCEL button color
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dobController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _pickFile(String type) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
    );

    if (result != null && result.files.single.path != null) {
      PlatformFile file = result.files.first;
      final filePath = file.path!;
      setState(() {
        _fileNames[type] = file.name;
        _files[type] = File(filePath);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('File selected: ${file.name}'),
          backgroundColor: Theme.of(context).primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  String toTitleCase(String text) {
    if (text.isEmpty) return text;

    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  Future<void> _updateProfile() async {
    // Validate form fields
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _selectedGender == null ||
        _selectedVehicleType == null ||
        _dobController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _vehicleModelController.text.isEmpty ||
        _vehicleRegNoController.text.isEmpty ||
        _files["govtID"] == null ||
        _files["licence"] == null ||
        _files["insurance"] == null ||
        _files["photo"] == null ||
        _files["carPhoto"] == null ||
        _files["rc"] == null ||
        _files["businessLicense"] == null ||
        _files["tradeLicense"] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill all required fields'),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    final req = RegisterUserRequest(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      gender: _selectedGender!,
      vehicleType: _selectedVehicleType!.toLowerCase(),
      dob: _dobController.text.trim(),
      address: _addressController.text.trim(),
      city: "",
      state: "",
      country: "",
      deviceDetails: "",
      vehicleModel: _vehicleModelController.text.trim(),
      vehicleRegNo: _vehicleRegNoController.text.trim(),
      govtId: _files["govtID"],
      drivingLicense: _files["licence"],
      insurance: _files["insurance"],
      photo: _files["photo"],
      carPhotoWithNumberPlate: _files["carPhoto"],
      regCertificate: _files["rc"],
      businessLicense: _files["businessLicense"],
      tradeLicense: _files["tradeLicense"],
    );

    print("Register request ::: $req");

    context.read<AuthBloc>().add(RegisterUser(req));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
          context.go("/account"); // change route
        }

        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 20.0),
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
                    _buildCustomGenderDropdown(),
                    const SizedBox(height: 18),
                    _buildNeumorphicField(
                      label: AppLocalizations.of(context)!.dateOfBirth!,
                      iconData: Icons.calendar_month,
                      errorText: _dobError,
                      child: TextField(
                        controller: _dobController,
                        style: const TextStyle(fontSize: 15),
                        readOnly: true,
                        onTap: _selectDOB,
                        decoration: const InputDecoration(
                          hintText: "Select date of birth",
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
                    _buildCustomVehicleDropdown(),
                    const SizedBox(height: 18),
                    // Vehicle Model
                    _buildNeumorphicField(
                      label: "Vehicle Model",
                      errorText: _vehicleModelError,
                      child: TextField(
                        controller: _vehicleModelController,
                        style: const TextStyle(fontSize: 15),
                        decoration: const InputDecoration(
                          hintText: 'Ex: Swift Dzire',
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

// Vehicle Registration Number
                    _buildNeumorphicField(
                      label: "Registration Number",
                      errorText: _vehicleRegError,
                      child: TextField(
                        controller: _vehicleRegNoController,
                        style: const TextStyle(fontSize: 15),
                        decoration: const InputDecoration(
                          hintText: 'Ex: KA01AB1234',
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Email Field
                    _buildNeumorphicField(
                      label: AppLocalizations.of(context)!.address!,
                      imagePath: AppImages.icLocation,
                      errorText: _addressError,
                      child: TextField(
                        controller: _addressController,
                        style: const TextStyle(fontSize: 15),
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'Enter your detailed address',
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
                    const SizedBox(height: 30),

                    // Documentation Section
                    Text(
                      AppLocalizations.of(context)
                              ?.documentation
                              ?.toUpperCase() ??
                          'DOCUMENTATION',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor.withOpacity(0.8),
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Document Upload Items
                    DocumentUploadItem(
                      icon: Icons.assignment_ind,
                      title: AppLocalizations.of(context)?.govtID ??
                          'Government ID',
                      fileName: _fileNames['govtID'],
                      onUpload: () => _pickFile('govtID'),
                      errorText: _govIdError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.card_membership,
                      title: AppLocalizations.of(context)?.licence ??
                          'Driving License',
                      fileName: _fileNames['licence'],
                      onUpload: () => _pickFile('licence'),
                      errorText: _driveLicenseError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.security,
                      title: AppLocalizations.of(context)?.insurance ??
                          'Insurance',
                      fileName: _fileNames['insurance'],
                      onUpload: () => _pickFile('insurance'),
                      errorText: _insuranceError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.directions_car,
                      title: AppLocalizations.of(context)
                              ?.carPhotoWithNumberPlate ??
                          'Car Photo with Number Plate',
                      fileName: _fileNames['carPhoto'],
                      onUpload: () => _pickFile('carPhoto'),
                      errorText: _carPhotoWithNumberPlateError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.book,
                      title: AppLocalizations.of(context)?.rc ?? 'RC Book',
                      fileName: _fileNames['rc'],
                      onUpload: () => _pickFile('rc'),
                      errorText: _rcBookError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.book,
                      title: AppLocalizations.of(context)?.businessLicense ??
                          'Business License',
                      fileName: _fileNames['businessLicense'],
                      onUpload: () => _pickFile('businessLicense'),
                      errorText: _businessLicenseError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.book,
                      title: AppLocalizations.of(context)?.tradeLicense ??
                          'Trade License',
                      fileName: _fileNames['tradeLicense'],
                      onUpload: () => _pickFile('tradeLicense'),
                      errorText: _tradeLicenseError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    DocumentUploadItem(
                      icon: Icons.book,
                      title: AppLocalizations.of(context)?.uploadPhoto ??
                          'Upload Photo',
                      fileName: _fileNames['photo'],
                      onUpload: () => _pickFile('photo'),
                      errorText: _uploadPhotoError,
                      primaryColor: Theme.of(context).primaryColor,
                    ),

                    const SizedBox(height: 20),

                    // Verification Text
                    Center(
                      child: Text(
                        AppLocalizations.of(context)!.verificationText!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                    // Spacer to ensure button doesn't overlap content
                    const SizedBox(height: 20),

                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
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
                        padding: const EdgeInsets.only(
                            left: 16.0, right: 16.0, top: 16.0),
                        child: ElevatedButton(
                          onPressed: state is AuthLoading
                              ? null
                              : () async {
                                  setState(() {
                                    _isGenderDropdownOpen = false;
                                    _isVehicleDropdownOpen = false;
                                  });
                                  _validateFields();
                                  _updateProfile();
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
                          child: state is AuthLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  AppLocalizations.of(context)!
                                      .continueText!
                                      .toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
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

  // Custom Gender Dropdown
  Widget _buildCustomGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            'Gender',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColor.withOpacity(0.8),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              _isGenderDropdownOpen = !_isGenderDropdownOpen;
              if (_isVehicleDropdownOpen) _isVehicleDropdownOpen = false;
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
                  borderRadius: _isGenderDropdownOpen
                      ? const BorderRadius.vertical(top: Radius.circular(14))
                      : BorderRadius.circular(14),
                  boxShadow: [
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
                      // Gender icon
                      _selectedGender == null
                          ? Icon(
                              Icons.people,
                              size: 20,
                              color: Theme.of(context)
                                  .primaryColor
                                  .withOpacity(0.7),
                            )
                          : _getSelectedGenderIcon(),
                      const SizedBox(width: 12),

                      // Gender text
                      Expanded(
                        child: Text(
                          _selectedGender ?? 'Select gender',
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedGender == null
                                ? Colors.black38
                                : Colors.black87,
                          ),
                        ),
                      ),

                      // Dropdown indicator
                      AnimatedRotation(
                        turns: _isGenderDropdownOpen ? 0.5 : 0,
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
                height:
                    _isGenderDropdownOpen ? _genderOptions.length * 55.0 : 0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(14),
                  ),
                  boxShadow: _isGenderDropdownOpen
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
                      children: _genderOptions.map((gender) {
                        final bool isSelected =
                            _selectedGender == gender['value'];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedGender = gender['value'];
                              _isGenderDropdownOpen = false;
                            });
                          },
                          child: Container(
                            height: 55,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? gender['color'].withOpacity(0.1)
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
                                    color: gender['color'].withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    gender['icon'],
                                    color: gender['color'],
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Text(
                                  gender['value'],
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? gender['color']
                                        : Colors.black87,
                                  ),
                                ),
                                const Spacer(),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle,
                                    color: gender['color'],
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
        ),
        if (_genderError != null)
          Padding(
            padding: const EdgeInsets.only(left: 4.0, top: 6.0),
            child: Text(
              _genderError!,
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 12.0,
              ),
            ),
          ),
      ],
    );
  }

  // Get icon for selected gender
  Widget _getSelectedGenderIcon() {
    final selectedGender = _genderOptions.firstWhere(
      (gender) => gender['value'] == _selectedGender,
      orElse: () => {
        'value': '',
        'icon': Icons.people,
        'color': Theme.of(context).primaryColor,
      },
    );

    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: selectedGender['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(
        selectedGender['icon'],
        color: selectedGender['color'],
        size: 16,
      ),
    );
  }

  // A modern custom dropdown widget for vehicle selection
  Widget _buildCustomVehicleDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        // Dropdown header
        InkWell(
          onTap: () {
            setState(() {
              _isVehicleDropdownOpen = !_isVehicleDropdownOpen;
              if (_isGenderDropdownOpen) _isGenderDropdownOpen = false;
            });
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: _isVehicleDropdownOpen
                      ? const BorderRadius.vertical(top: Radius.circular(14))
                      : BorderRadius.circular(14),
                  boxShadow: _isVehicleDropdownOpen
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
                              color: Theme.of(context)
                                  .primaryColor
                                  .withOpacity(0.7),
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
                        turns: _isVehicleDropdownOpen ? 0.5 : 0,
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
                height:
                    _isVehicleDropdownOpen ? vehicleOptions.length * 55.0 : 0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(14),
                  ),
                  boxShadow: _isVehicleDropdownOpen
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
                      children: vehicleOptions.map((vehicle) {
                        final bool isSelected =
                            _selectedVehicleType == vehicle['value'];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedVehicleType = vehicle['value'];
                              _isVehicleDropdownOpen = false;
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
        ),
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
      ],
    );
  }

  // Get icon for selected vehicle
  Widget _getSelectedVehicleIcon() {
    final selectedVehicle = vehicleOptions.firstWhere(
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
}

class DocumentUploadItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? fileName;
  final VoidCallback onUpload;
  final Color primaryColor;
  final String? errorText;

  const DocumentUploadItem({
    super.key,
    required this.icon,
    required this.title,
    required this.fileName,
    required this.onUpload,
    required this.primaryColor,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fileName ?? 'Not uploaded yet',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onUpload,
                  icon: Icon(
                    Icons.upload_file,
                    color: primaryColor,
                    size: 22,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 4.0, top: 6.0),
            child: Text(
              errorText!,
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 12.0,
              ),
            ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// Domain entity for profile update request
class ProfileUpdateRequest {
  final String name;
  final String email;
  final String phoneNumber;
  final String gender;
  final String primaryVehicleType;
  final List<VehicleInfo> vehicles;
  final String? dateOfBirth;
  final String? detailedAddress;
  final String? city;
  final String? state;
  final String? country;
  final String? systemGeneratedOtp;
  final String? enteredOtp;
  final List<String> roles;
  final String? tcAccepted;
  final String? deviceDetails;

  // File paths for upload
  final File? photo;
  final File? govtId;
  final File? drivingLicense;
  final File? insurance;
  final File? carPhotoWithNumberPlate;
  final File? regCertificate;
  final File? businessLicense;
  final File? tradeLicense;

  // URLs if files already uploaded
  final String? govtIdURL;
  final String? drivingLicenseURL;
  final String? insuranceURL;
  final String? photoURL;
  final String? carPhotoWithNumberPlateURL;
  final String? regCertificateURL;
  final String? businessLicenseURL;
  final String? tradeLicenseURL;

  ProfileUpdateRequest({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.primaryVehicleType,
    required this.vehicles,
    this.dateOfBirth,
    this.detailedAddress,
    this.city,
    this.state,
    this.country,
    this.systemGeneratedOtp,
    this.enteredOtp,
    this.roles = const ['DRIVER'],
    this.tcAccepted,
    this.deviceDetails,
    this.photo,
    this.govtId,
    this.drivingLicense,
    this.insurance,
    this.carPhotoWithNumberPlate,
    this.regCertificate,
    this.businessLicense,
    this.tradeLicense,
    this.govtIdURL,
    this.drivingLicenseURL,
    this.insuranceURL,
    this.photoURL,
    this.carPhotoWithNumberPlateURL,
    this.regCertificateURL,
    this.businessLicenseURL,
    this.tradeLicenseURL,
  });
}

class VehicleInfo {
  final String? vehicleId;
  final String vehicleType;
  final String registrationNumber;
  final String? make;
  final String? model;
  final int? year;

  VehicleInfo({
    this.vehicleId,
    required this.vehicleType,
    required this.registrationNumber,
    this.make,
    this.model,
    this.year,
  });
}
