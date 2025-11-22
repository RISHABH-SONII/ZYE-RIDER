import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/helpers/app_localization/locales.dart';
import 'package:zye_rides/core/themes/colors.dart';
import 'package:zye_rides/features/auth/presentation/service/login_navigator.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/features/auth/presentation/screens/contact_number_screen.dart';

class ContactNumberScreen extends StatefulWidget {
  const ContactNumberScreen({super.key});

  @override
  State<ContactNumberScreen> createState() => _ContactNumberScreenState();
}

class _ContactNumberScreenState extends State<ContactNumberScreen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String isoCode = '+91'; // Fixed to India
  bool _isSubmitting = false;
  String? _errorText;
  bool _con = false; // Keeping your original variable

  @override
  void initState() {
    super.initState();
    // Add listener to track input changes for button enabling/disabling
    _controller.addListener(_updateButtonState);
  }

  @override
  void dispose() {
    _controller.removeListener(_updateButtonState);
    _controller.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    // Force rebuild to update button state
    setState(() {});
  }

  String? _getValidationError(String value) {
    if (value.isEmpty) {
      return 'Please enter your mobile number';
    }

    // Indian numbers validation: 10 digits starting with 6, 7, 8, or 9
    RegExp regExp = RegExp(r'^[6-9]\d{9}$');
    if (!regExp.hasMatch(value)) {
      return 'Please enter a valid Indian mobile number';
    }

    return null;
  }

  void _handleSubmit() {
    if (_controller.text.isEmpty) {
      setState(() {
        _errorText = 'Please enter your mobile number';
      });
      return;
    }

    // Validate the number
    _errorText = _getValidationError(_controller.text);
    if (_errorText != null) {
      setState(() {}); // Refresh to show error
      return;
    }

    setState(() {
      _isSubmitting = true;
    });
    String mobileNumber = _controller.text;
    // Simulate processing time
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        _isSubmitting = false;
      });

      // Navigate based on the existing condition
      if (_con == false) {
        Navigator.pushNamed(
          context,
          LoginRoutes.registration,
          arguments: mobileNumber,
        );
      } else {
        Navigator.pushNamed(
          context,
          LoginRoutes.acc,
          arguments: mobileNumber,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isButtonEnabled = _controller.text.isNotEmpty;
    return Scaffold(
      body: SafeArea(
        child: FadedSlideAnimation(
          beginOffset: const Offset(0, 0.3),
          endOffset: const Offset(0, 0),
          slideCurve: Curves.linearToEaseOut,
          child: Column(
            children: <Widget>[
              const SizedBox(
                height: 48,
              ),
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  alignment: Alignment.topCenter,
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        AppImages.delivery,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    Positioned(
                      top: 200,
                      child: Column(
                        children: [
                          Text(
                            AppLocalizations.of(context)?.bodyText1 ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(fontSize: 20),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(context)?.bodyText2 ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      child: FadedScaleAnimation(
                        fadeDuration: const Duration(milliseconds: 400),
                        scaleDuration: const Duration(milliseconds: 400),
                        child: Image.asset(
                          AppImages.logoDelivery,
                          height: 150,
                          width: 150,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Country code picker - using the widget but disabled
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.15),
                              spreadRadius: 1,
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: <Widget>[
                            // Using CountryCodePicker but disabling selection capability
                            AbsorbPointer(
                              absorbing: true, // This disables any interaction
                              child: CountryCodePicker(
                                onChanged: (_) {
                                  // No-op since it's disabled
                                },
                                builder: (value) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16.0),
                                  child: Row(
                                    children: <Widget>[
                                      if (value?.flagUri != null)
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8.0),
                                          child: Image.asset(
                                            value!.flagUri!,
                                            package: 'country_code_picker',
                                            width: 24,
                                          ),
                                        ),
                                      Text(
                                        value?.dialCode ?? '+91',
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: kMainColor,
                                        ),
                                      ),
                                      // Removed dropdown arrow since selection is disabled
                                    ],
                                  ),
                                ),
                                initialSelection: '+91',
                                favorite: const ['+91'],
                                showCountryOnly: false,
                                showFlag: true,
                                showFlagDialog: false,
                                // No flag dialog
                                showDropDownButton: false,
                                // No dropdown button
                                padding: EdgeInsets.zero,
                                showOnlyCountryWhenClosed: false,
                                enabled: false, // Disable the picker
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: _controller,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(
                                      10), // Fixed to 10 digits for India
                                ],
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Enter mobile number',
                                  hintStyle: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 16,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                onChanged: (value) {
                                  // Update error text on change, but don't block the button
                                  setState(() {
                                    _errorText = value.isEmpty
                                        ? null
                                        : _getValidationError(value);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Error message display
                      if (_errorText != null && _controller.text.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, top: 8.0),
                          child: Text(
                            _errorText!,
                            style: TextStyle(
                              color: Colors.red[700],
                              fontSize: 12,
                            ),
                          ),
                        ),

                      // Continue button - disabled when no input
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kMainColor,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: Colors.grey[300],
                            disabledForegroundColor: Colors.grey[500],
                            elevation: isButtonEnabled ? 2 : 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 14.0,
                            ),
                          ),
                          onPressed: (_isSubmitting || !isButtonEnabled)
                              ? null
                              : _handleSubmit,
                          child: _isSubmitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2.0),
                                  child: Text(
                                    AppLocalizations.of(context)
                                            ?.continueText ??
                                        'Continue',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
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
          ),
        ),
      ),
    );
  }
}
