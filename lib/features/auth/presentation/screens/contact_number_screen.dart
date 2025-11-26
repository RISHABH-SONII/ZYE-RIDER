import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_event.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';

class ContactNumberScreen extends StatefulWidget {
  const ContactNumberScreen({super.key});

  @override
  State<ContactNumberScreen> createState() => _ContactNumberScreenState();
}

class _ContactNumberScreenState extends State<ContactNumberScreen> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String isoCode = '+91'; // Fixed to India


  // String? _getValidationError(String value) {
  //   if (value.isEmpty) {
  //     return 'Please enter your mobile number';
  //   }
  //   RegExp regExp = RegExp(r'^[6-9]\d{9}$');
  //   if (!regExp.hasMatch(value)) {
  //     return 'Please enter a valid Indian mobile number';
  //   }
  //
  //   return null;
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // bool isButtonEnabled = _controller.text.isNotEmpty;
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            // show loader dialog if needed
          }

          if (state is AuthFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }

          if (state is AuthSuccess) {
            if (state.isNewUser) {
              context.push("/login/registration");
            } else {
              context.push("/login/otp", extra: state.phone);
            }
          }
        },
        builder: (context, state) {
          return SafeArea(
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
                          top: 160,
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
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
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
                                AbsorbPointer(
                                  absorbing: true,
                                  // This disables any interaction
                                  child: CountryCodePicker(
                                    onChanged: (_) {},
                                    builder: (value) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16.0),
                                      child: Row(
                                        children: <Widget>[
                                          if (value?.flagUri != null)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8.0),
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
                                        ],
                                      ),
                                    ),
                                    initialSelection: '+91',
                                    favorite: const ['+91'],
                                    showCountryOnly: false,
                                    showFlag: true,
                                    showFlagDialog: false,
                                    showDropDownButton: false,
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
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.normal,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: 'Enter mobile number',
                                      hintStyle: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 16,
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        vertical: 16.0,
                                      ),
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                    ),
                                    onChanged: (value) {},
                                    validator: (value) {
                                      if (value == null || value.isEmpty)
                                        return "Required mobile number";
                                      if (!RegExp(r'^[6-9]\d{9}$')
                                          .hasMatch(value))
                                        return "Enter valid mobile";
                                      return null;
                                    },
                                  ),
                                ),
                              ],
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
                                elevation: 2,
                                // elevation: isButtonEnabled ? 2 : 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14.0,
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(
                                        SendLoginOtp(
                                          phone: _controller.text.trim(),
                                          countryCode: isoCode,
                                        ),
                                      );
                                }
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 2.0),
                                child: Text(
                                  AppLocalizations.of(context)?.continueText ??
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
          );
        },
      ),
    );
  }
}
