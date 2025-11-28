// import 'package:flutter/material.dart';
// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'dart:math';

// class DriverProfilePage extends StatelessWidget {
//   final String? phoneNumber;

//   const DriverProfilePage({super.key, this.phoneNumber});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xFFF5F7FA),
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios,
//             color: Theme.of(context).primaryColor,
//             size: 20,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           AppLocalizations.of(context)?.editProfile ?? 'Edit Profile',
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
//         slideCurve: Curves.easeOutQuad,
//         child: const ProfileFormView(),
//       ),
//     );
//   }
// }

// class ProfileFormView extends StatefulWidget {
//   const ProfileFormView({super.key});

//   @override
//   ProfileFormViewState createState() => ProfileFormViewState();
// }

// class ProfileFormViewState extends State<ProfileFormView> {
//   // Form controllers
//   final TextEditingController _nameController = TextEditingController(text: 'George Anderson');
//   final TextEditingController _emailController = TextEditingController(text: 'deliveryman@email.com');
//   final TextEditingController _phoneController = TextEditingController(text: '+1 987 654 3210');

//   // Selection values
//   String? _selectedCategory;
//   String? _selectedGender;

//   // Vehicle type options with icons and colors
//   final List<Map<String, dynamic>> _vehicleOptions = [
//     {
//       'value': 'Hatchback',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF42A5F5), // Blue
//     },
//     {
//       'value': 'Sedan',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF26A69A), // Teal
//     },
//     {
//       'value': 'Station-Wagon',
//       'icon': Icons.airport_shuttle,
//       'color': Color(0xFFEC407A), // Pink
//     },
//     {
//       'value': 'SUV',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF7E57C2), // Purple
//     },
//     {
//       'value': 'Hatchback-AC',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF42A5F5), // Blue
//       'hasAC': true,
//     },
//     {
//       'value': 'Sedan-AC',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF26A69A), // Teal
//       'hasAC': true,
//     },
//     {
//       'value': 'Station-Wagon-AC',
//       'icon': Icons.airport_shuttle,
//       'color': Color(0xFFEC407A), // Pink
//       'hasAC': true,
//     },
//     {
//       'value': 'SUV-AC',
//       'icon': Icons.directions_car,
//       'color': Color(0xFF7E57C2), // Purple
//       'hasAC': true,
//     },
//   ];

//   // Gender options with icons and colors
//   final List<Map<String, dynamic>> _genderOptions = [
//     {
//       'value': 'Male',
//       'icon': Icons.man,
//       'color': Color(0xFF42A5F5), // Blue
//     },
//     {
//       'value': 'Female',
//       'icon': Icons.woman,
//       'color': Color(0xFFEC407A), // Pink
//     },
//     {
//       'value': 'Other',
//       'icon': Icons.people,
//       'color': kMainColor, // Theme color
//     },
//   ];

//   // Dropdown open status
//   bool _isVehicleDropdownOpen = false;
//   bool _isGenderDropdownOpen = false;

//   // File tracking
//   final Map<String, String?> _fileNames = {
//     'photo': null,
//     'govtID': null,
//     'licence': null,
//     'insurance': null,
//     'carPhoto': null,
//     'rc': null,
//   };

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickFile(String type) async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
//     );

//     if (result != null) {
//       PlatformFile file = result.files.first;
//       setState(() {
//         _fileNames[type] = file.name;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('File selected: ${file.name}'),
//           backgroundColor: Theme.of(context).primaryColor,
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//       );
//     }
//   }

//   Future<void> _takePhoto() async {
//     final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
//     if (image != null) {
//       setState(() {
//         _fileNames['photo'] = image.name;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Photo captured successfully'),
//           backgroundColor: Theme.of(context).primaryColor,
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//       );
//     }
//   }

//   void _updateProfile() {
//     // Validate form fields
//     if (_nameController.text.isEmpty || _emailController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Please fill all required fields'),
//           backgroundColor: Colors.red[700],
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//       );
//       return;
//     }

//     // Proceed with update
//     Navigator.popAndPushNamed(context, PageRoutes.accountPage);
//   }

//   // Helper method to build neumorphic input fields
//   Widget _buildNeumorphicField({
//     required String label,
//     required Widget child,
//     String? imagePath,
//     IconData? icon,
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
//                 ] else if (icon != null) ...[
//                   Icon(
//                     icon,
//                     size: 18,
//                     color: Theme.of(context).primaryColor.withOpacity(0.7),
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

//   // Custom Vehicle Dropdown
//   Widget _buildCustomVehicleDropdown() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
//           child: Text(
//             AppLocalizations.of(context)?.vehicleType ?? 'Vehicle Category',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Theme.of(context).primaryColor.withOpacity(0.8),
//             ),
//           ),
//         ),
//         InkWell(
//           onTap: () {
//             setState(() {
//               _isVehicleDropdownOpen = !_isVehicleDropdownOpen;
//               // Close gender dropdown if open
//               if (_isGenderDropdownOpen) _isGenderDropdownOpen = false;
//             });
//           },
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Dropdown header
//               Container(
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: _isVehicleDropdownOpen
//                       ? const BorderRadius.vertical(top: Radius.circular(14))
//                       : BorderRadius.circular(14),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                       spreadRadius: 1,
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 12.0),
//                   child: Row(
//                     children: [
//                       // Vehicle icon
//                       _selectedCategory == null
//                           ? Icon(
//                               Icons.directions_car,
//                               size: 20,
//                               color: Theme.of(context).primaryColor.withOpacity(0.7),
//                             )
//                           : _getSelectedVehicleIcon(),
//                       const SizedBox(width: 12),

//                       // Vehicle text
//                       Expanded(
//                         child: Text(
//                           _selectedCategory ?? 'Select vehicle category',
//                           style: TextStyle(
//                             fontSize: 15,
//                             color: _selectedCategory == null ? Colors.black38 : Colors.black87,
//                           ),
//                         ),
//                       ),

//                       // Dropdown indicator
//                       AnimatedRotation(
//                         turns: _isVehicleDropdownOpen ? 0.5 : 0,
//                         duration: const Duration(milliseconds: 300),
//                         child: Icon(
//                           Icons.keyboard_arrow_down_rounded,
//                           color: Theme.of(context).primaryColor,
//                           size: 24,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // Dropdown items
//               AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 height: _isVehicleDropdownOpen ? min(_vehicleOptions.length * 55.0, 240) : 0,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: const BorderRadius.vertical(
//                     bottom: Radius.circular(14),
//                   ),
//                   boxShadow: _isVehicleDropdownOpen ? [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                       spreadRadius: 1,
//                     ),
//                   ] : [],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.vertical(
//                     bottom: Radius.circular(14),
//                   ),
//                   child: _isVehicleDropdownOpen ? ListView.builder(
//                     shrinkWrap: true,
//                     itemCount: _vehicleOptions.length,
//                     padding: EdgeInsets.zero,
//                     itemBuilder: (context, index) {
//                       final vehicle = _vehicleOptions[index];
//                       final bool isSelected = _selectedCategory == vehicle['value'];
//                       return InkWell(
//                         onTap: () {
//                           setState(() {
//                             _selectedCategory = vehicle['value'];
//                             _isVehicleDropdownOpen = false;
//                           });
//                         },
//                         child: Container(
//                           height: 55,
//                           padding: const EdgeInsets.symmetric(horizontal: 16),
//                           decoration: BoxDecoration(
//                             color: isSelected ? vehicle['color'].withOpacity(0.1) : Colors.white,
//                             border: Border(
//                               bottom: BorderSide(
//                                 color: Colors.grey.withOpacity(0.1),
//                                 width: 1,
//                               ),
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 32,
//                                 height: 32,
//                                 decoration: BoxDecoration(
//                                   color: vehicle['color'].withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Stack(
//                                   alignment: Alignment.center,
//                                   children: [
//                                     Icon(
//                                       vehicle['icon'],
//                                       color: vehicle['color'],
//                                       size: 18,
//                                     ),
//                                     if (vehicle['hasAC'] == true)
//                                       Positioned(
//                                         right: 0,
//                                         top: 0,
//                                         child: Container(
//                                           width: 10,
//                                           height: 10,
//                                           decoration: BoxDecoration(
//                                             color: Colors.lightBlue,
//                                             shape: BoxShape.circle,
//                                             border: Border.all(
//                                               color: Colors.white,
//                                               width: 1,
//                                             ),
//                                           ),
//                                           child: const Icon(
//                                             Icons.ac_unit,
//                                             size: 6,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                       ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Text(
//                                 vehicle['value'],
//                                 style: TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                                   color: isSelected
//                                       ? vehicle['color']
//                                       : Colors.black87,
//                                 ),
//                               ),
//                               const Spacer(),
//                               if (isSelected)
//                                 Icon(
//                                   Icons.check_circle,
//                                   color: vehicle['color'],
//                                   size: 20,
//                                 ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ) : null,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // Custom Gender Dropdown
//   Widget _buildCustomGenderDropdown() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
//           child: Text(
//             'Gender',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Theme.of(context).primaryColor.withOpacity(0.8),
//             ),
//           ),
//         ),
//         InkWell(
//           onTap: () {
//             setState(() {
//               _isGenderDropdownOpen = !_isGenderDropdownOpen;
//               // Close vehicle dropdown if open
//               if (_isVehicleDropdownOpen) _isVehicleDropdownOpen = false;
//             });
//           },
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Dropdown header
//               Container(
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: _isGenderDropdownOpen
//                       ? const BorderRadius.vertical(top: Radius.circular(14))
//                       : BorderRadius.circular(14),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                       spreadRadius: 1,
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 12.0),
//                   child: Row(
//                     children: [
//                       // Gender icon
//                       _selectedGender == null
//                           ? Icon(
//                               Icons.people,
//                               size: 20,
//                               color: Theme.of(context).primaryColor.withOpacity(0.7),
//                             )
//                           : _getSelectedGenderIcon(),
//                       const SizedBox(width: 12),

//                       // Gender text
//                       Expanded(
//                         child: Text(
//                           _selectedGender ?? 'Select gender',
//                           style: TextStyle(
//                             fontSize: 15,
//                             color: _selectedGender == null ? Colors.black38 : Colors.black87,
//                           ),
//                         ),
//                       ),

//                       // Dropdown indicator
//                       AnimatedRotation(
//                         turns: _isGenderDropdownOpen ? 0.5 : 0,
//                         duration: const Duration(milliseconds: 300),
//                         child: Icon(
//                           Icons.keyboard_arrow_down_rounded,
//                           color: Theme.of(context).primaryColor,
//                           size: 24,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // Dropdown items
//               AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 height: _isGenderDropdownOpen ? _genderOptions.length * 55.0 : 0,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: const BorderRadius.vertical(
//                     bottom: Radius.circular(14),
//                   ),
//                   boxShadow: _isGenderDropdownOpen ? [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                       spreadRadius: 1,
//                     ),
//                   ] : [],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.vertical(
//                     bottom: Radius.circular(14),
//                   ),
//                   child: SingleChildScrollView(
//                     physics: const NeverScrollableScrollPhysics(),
//                     child: Column(
//                       children: _genderOptions.map((gender) {
//                         final bool isSelected = _selectedGender == gender['value'];
//                         return InkWell(
//                           onTap: () {
//                             setState(() {
//                               _selectedGender = gender['value'];
//                               _isGenderDropdownOpen = false;
//                             });
//                           },
//                           child: Container(
//                             height: 55,
//                             padding: const EdgeInsets.symmetric(horizontal: 16),
//                             decoration: BoxDecoration(
//                               color: isSelected ? gender['color'].withOpacity(0.1) : Colors.white,
//                               border: Border(
//                                 bottom: BorderSide(
//                                   color: Colors.grey.withOpacity(0.1),
//                                   width: 1,
//                                 ),
//                               ),
//                             ),
//                             child: Row(
//                               children: [
//                                 Container(
//                                   width: 32,
//                                   height: 32,
//                                   decoration: BoxDecoration(
//                                     color: gender['color'].withOpacity(0.1),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Icon(
//                                     gender['icon'],
//                                     color: gender['color'],
//                                     size: 18,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 16),
//                                 Text(
//                                   gender['value'],
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                                     color: isSelected
//                                         ? gender['color']
//                                         : Colors.black87,
//                                   ),
//                                 ),
//                                 const Spacer(),
//                                 if (isSelected)
//                                   Icon(
//                                     Icons.check_circle,
//                                     color: gender['color'],
//                                     size: 20,
//                                   ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // Get icon for selected vehicle
//   Widget _getSelectedVehicleIcon() {
//     final selectedVehicle = _vehicleOptions.firstWhere(
//       (vehicle) => vehicle['value'] == _selectedCategory,
//       orElse: () => {
//         'value': '',
//         'icon': Icons.directions_car,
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
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Icon(
//             selectedVehicle['icon'],
//             color: selectedVehicle['color'],
//             size: 16,
//           ),
//           if (selectedVehicle['hasAC'] == true)
//             Positioned(
//               right: 0,
//               top: 0,
//               child: Container(
//                 width: 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: Colors.white,
//                     width: 1,
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.ac_unit,
//                   size: 4,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   // Get icon for selected gender
//   Widget _getSelectedGenderIcon() {
//     final selectedGender = _genderOptions.firstWhere(
//       (gender) => gender['value'] == _selectedGender,
//       orElse: () => {
//         'value': '',
//         'icon': Icons.people,
//         'color': Theme.of(context).primaryColor,
//       },
//     );

//     return Container(
//       width: 26,
//       height: 26,
//       decoration: BoxDecoration(
//         color: selectedGender['color'].withOpacity(0.1),
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Icon(
//         selectedGender['icon'],
//         color: selectedGender['color'],
//         size: 16,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _isVehicleDropdownOpen = false;
//           _isGenderDropdownOpen = false;
//         });
//       },
//       child: Stack(
//         children: [
//           // Main content
//           SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 80.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Profile Photo Section
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         AppLocalizations.of(context)?.featureImage?.toUpperCase() ?? 'PROFILE PHOTO',
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                           color: Theme.of(context).primaryColor.withOpacity(0.8),
//                           letterSpacing: 1.0,
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       Row(
//                         children: [
//                           Container(
//                             width: 80,
//                             height: 80,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               shape: BoxShape.circle,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.2),
//                                   offset: const Offset(0, 3),
//                                   blurRadius: 8,
//                                 ),
//                               ],
//                               image: const DecorationImage(
//                                 image: AssetImage('images/profile.png'),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 20),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   _fileNames['photo'] ?? 'No photo selected',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey[700],
//                                   ),
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 const SizedBox(height: 10),
//                                 Row(
//                                   children: [
//                                     // Camera button
//                                     OutlinedButton.icon(
//                                       onPressed: _takePhoto,
//                                       icon: Icon(
//                                         Icons.camera_alt,
//                                         size: 16,
//                                         color: Theme.of(context).primaryColor,
//                                       ),
//                                       label: Text(
//                                         'Camera',
//                                         style: TextStyle(
//                                           color: Theme.of(context).primaryColor,
//                                         ),
//                                       ),
//                                       style: OutlinedButton.styleFrom(
//                                         side: BorderSide(
//                                           color: Theme.of(context).primaryColor,
//                                         ),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(12),
//                                         ),
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 10,
//                                           vertical: 6,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     // Gallery button
//                                     OutlinedButton.icon(
//                                       onPressed: () => _pickFile('photo'),
//                                       icon: Icon(
//                                         Icons.photo_library,
//                                         size: 16,
//                                         color: Theme.of(context).primaryColor,
//                                       ),
//                                       label: Text(
//                                         'Gallery',
//                                         style: TextStyle(
//                                           color: Theme.of(context).primaryColor,
//                                         ),
//                                       ),
//                                       style: OutlinedButton.styleFrom(
//                                         side: BorderSide(
//                                           color: Theme.of(context).primaryColor,
//                                         ),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(12),
//                                         ),
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 10,
//                                           vertical: 6,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   // Personal Information
//                   Text(
//                     AppLocalizations.of(context)?.profileInfo?.toUpperCase() ?? 'PERSONAL INFORMATION',
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600,
//                       color: Theme.of(context).primaryColor.withOpacity(0.8),
//                       letterSpacing: 1.0,
//                     ),
//                   ),
//                   const SizedBox(height: 16),

//                   // Name Field
//                   _buildNeumorphicField(
//                     label: AppLocalizations.of(context)?.fullName ?? 'Full Name',
//                     icon: Icons.person,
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
//                   const SizedBox(height: 16),

//                   // Gender Custom Dropdown
//                   _buildCustomGenderDropdown(),
//                   const SizedBox(height: 16),

//                   // Phone Field (Read-only)
//                   _buildNeumorphicField(
//                     label: AppLocalizations.of(context)?.mobileNumber ?? 'Mobile Number',
//                     icon: Icons.phone,
//                     child: TextField(
//                      controller: _phoneController,
//                      style: const TextStyle(fontSize: 15),
//                      readOnly: true,
//                      decoration: const InputDecoration(
//                        border: InputBorder.none,
//                        isDense: true,
//                        contentPadding: EdgeInsets.symmetric(vertical: 14),
//                      ),
//                    ),
//                  ),
//                  const SizedBox(height: 16),

//                  // Email Field
//                  _buildNeumorphicField(
//                    label: AppLocalizations.of(context)?.emailAddress ?? 'Email Address',
//                    icon: Icons.email,
//                    child: TextField(
//                      controller: _emailController,
//                      style: const TextStyle(fontSize: 15),
//                      keyboardType: TextInputType.emailAddress,
//                      decoration: const InputDecoration(
//                        hintText: 'Enter your email address',
//                        hintStyle: TextStyle(
//                          fontSize: 15,
//                          color: Colors.black38,
//                        ),
//                        border: InputBorder.none,
//                        isDense: true,
//                        contentPadding: EdgeInsets.symmetric(vertical: 14),
//                      ),
//                    ),
//                  ),
//                  const SizedBox(height: 16),

//                  // Vehicle Category Custom Dropdown
//                  _buildCustomVehicleDropdown(),

//                  const SizedBox(height: 30),

//                  // Documentation Section
//                  Text(
//                    AppLocalizations.of(context)?.documentation?.toUpperCase() ?? 'DOCUMENTATION',
//                    style: TextStyle(
//                      fontSize: 13,
//                      fontWeight: FontWeight.w600,
//                      color: Theme.of(context).primaryColor.withOpacity(0.8),
//                      letterSpacing: 1.0,
//                    ),
//                  ),
//                  const SizedBox(height: 16),

//                  // Document Upload Items
//                  DocumentUploadItem(
//                    icon: Icons.assignment_ind,
//                    title: AppLocalizations.of(context)?.govtID ?? 'Government ID',
//                    fileName: _fileNames['govtID'],
//                    onUpload: () => _pickFile('govtID'),
//                    primaryColor: Theme.of(context).primaryColor,
//                  ),

//                  DocumentUploadItem(
//                    icon: Icons.card_membership,
//                    title: AppLocalizations.of(context)?.licence ?? 'Driving License',
//                    fileName: _fileNames['licence'],
//                    onUpload: () => _pickFile('licence'),
//                    primaryColor: Theme.of(context).primaryColor,
//                  ),

//                  DocumentUploadItem(
//                    icon: Icons.security,
//                    title: AppLocalizations.of(context)?.insurance ?? 'Insurance',
//                    fileName: _fileNames['insurance'],
//                    onUpload: () => _pickFile('insurance'),
//                    primaryColor: Theme.of(context).primaryColor,
//                  ),

//                  DocumentUploadItem(
//                    icon: Icons.directions_car,
//                    title: AppLocalizations.of(context)?.carPhotoWithNumberPlate ?? 'Car Photo with Number Plate',
//                    fileName: _fileNames['carPhoto'],
//                    onUpload: () => _pickFile('carPhoto'),
//                    primaryColor: Theme.of(context).primaryColor,
//                  ),

//                  DocumentUploadItem(
//                    icon: Icons.book,
//                    title: AppLocalizations.of(context)?.rc ?? 'RC Book',
//                    fileName: _fileNames['rc'],
//                    onUpload: () => _pickFile('rc'),
//                    primaryColor: Theme.of(context).primaryColor,
//                  ),

//                  // Spacer to ensure button doesn't overlap content
//                  const SizedBox(height: 80),
//                ],
//              ),
//            ),
//          ),

//          // Update Button
//          Positioned(
//            bottom: 0,
//            left: 0,
//            right: 0,
//            child: Container(
//              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//              decoration: BoxDecoration(
//                color: Colors.white,
//                boxShadow: [
//                  BoxShadow(
//                    color: Colors.black.withOpacity(0.1),
//                    blurRadius: 10,
//                    offset: const Offset(0, -5),
//                  ),
//                ],
//              ),
//              child: ElevatedButton(
//                onPressed: _updateProfile,
//                style: ElevatedButton.styleFrom(
//                  backgroundColor: Theme.of(context).primaryColor,
//                  foregroundColor: Colors.white,
//                  elevation: 0,
//                  padding: const EdgeInsets.symmetric(vertical: 16),
//                  shape: RoundedRectangleBorder(
//                    borderRadius: BorderRadius.circular(12),
//                  ),
//                ),
//                child: Text(
//                  AppLocalizations.of(context)?.updateInfo?.toUpperCase() ?? 'UPDATE PROFILE',
//                  style: const TextStyle(
//                    fontSize: 15,
//                    fontWeight: FontWeight.bold,
//                    letterSpacing: 0.5,
//                  ),
//                ),
//              ),
//            ),
//          ),
//        ],
//      ),
//    );
//  }
// }

// class DocumentUploadItem extends StatelessWidget {
//  final IconData icon;
//  final String title;
//  final String? fileName;
//  final VoidCallback onUpload;
//  final Color primaryColor;

//  const DocumentUploadItem({
//    super.key,
//    required this.icon,
//    required this.title,
//    required this.fileName,
//    required this.onUpload,
//    required this.primaryColor,
//  });

//  @override
//  Widget build(BuildContext context) {
//    return Container(
//      margin: const EdgeInsets.only(bottom: 16),
//      decoration: BoxDecoration(
//        color: Colors.white,
//        borderRadius: BorderRadius.circular(14),
//        boxShadow: [
//          BoxShadow(
//            color: Colors.grey.withOpacity(0.1),
//            offset: const Offset(0, 3),
//            blurRadius: 6,
//            spreadRadius: 1,
//          ),
//          const BoxShadow(
//            color: Colors.white,
//            offset: Offset(-3, -3),
//            blurRadius: 6,
//            spreadRadius: 1,
//          ),
//        ],
//      ),
//      child: Padding(
//        padding: const EdgeInsets.all(14.0),
//        child: Row(
//          children: [
//            Container(
//              padding: const EdgeInsets.all(8),
//              decoration: BoxDecoration(
//                color: primaryColor.withOpacity(0.1),
//                shape: BoxShape.circle,
//              ),
//              child: Icon(
//                icon,
//                color: primaryColor,
//                size: 20,
//              ),
//            ),
//            const SizedBox(width: 16),
//            Expanded(
//              child: Column(
//                crossAxisAlignment: CrossAxisAlignment.start,
//                children: [
//                  Text(
//                    title,
//                    style: const TextStyle(
//                      fontWeight: FontWeight.w500,
//                      fontSize: 14,
//                    ),
//                  ),
//                  const SizedBox(height: 4),
//                  Text(
//                    fileName ?? 'Not uploaded yet',
//                    style: TextStyle(
//                      fontSize: 12,
//                      color: Colors.grey[600],
//                    ),
//                    maxLines: 1,
//                    overflow: TextOverflow.ellipsis,
//                  ),
//                ],
//              ),
//            ),
//            IconButton(
//              onPressed: onUpload,
//              icon: Icon(
//                Icons.upload_file,
//                color: primaryColor,
//                size: 22,
//              ),
//              padding: EdgeInsets.zero,
//              constraints: const BoxConstraints(),
//            ),
//          ],
//        ),
//      ),
//    );
//  }
// }
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/utils/local_data.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/helper/updateProfile_model.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class DriverProfilePage extends StatefulWidget {
  final String? phoneNumber;

  const DriverProfilePage({super.key, this.phoneNumber});

  @override
  State<DriverProfilePage> createState() => _DriverProfilePageState();
}

class _DriverProfilePageState extends State<DriverProfilePage> {
  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController =
  TextEditingController(text: '9993647855');

  // Selection values
  String? _selectedCategory;
  String? _selectedGender;

  // Loading state
  bool _isLoading = true;

  // Dropdown open status
  bool _isVehicleDropdownOpen = false;
  bool _isGenderDropdownOpen = false;

  // File tracking - store both file names and File objects
  final Map<String, String?> _fileNames = {
    'photo': null,
    'govtID': null,
    'licence': null,
    'insurance': null,
    'carPhoto': null,
    'rc': null,
  };

  final Map<String, File?> _files = {
    'photo': null,
    'govtID': null,
    'licence': null,
    'insurance': null,
    'carPhoto': null,
    'rc': null,
  };

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  // Load user profile data from SharedPreferences
  Future<void> _loadUserProfile() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Fetch user profile data using SharedPrefHelper
      final userData = await SharedPrefHelper.getUserProfile();

      // Update the controllers with the fetched data
      setState(() {
        _nameController.text = userData[SharedPrefHelper.keyUserName] ?? '';
        _selectedGender = userData[SharedPrefHelper.userGender] ?? '';
        _phoneController.text = userData[SharedPrefHelper.keyUserPhone] ?? '';
        _emailController.text = userData[SharedPrefHelper.keyUserEmail] ?? '';
        _selectedCategory = userData[SharedPrefHelper.keyUserVehicleType];
        _isLoading = false;
      });

      print('User profile loaded successfully');
    } catch (e) {
      print('Error loading user profile: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _selectedGender = null;
    _selectedCategory = null;
    super.dispose();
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
          backgroundColor: Theme
              .of(context)
              .primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  Future<void> _takePhoto() async {
    final XFile? image =
    await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _fileNames['photo'] = image.name;
        _files['photo'] = File(image.path);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Photo captured successfully'),
          backgroundColor: Theme
              .of(context)
              .primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Theme
                .of(context)
                .primaryColor,
            size: 20,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppLocalizations
              .of(context)
              ?.editProfile ?? 'Edit Profile',
          style: Theme
              .of(context)
              .textTheme
              .bodyMedium!
              .copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme
                .of(context)
                .primaryColor,
          ),
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) async {
          if (state is ProfileUpdateSuccess) {
            final existingId = await SharedPrefHelper.getUserProfileID();
            final existingVehicleId = await SharedPrefHelper.getVehicleId();
            // Save to local storage as well
            SharedPrefHelper.saveUserProfile(
              name: _nameController.text.trim(),
              phone: _phoneController.text.trim(),
              email: _emailController.text.trim(),
              vehicleType: _selectedCategory ?? '',
              gender: _selectedGender ?? '',
              dob: '',
              country: '',
              city: '',
              address: '',
              state: '',
              profileId: existingId,
              vehicleId: existingVehicleId,
            );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme
                    .of(context)
                    .primaryColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );

            // Navigate back after a short delay
            Future.delayed(const Duration(seconds: 1), () {
              context.go("/account");
            });
          } else if (state is ProfileUpdateFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red[700],
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (_isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme
                    .of(context)
                    .primaryColor,
              ),
            );
          }

          final isLoading = state is ProfileLoading;
          return FadedSlideAnimation(
            beginOffset: const Offset(0, 0.3),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.easeOutQuad,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isVehicleDropdownOpen = false;
                  _isGenderDropdownOpen = false;
                });
              },
              child: Stack(
                children: [
                  // Main content
                  SingleChildScrollView(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            kMainColor.withOpacity(0.02),
                          ],
                        ),
                      ),
                      child: Padding(
                        padding:
                        const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 80.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Profile Photo Section
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations
                                      .of(context)
                                      ?.featureImage
                                      ?.toUpperCase() ??
                                      'PROFILE PHOTO',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Theme
                                        .of(context)
                                        .primaryColor
                                        .withOpacity(0.8),
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            offset: const Offset(0, 3),
                                            blurRadius: 8,
                                          ),
                                        ],
                                        image: const DecorationImage(
                                          image: AssetImage(AppImages.profile),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _fileNames['photo'] ??
                                                'No photo selected',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey[700],
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            children: [
                                              // Camera button
                                              OutlinedButton.icon(
                                                onPressed: _takePhoto,
                                                icon: Icon(
                                                  Icons.camera_alt,
                                                  size: 16,
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                ),
                                                label: Text(
                                                  'Camera',
                                                  style: TextStyle(
                                                    color: Theme
                                                        .of(context)
                                                        .primaryColor,
                                                  ),
                                                ),
                                                style: OutlinedButton.styleFrom(
                                                  side: BorderSide(
                                                    color: Theme
                                                        .of(context)
                                                        .primaryColor,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        12),
                                                  ),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 10,
                                                    vertical: 6,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              // Gallery button
                                              OutlinedButton.icon(
                                                onPressed: () =>
                                                    _pickFile('photo'),
                                                icon: Icon(
                                                  Icons.photo_library,
                                                  size: 16,
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                ),
                                                label: Text(
                                                  'Gallery',
                                                  style: TextStyle(
                                                    color: Theme
                                                        .of(context)
                                                        .primaryColor,
                                                  ),
                                                ),
                                                style: OutlinedButton.styleFrom(
                                                  side: BorderSide(
                                                    color: Theme
                                                        .of(context)
                                                        .primaryColor,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        12),
                                                  ),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 10,
                                                    vertical: 6,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // Personal Information
                            Text(
                              AppLocalizations
                                  .of(context)
                                  ?.profileInfo
                                  ?.toUpperCase() ??
                                  'PERSONAL INFORMATION',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Theme
                                    .of(context)
                                    .primaryColor
                                    .withOpacity(0.8),
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Name Field
                            _buildNeumorphicField(
                              label: AppLocalizations
                                  .of(context)
                                  ?.fullName ??
                                  'Full Name',
                              icon: Icons.person,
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
                                  contentPadding:
                                  EdgeInsets.symmetric(vertical: 14),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Gender Custom Dropdown
                            _buildCustomGenderDropdown(),
                            const SizedBox(height: 16),

                            // Phone Field (Read-only)
                            _buildNeumorphicField(
                              label:
                              AppLocalizations
                                  .of(context)
                                  ?.mobileNumber ??
                                  'Mobile Number',
                              icon: Icons.phone,
                              child: TextField(
                                controller: _phoneController,
                                style: const TextStyle(fontSize: 15),
                                readOnly: true,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding:
                                  EdgeInsets.symmetric(vertical: 14),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Email Field
                            _buildNeumorphicField(
                              label:
                              AppLocalizations
                                  .of(context)
                                  ?.emailAddress ??
                                  'Email Address',
                              icon: Icons.email,
                              child: TextField(
                                controller: _emailController,
                                style: const TextStyle(fontSize: 15),
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  hintText: 'Enter your email address',
                                  hintStyle: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black38,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding:
                                  EdgeInsets.symmetric(vertical: 14),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Vehicle Category Custom Dropdown
                            _buildCustomVehicleDropdown(),

                            const SizedBox(height: 30),

                            // Documentation Section
                            Text(
                              AppLocalizations
                                  .of(context)
                                  ?.documentation
                                  ?.toUpperCase() ??
                                  'DOCUMENTATION',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Theme
                                    .of(context)
                                    .primaryColor
                                    .withOpacity(0.8),
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Document Upload Items
                            DocumentUploadItem(
                              icon: Icons.assignment_ind,
                              title: AppLocalizations
                                  .of(context)
                                  ?.govtID ??
                                  'Government ID',
                              fileName: _fileNames['govtID'],
                              onUpload: () => _pickFile('govtID'),
                              primaryColor: Theme
                                  .of(context)
                                  .primaryColor,
                            ),

                            DocumentUploadItem(
                              icon: Icons.card_membership,
                              title: AppLocalizations
                                  .of(context)
                                  ?.licence ??
                                  'Driving License',
                              fileName: _fileNames['licence'],
                              onUpload: () => _pickFile('licence'),
                              primaryColor: Theme
                                  .of(context)
                                  .primaryColor,
                            ),

                            DocumentUploadItem(
                              icon: Icons.security,
                              title: AppLocalizations
                                  .of(context)
                                  ?.insurance ??
                                  'Insurance',
                              fileName: _fileNames['insurance'],
                              onUpload: () => _pickFile('insurance'),
                              primaryColor: Theme
                                  .of(context)
                                  .primaryColor,
                            ),

                            DocumentUploadItem(
                              icon: Icons.directions_car,
                              title: AppLocalizations
                                  .of(context)
                                  ?.carPhotoWithNumberPlate ??
                                  'Car Photo with Number Plate',
                              fileName: _fileNames['carPhoto'],
                              onUpload: () => _pickFile('carPhoto'),
                              primaryColor: Theme
                                  .of(context)
                                  .primaryColor,
                            ),

                            DocumentUploadItem(
                              icon: Icons.book,
                              title:
                              AppLocalizations
                                  .of(context)
                                  ?.rc ?? 'RC Book',
                              fileName: _fileNames['rc'],
                              onUpload: () => _pickFile('rc'),
                              primaryColor: Theme
                                  .of(context)
                                  .primaryColor,
                            ),

                            // Spacer to ensure button doesn't overlap content
                            const SizedBox(height: 80),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Update Button
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                          // Validate form fields
                          if (_nameController.text.isEmpty ||
                              _emailController.text.isEmpty ||
                              _phoneController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text(
                                    'Please fill all required fields'),
                                backgroundColor: Colors.red[700],
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            );
                            return;
                          }

                          final request = UpdateUserRequest(
                              name: _nameController.text.trim(),
                              email: _emailController.text.trim(),
                              phone: _phoneController.text.trim(),
                          );
                          // Dispatch update event
                          context.read<ProfileBloc>().add(UpdateProfileEvent(request));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme
                              .of(context)
                              .primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          disabledBackgroundColor: Colors.grey[400],
                        ),
                        child: isLoading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        )
                            : Text(
                          AppLocalizations
                              .of(context)
                              ?.updateInfo
                              ?.toUpperCase() ??
                              'UPDATE PROFILE',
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
          );
        },
      ),
    );
  }

  // Helper method to build neumorphic input fields
  Widget _buildNeumorphicField({
    required String label,
    required Widget child,
    String? imagePath,
    IconData? icon,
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
              color: Theme
                  .of(context)
                  .primaryColor
                  .withOpacity(0.8),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                kMainColor.withOpacity(0.02),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: kMainColor.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 12,
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                offset: const Offset(0, 2),
                blurRadius: 6,
                spreadRadius: 0,
              ),
            ],
            border: Border.all(
              color: kMainColor.withOpacity(0.1),
              width: 1,
            ),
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
                    color: Theme
                        .of(context)
                        .primaryColor
                        .withOpacity(0.7),
                  ),
                  const SizedBox(width: 12),
                ] else
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: 18,
                      color: Theme
                          .of(context)
                          .primaryColor
                          .withOpacity(0.7),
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

  // Custom Vehicle Dropdown
  Widget _buildCustomVehicleDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            AppLocalizations
                .of(context)
                ?.vehicleType ?? 'Vehicle Category',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Theme
                  .of(context)
                  .primaryColor
                  .withOpacity(0.8),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              _isVehicleDropdownOpen = !_isVehicleDropdownOpen;
              // Close gender dropdown if open
              if (_isGenderDropdownOpen) _isGenderDropdownOpen = false;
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
                  borderRadius: _isVehicleDropdownOpen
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
                      // Vehicle icon
                      _selectedCategory == null
                          ? Icon(
                        Icons.directions_car,
                        size: 20,
                        color: Theme
                            .of(context)
                            .primaryColor
                            .withOpacity(0.7),
                      )
                          : _getSelectedVehicleIcon(),
                      const SizedBox(width: 12),

                      // Vehicle text
                      Expanded(
                        child: Text(
                          _selectedCategory ?? 'Select vehicle category',
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedCategory == null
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
                          color: Theme
                              .of(context)
                              .primaryColor,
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
                height: _isVehicleDropdownOpen
                    ? min(vehicleOptions1.length * 55.0, 240)
                    : 0,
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
                  child: _isVehicleDropdownOpen
                      ? ListView.builder(
                    shrinkWrap: true,
                    itemCount: vehicleOptions1.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final vehicle = vehicleOptions1[index];
                      final bool isSelected =
                          _selectedCategory == vehicle['value'];
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _selectedCategory = vehicle['value'];
                            _isVehicleDropdownOpen = false;
                          });
                        },
                        child: Container(
                          height: 55,
                          padding:
                          const EdgeInsets.symmetric(horizontal: 16),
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
                                  color:
                                  vehicle['color'].withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Icon(
                                      vehicle['icon'],
                                      color: vehicle['color'],
                                      size: 18,
                                    ),
                                    if (vehicle['hasAC'] == true)
                                      Positioned(
                                        right: 0,
                                        top: 0,
                                        child: Container(
                                          width: 10,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: Colors.lightBlue,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 1,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.ac_unit,
                                            size: 6,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                  ],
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
                    },
                  )
                      : null,
                ),
              ),
            ],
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
              color: Theme
                  .of(context)
                  .primaryColor
                  .withOpacity(0.8),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            setState(() {
              _isGenderDropdownOpen = !_isGenderDropdownOpen;
              // Close vehicle dropdown if open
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
                        color: Theme
                            .of(context)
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
                          color: Theme
                              .of(context)
                              .primaryColor,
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
                height: _isGenderDropdownOpen ? genderOptions.length * 55.0 : 0,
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
                      children: genderOptions.map((gender) {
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
      ],
    );
  }

  // Get icon for selected vehicle
  Widget _getSelectedVehicleIcon() {
    final selectedVehicle = vehicleOptions1.firstWhere(
          (vehicle) => vehicle['value'] == _selectedCategory,
      orElse: () =>
      {
        'value': '',
        'icon': Icons.directions_car,
        'color': Theme
            .of(context)
            .primaryColor,
      },
    );

    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: selectedVehicle['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            selectedVehicle['icon'],
            color: selectedVehicle['color'],
            size: 16,
          ),
          if (selectedVehicle['hasAC'] == true)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.ac_unit,
                  size: 4,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Get icon for selected gender
  Widget _getSelectedGenderIcon() {
    final selectedGender = genderOptions.firstWhere(
          (gender) => gender['value'] == _selectedGender,
      orElse: () =>
      {
        'value': '',
        'icon': Icons.people,
        'color': Theme
            .of(context)
            .primaryColor,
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
}

class DocumentUploadItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? fileName;
  final VoidCallback onUpload;
  final Color primaryColor;

  const DocumentUploadItem({
    super.key,
    required this.icon,
    required this.title,
    required this.fileName,
    required this.onUpload,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
    );
  }
}
