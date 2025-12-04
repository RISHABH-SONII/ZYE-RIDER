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
import 'package:zye_rides/core/helpers/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/utils/local_data.dart';
import 'package:zye_rides/core/widgets/app_toast.dart';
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
  bool _isDocumentUploaded = false;

  String? _nameError;
  String? _genderError;
  String? _phoneError;
  String? _emailError;
  String? _vehicleError;

  String? _govtIdError;
  String? _licenceError;
  String? _insuranceError;
  String? _carPhotoError;
  String? _rcError;
  String? _businessLicenseError;
  String? _tradeLicenseError;
  String? _uploadPhotoError;

  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController =
      TextEditingController(text: '9993647855');
  final TextEditingController _vehicleTypeController = TextEditingController();

  String? _selectedGender ;

  // Loading state
  bool _isLoading = true;

  bool _isGenderDropdownOpen = false;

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

  void _validateFields() {
    setState(() {
      _nameError =
          _nameController.text.trim().isEmpty ? "Please enter your name" : null;

      _genderError = (_selectedGender == null || _selectedGender!.isEmpty)
          ? "Please select a gender"
          : null;

      _emailError = _emailController.text.trim().isEmpty
          ? "Please enter your email"
          : null;

      _vehicleError = _vehicleTypeController.text.trim().isEmpty
          ? "Please enter your vehicle type"
          : null;

      // Detect if user uploaded any new document
      bool userUploadedNewDoc = _files.values.any((file) => file != null);

      if(_isDocumentUploaded && !userUploadedNewDoc) {
        _govtIdError = null;
        _licenceError = null;
        _insuranceError = null;
        _carPhotoError = null;
        _rcError = null;
        _businessLicenseError = null;
        _tradeLicenseError = null;
        _uploadPhotoError = null;

        // But if user chooses a new file, it must be valid
        if (_files["govtID"] != null) _govtIdError = null;
        if (_files["licence"] != null) _licenceError = null;
        if (_files["insurance"] != null) _insuranceError = null;
        if (_files["carPhoto"] != null) _carPhotoError = null;
        if (_files["rc"] != null) _rcError = null;
        if (_files["businessLicense"] != null) _businessLicenseError = null;
        if (_files["tradeLicense"] != null) _tradeLicenseError = null;
        if (_files["photo"] != null) _uploadPhotoError = null;

        return; // stop here
      }
      _govtIdError = _files["govtID"] == null ? "Please upload Government ID" : null;
      _licenceError = _files["licence"] == null ? "Please upload Driving License" : null;
      _insuranceError = _files["insurance"] == null ? "Please upload Insurance document" : null;
      _carPhotoError = _files["carPhoto"] == null ? "Please upload Car Photo with Number Plate" : null;
      _rcError = _files["rc"] == null ? "Please upload RC document" : null;
      _businessLicenseError = _files["businessLicense"] == null ? "Please upload Bussiness License document" : null;
      _tradeLicenseError = _files["tradeLicense"] == null ? "Please upload Trade License document" : null;
      _uploadPhotoError = _files["photo"] == null ? "Please upload your photo" : null;
    });
  }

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
      _isDocumentUploaded = userData[SharedPrefHelper.keyDocumentUploaded] ?? false;

      // Update the controllers with the fetched data
      setState(() {
        _nameController.text = userData[SharedPrefHelper.keyUserName] ?? '';
        _selectedGender = userData[SharedPrefHelper.userGender] ?? '';
        _phoneController.text = userData[SharedPrefHelper.keyUserPhone] ?? '';
        _emailController.text = userData[SharedPrefHelper.keyUserEmail] ?? '';
        _vehicleTypeController.text = userData[SharedPrefHelper.keyUserVehicleType] ?? '';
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
    _vehicleTypeController.dispose();
    _selectedGender = null;

    _nameError = null;
    _genderError = null;
    _phoneError = null;
    _emailError = null;
    _vehicleError = null;
    _govtIdError = null;
    _licenceError = null;
    _insuranceError = null;
    _carPhotoError = null;
    _rcError = null;
    _businessLicenseError = null;
    _tradeLicenseError = null;
    _uploadPhotoError = null;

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
          backgroundColor: Theme.of(context).primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  Future<void> _pickPhotoFromGallery() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _fileNames['photo'] = image.name;
        _files['photo'] = File(image.path);
      });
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
          backgroundColor: Theme.of(context).primaryColor,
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
            color: Theme.of(context).primaryColor,
            size: 20,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppLocalizations.of(context)?.editProfile ?? 'Edit Profile',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).primaryColor,
              ),
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) async {
          if (state is ProfileUpdateSuccess) {
            AppToast.success(context, state.message);
            context.read<ProfileBloc>().add(
                  FetchUserProfile(
                    _phoneController.text.trim(),
                    context,
                  ),
                );
            context.go("/account");
          } else if (state is ProfileUpdateFailure) {
            AppToast.error(context, state.message);
          }
        },
        builder: (context, state) {
          if (_isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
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
                            // Column(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Text(
                            //       AppLocalizations.of(context)
                            //               ?.featureImage
                            //               ?.toUpperCase() ??
                            //           'PROFILE PHOTO',
                            //       style: TextStyle(
                            //         fontSize: 13,
                            //         fontWeight: FontWeight.w600,
                            //         color: Theme.of(context)
                            //             .primaryColor
                            //             .withOpacity(0.8),
                            //         letterSpacing: 1.0,
                            //       ),
                            //     ),
                            //     const SizedBox(height: 16),
                            //     Row(
                            //       children: [
                            //         Container(
                            //           width: 80,
                            //           height: 80,
                            //           decoration: BoxDecoration(
                            //             color: Colors.white,
                            //             shape: BoxShape.circle,
                            //             boxShadow: [
                            //               BoxShadow(
                            //                 color: Colors.grey.withOpacity(0.2),
                            //                 offset: const Offset(0, 3),
                            //                 blurRadius: 8,
                            //               ),
                            //             ],
                            //             image: const DecorationImage(
                            //               image: AssetImage(AppImages.profile),
                            //               fit: BoxFit.cover,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 20),
                            //         Expanded(
                            //           child: Column(
                            //             crossAxisAlignment:
                            //                 CrossAxisAlignment.start,
                            //             children: [
                            //               Text(
                            //                 _fileNames['photo'] ??
                            //                     'No photo selected',
                            //                 style: TextStyle(
                            //                   fontSize: 14,
                            //                   color: Colors.grey[700],
                            //                 ),
                            //                 maxLines: 1,
                            //                 overflow: TextOverflow.ellipsis,
                            //               ),
                            //               const SizedBox(height: 10),
                            //               Row(
                            //                 children: [
                            //                   // Camera button
                            //                   OutlinedButton.icon(
                            //                     onPressed: _takePhoto,
                            //                     icon: Icon(
                            //                       Icons.camera_alt,
                            //                       size: 16,
                            //                       color: Theme.of(context)
                            //                           .primaryColor,
                            //                     ),
                            //                     label: Text(
                            //                       'Camera',
                            //                       style: TextStyle(
                            //                         color: Theme.of(context)
                            //                             .primaryColor,
                            //                       ),
                            //                     ),
                            //                     style: OutlinedButton.styleFrom(
                            //                       side: BorderSide(
                            //                         color: Theme.of(context)
                            //                             .primaryColor,
                            //                       ),
                            //                       shape: RoundedRectangleBorder(
                            //                         borderRadius:
                            //                             BorderRadius.circular(
                            //                                 12),
                            //                       ),
                            //                       padding: const EdgeInsets
                            //                           .symmetric(
                            //                         horizontal: 10,
                            //                         vertical: 6,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                   const SizedBox(width: 8),
                            //                   // Gallery button
                            //                   OutlinedButton.icon(
                            //                     onPressed: () => _pickFile('photo'),
                            //                     icon: Icon(Icons.photo_library, size: 16, color: Theme.of(context).primaryColor,
                            //                     ),
                            //                     label: Text(
                            //                       'Gallery', style: TextStyle(color: Theme.of(context).primaryColor,),
                            //                     ),
                            //                     style: OutlinedButton.styleFrom(
                            //                       side: BorderSide(
                            //                         color: Theme.of(context)
                            //                             .primaryColor,
                            //                       ),
                            //                       shape: RoundedRectangleBorder(
                            //                         borderRadius:
                            //                             BorderRadius.circular(
                            //                                 12),
                            //                       ),
                            //                       padding: const EdgeInsets
                            //                           .symmetric(
                            //                         horizontal: 10,
                            //                         vertical: 6,
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 ],
                            //               ),
                            //               if (_uploadPhotoError != null)
                            //                 Padding(
                            //                   padding: const EdgeInsets.only(top: 6.0, left: 2),
                            //                   child: Text(
                            //                     _uploadPhotoError!,
                            //                     style: TextStyle(color: Colors.red[700], fontSize: 12),
                            //                   ),
                            //                 ),
                            //             ],
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ],
                            // ),

                            // Replace your current Profile Photo Section with this:

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Text(
                                //   AppLocalizations.of(context)?.featureImage?.toUpperCase() ?? 'FEATURE IMAGE',
                                //   style: TextStyle(
                                //     fontSize: 13,
                                //     fontWeight: FontWeight.w600,
                                //     color: Theme.of(context).primaryColor.withOpacity(0.8),
                                //     letterSpacing: 1.0,
                                //   ),
                                // ),
                                // const SizedBox(height: 16),

                                // Centered profile image with buttons below
                                Column(
                                  children: [
                                    // Profile Image
                                    Center(
                                      child: Container(
                                        width: 120,
                                        height: 120,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: kMainColor.withOpacity(0.15),
                                              offset: const Offset(0, 4),
                                              blurRadius: 12,
                                              spreadRadius: 2,
                                            ),
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.1),
                                              offset: const Offset(0, 2),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: ClipOval(
                                          child: _files['photo'] != null
                                              ? Image.file(
                                            _files['photo']!,
                                            fit: BoxFit.cover,
                                          )
                                              : Image.asset(
                                            AppImages.profile,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 16),

                                    // File name display
                                    if (_fileNames['photo'] != null)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 20),
                                        child: Text(
                                          _fileNames['photo']!,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey[700],
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),

                                    const SizedBox(height: 12),

                                    // Camera and Gallery Buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // Camera button
                                        _buildImagePickerButton(
                                          context: context,
                                          icon: Icons.camera_alt,
                                          label: 'Camera',
                                          onPressed: _takePhoto,
                                        ),

                                        const SizedBox(width: 12),

                                        // Gallery button
                                        _buildImagePickerButton(
                                          context: context,
                                          icon: Icons.photo_library,
                                          label: 'Gallery',
                                          onPressed: _pickPhotoFromGallery,
                                        ),
                                      ],
                                    ),

                                    // Error message
                                    if (_uploadPhotoError != null)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 12.0),
                                        child: Text(
                                          _uploadPhotoError!,
                                          style: TextStyle(
                                            color: Colors.red[700],
                                            fontSize: 12,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // // Personal Information
                            // Text(
                            //   AppLocalizations.of(context)
                            //           ?.profileInfo
                            //           ?.toUpperCase() ??
                            //       'PERSONAL INFORMATION',
                            //   style: TextStyle(
                            //     fontSize: 13,
                            //     fontWeight: FontWeight.w600,
                            //     color: Theme.of(context)
                            //         .primaryColor
                            //         .withOpacity(0.8),
                            //     letterSpacing: 1.0,
                            //   ),
                            // ),
                            // const SizedBox(height: 16),

                            // Name Field
                            _buildNeumorphicField(
                              label: AppLocalizations.of(context)?.fullName ??
                                  'Full Name',
                              icon: Icons.person,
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
                                  AppLocalizations.of(context)?.mobileNumber ??
                                      'Mobile Number',
                              icon: Icons.phone,
                              errorText: _phoneError,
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
                                  AppLocalizations.of(context)?.emailAddress ??
                                      'Email Address',
                              icon: Icons.email,
                              errorText: _emailError,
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

                            _buildNeumorphicField(
                              label:
                                  AppLocalizations.of(context)?.vehicleType ??
                                      'Vehicle Type',
                              icon: Icons.directions_car,
                              errorText: _vehicleError,
                              child: TextField(
                                controller: _vehicleTypeController,
                                style: const TextStyle(fontSize: 15),
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  hintText: 'Enter Vehicle Model',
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
                                color: Theme.of(context)
                                    .primaryColor
                                    .withOpacity(0.8),
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Document Upload Items
                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.assignment_ind,
                              errorText: _govtIdError,
                              title: AppLocalizations.of(context)?.govtID ??
                                  'Government ID',
                              fileName: _fileNames['govtID'],
                              onUpload: () => _pickFile('govtID'),
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.card_membership,
                              errorText: _licenceError,
                              title: AppLocalizations.of(context)?.licence ??
                                  'Driving License',
                              fileName: _fileNames['licence'],
                              onUpload: () => _pickFile('licence'),
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.security,
                              errorText: _insuranceError,
                              title: AppLocalizations.of(context)?.insurance ??
                                  'Insurance',
                              fileName: _fileNames['insurance'],
                              onUpload: () => _pickFile('insurance'),
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.directions_car,
                              errorText: _carPhotoError,
                              title: AppLocalizations.of(context)
                                      ?.carPhotoWithNumberPlate ??
                                  'Car Photo with Number Plate',
                              fileName: _fileNames['carPhoto'],
                              onUpload: () => _pickFile('carPhoto'),
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.book,
                              errorText: _rcError,
                              title:
                                  AppLocalizations.of(context)?.rc ?? 'RC Book',
                              fileName: _fileNames['rc'],
                              onUpload: () => _pickFile('rc'),
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.book,
                              title: AppLocalizations.of(context)
                                      ?.businessLicense ??
                                  'Business License',
                              fileName: _fileNames['businessLicense'],
                              onUpload: () => _pickFile('businessLicense'),
                              errorText: _businessLicenseError,
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            DocumentUploadItem(
                              isDocUploaded: _isDocumentUploaded,
                              icon: Icons.book,
                              title:
                                  AppLocalizations.of(context)?.tradeLicense ??
                                      'Trade License',
                              fileName: _fileNames['tradeLicense'],
                              onUpload: () => _pickFile('tradeLicense'),
                              errorText: _tradeLicenseError,
                              primaryColor: Theme.of(context).primaryColor,
                            ),

                            // DocumentUploadItem(
                            //   isDocUploaded: _isDocumentUploaded,
                            //   icon: Icons.book,
                            //   title:
                            //       AppLocalizations.of(context)?.uploadPhoto ??
                            //           'Upload Photo',
                            //   fileName: _fileNames['photo'],
                            //   onUpload: () => _pickFile('photo'),
                            //   errorText: _uploadPhotoError,
                            //   primaryColor: Theme.of(context).primaryColor,
                            // ),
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
                                _validateFields();

                                // If any error exists → stop submission
                                if (_nameError != null ||
                                    _genderError != null ||
                                    _emailError != null ||
                                    _vehicleError != null ||
                                    _uploadPhotoError != null ||
                                    _govtIdError != null ||
                                    _licenceError != null ||
                                    _insuranceError != null ||
                                    _carPhotoError != null ||
                                    _rcError != null ||
                                    _businessLicenseError != null ||
                                    _tradeLicenseError != null
                                ) {
                                  AppToast.error(context, "Please fill all required fields");
                                  return;
                                }

                                // Else proceed with update
                                final request = UpdateUserRequest(
                                  name: _nameController.text.trim(),
                                  email: _emailController.text.trim(),
                                  phone: _phoneController.text.trim(),
                                  photo: _files["photo"],
                                  govtId: _files["govtID"],
                                  drivingLicense: _files["licence"],
                                  insurance: _files["insurance"],
                                  carPhoto: _files["carPhoto"],
                                  rcBook: _files["rc"],
                                  businessLicense: _files["businessLicense"],
                                  tradeLicense: _files["tradeLicense"],
                                );

                                context
                                    .read<ProfileBloc>()
                                    .add(UpdateProfileEvent(request));
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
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
                                AppLocalizations.of(context)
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

  Widget _buildImagePickerButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            offset: const Offset(0, 2),
            blurRadius: 6,
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Theme.of(context).primaryColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Theme.of(context).primaryColor.withOpacity(0.3),
              width: 1.5,
            ),
          ),
        ),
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
              color: Theme.of(context).primaryColor.withOpacity(0.8),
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
                    color: Theme.of(context).primaryColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: 12),
                ] else if (icon != null) ...[
                  Icon(
                    icon,
                    size: 18,
                    color: Theme.of(context).primaryColor.withOpacity(0.7),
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
                          _selectedGender == '' ? 'Select gender' : _selectedGender ?? 'Select gender',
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
        if (_genderError != null)
          Padding(
            padding: const EdgeInsets.only(left: 4.0, top: 6.0),
            child: Text(
              _genderError!,
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  // Get icon for selected gender
  Widget _getSelectedGenderIcon() {
    final selectedGender = genderOptions.firstWhere(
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
}

class DocumentUploadItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? fileName;
  final VoidCallback onUpload;
  final Color primaryColor;
  final String? errorText;
  final bool isDocUploaded;

  const DocumentUploadItem(
      {super.key,
      required this.icon,
      required this.title,
      required this.fileName,
      required this.onUpload,
      required this.primaryColor,
      this.errorText,
      required this.isDocUploaded,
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
                        fileName ?? (isDocUploaded ? 'Uploaded' : 'Not uploaded yet'),
                        // fileName ?? 'Not uploaded yet',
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
              style: TextStyle(color: Colors.red[700], fontSize: 12),
            ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}
