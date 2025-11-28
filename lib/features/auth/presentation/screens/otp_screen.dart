import 'dart:async';
import 'dart:convert';
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_autofill/otp_autofill.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_state.dart';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';

import '../bloc/auth_event.dart';

class OtpScreen extends StatefulWidget {
  final String? phone;

  const OtpScreen({super.key, this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late AuthBloc authBloc;
  final List<TextEditingController> _controllers =
      List.generate(6, (index) => TextEditingController());

  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  String? _errorText;

  late OTPTextEditController _otpAutoFillController;
  final int _otpLength = 6;
  final RegExp _otpRegex = RegExp(r'\d{6}');

  int _secondsLeft = 0;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _startResendCooldown();
    _startListeningForOtp();
    authBloc = context.read<AuthBloc>();
  }

  void _startResendCooldown([int seconds = 30]) {
    _resendTimer?.cancel();
    setState(() => _secondsLeft = seconds);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  Future<void> _startListeningForOtp() async {
    _otpAutoFillController = OTPTextEditController(
      codeLength: _otpLength,
      otpInteractor: OTPInteractor(), // uses User Consent API
      onCodeReceive: (String code) {
        print('📩 Received OTP: $code');
        _autoFillOtp(code);
      },
    )..startListenUserConsent((code) {
        print('📲 Full message: $code');
        return _otpRegex.stringMatch(code ?? '') ?? '';
      });
  }

  void _autoFillOtp(String code) {
    for (int i = 0; i < code.length && i < _controllers.length; i++) {
      _controllers[i].text = code[i];
    }
    if (code.length == _controllers.length) {
      _focusNodes.last.requestFocus();
    } else if (code.isNotEmpty) {
      // Otherwise move focus to next empty field
      final nextIndex = code.length < _focusNodes.length
          ? code.length
          : _focusNodes.length - 1;
      _focusNodes[nextIndex].requestFocus();
    }
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _otpAutoFillController.stopListen();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(int index, String value) {
    setState(() {
      _errorText = null;
    });
    if (value.length == 1 && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  String get _otp => _controllers.map((c) => c.text).join();

  Future<void> _prefetchDriverProfile() async {
    try {
      final cachedId = await SharedPrefHelper.getUserProfileID();
      if (cachedId.isNotEmpty) {
        print('🔁 Driver ID already cached: $cachedId');
        return;
      }

      final token = await SharedPrefHelper.getAuthToken();
      if (token == null || token.isEmpty) {
        print('⚠️ No auth token available, cannot prefetch profile.');
        return;
      }

      final mobile = widget.phone?.isNotEmpty == true
          ? widget.phone!
          : await SharedPrefHelper.getUserMobile();
      if (mobile.isEmpty) {
        print('⚠️ No phone number available to fetch profile.');
        return;
      }

      final response = await http.get(
        Uri.parse(ApiEndpoints.fetchProfile(mobile)),
        headers: {
          "Authorization": "Bearer $token",
          "accept": "application/json",
        },
      );

      print('👤 Prefetch profile status: ${response.statusCode}');
      print('👤 Prefetch profile body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = data;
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
        final savedId = await SharedPrefHelper.getUserProfileID();
        final fcmToken = await SharedPrefHelper.getFcmToken();
        print('✅ Prefetched driver ID: $savedId');
        authBloc.add(UpdateFcmToken(user['id'],fcmToken!));
      } else {
        print('⚠️ Prefetch profile failed: ${response.body}');
      }
    } catch (e) {
      print('❌ Prefetch profile error: $e');
    }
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
      print('⚠️ Unable to parse vehicleId: $e');
    }
    return '';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppLocalizations.of(context)?.verification ?? 'Verification',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state is AuthLoading) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Verifying OTP...")));
          }
          if (state is AuthFailure) {
            setState(() {
              _errorText = state.message;
            });
          }
          if (state is OtpVerifiedSuccess) {
            await _prefetchDriverProfile();
            if (state.isNewUser) {
              context.push("/login/registration",
                  extra: {"mobile": widget.phone ?? ""});
            } else {
              context.go("/account",extra: {
                "mobile": widget.phone ?? ""
              });
            }
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              FadedSlideAnimation(
                beginOffset: const Offset(0, 0.3),
                endOffset: const Offset(0, 0),
                slideCurve: Curves.easeOutQuint,
                child: GestureDetector(
                  // Tapping outside input fields hides keyboard
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: CustomScrollView(
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),

                              // Verification Icon
                              Center(
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: kMainColor.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.verified_user_rounded,
                                    size: 50,
                                    color: kMainColor,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 32),

                              // Headings
                              Text(
                                AppLocalizations.of(context)
                                        ?.enterVerification ??
                                    'Verification Code',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                "We've sent a verification code to your phone number",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),

                              const SizedBox(height: 40),

                              // OTP Input Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  6,
                                  (index) => _buildOtpField(index),
                                ),
                              ),

                              const SizedBox(height: 32),

                              // Resend code row
                              Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _secondsLeft > 0
                                          ? "$_secondsLeft seconds"
                                          : "Didn't receive the code?",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    if (_secondsLeft <= 0) ...[
                                      const SizedBox(width: 4),
                                      TextButton(
                                        onPressed: (_secondsLeft > 0)
                                            ? null
                                            : () async {
                                                for (final c in _controllers) {
                                                  c.clear();
                                                }
                                                for (final f in _focusNodes) {
                                                  f.unfocus();
                                                }
                                                _focusNodes.first
                                                    .requestFocus();

                                                setState(() {
                                                  // Move cursor back to first box
                                                  _errorText = null;
                                                });

                                                try {
                                                  await _otpAutoFillController
                                                      .stopListen();
                                                  await _startListeningForOtp();
                                                } catch (e) {
                                                  print(
                                                      "⚠️ Error restarting OTP listener: $e");
                                                }
                                                // TODO handle resend logic
                                              },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: Text(
                                          'Resend',
                                          style: TextStyle(
                                            color: kMainColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),

                              const Spacer(),

                              // Verify button
                              Container(
                                margin: const EdgeInsets.only(bottom: 24),
                                child: ElevatedButton(
                                  onPressed: () {
                                    final otp = _otp;

                                    if (otp.length < 6) {
                                      setState(() {
                                        _errorText =
                                            "Please enter a valid 6-digit code.";
                                      });
                                      return;
                                    }
                                    authBloc.add(VerifyOtp(
                                          phone: widget.phone ?? "",
                                          otp: otp,
                                          role: 'DRIVER',
                                        ));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: kMainColor,
                                    foregroundColor: Colors.white,
                                    minimumSize: const Size.fromHeight(56),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                    disabledBackgroundColor:
                                        kMainColor.withOpacity(0.6),
                                    disabledForegroundColor: Colors.white,
                                  ),
                                  child: Text(
                                    AppLocalizations.of(context)
                                            ?.continueText ??
                                        'Verify',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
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
            ],
          );
        },
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return Container(
      width: 46,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
        border: Border.all(
          color: _focusNodes[index].hasFocus ? kMainColor : Colors.grey[300]!,
          width: 1.5,
        ),
      ),
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: (RawKeyEvent event) {
          if (event is RawKeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.backspace) {
              if (_controllers[index].text.isEmpty && index > 0) {
                // If current field is empty and backspace is pressed,
                // move to previous field and clear it
                _focusNodes[index - 1].requestFocus();
                _controllers[index - 1].clear();
              }
            }
          }
        },
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          maxLength: 1,
          showCursor: false,
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 16),
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(1),
          ],
          onChanged: (value) => _onOtpChanged(index, value),
          onTap: () {
            _controllers[index].selection = TextSelection.fromPosition(
              TextPosition(offset: _controllers[index].text.length),
            );
          },
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    if (_errorText == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE57373),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline,
            color: Color(0xFFD32F2F),
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(_errorText!,
                style: const TextStyle(
                  color: Color(0xFFD32F2F),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                )),
          ),
        ],
      ),
    );
  }
}

// import 'dart:async';

// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Components/bottom_bar.dart';
// import 'package:zye_rides/Components/entry_field.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:flutter/material.dart';

// //Verification page that sends otp to the phone number entered on phone number page
// class VerificationPage extends StatelessWidget {
//   final VoidCallback onVerificationDone;

//   const VerificationPage(this.onVerificationDone, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0.0,
//         title: Text(
//           AppLocalizations.of(context)!.verification!,
//           style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                 fontSize: 16.7,
//                 fontWeight: FontWeight.w500,
//               ),
//         ),
//       ),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: OtpVerify(onVerificationDone),
//       ),
//     );
//   }
// }

// //otp verification class
// class OtpVerify extends StatefulWidget {
//   final VoidCallback onVerificationDone;

//   const OtpVerify(this.onVerificationDone, {super.key});

//   @override
//   OtpVerifyState createState() => OtpVerifyState();
// }

// class OtpVerifyState extends State<OtpVerify> {
//   final TextEditingController _controller = TextEditingController();

//   // VerificationBloc _verificationBloc;
//   bool isDialogShowing = false;
//   int _counter = 20;
//   late Timer _timer;

//   _startTimer() {
//     //shows timer
//     _counter = 20; //time counter

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       setState(() {
//         _counter > 0 ? _counter-- : _timer.cancel();
//       });
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     verifyPhoneNumber();
//   }

//   void verifyPhoneNumber() {
//     //verify phone number method using otp
//     _startTimer();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _timer.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         SingleChildScrollView(
//           child: SizedBox(
//             height: MediaQuery.of(context).size.height -
//                 AppBar().preferredSize.height -
//                 MediaQuery.of(context).padding.top,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: <Widget>[
//                 Divider(
//                   color: Theme.of(context).cardColor,
//                   thickness: 8.0,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Text(
//                     AppLocalizations.of(context)!.enterVerification!,
//                     style: Theme.of(context)
//                         .textTheme
//                         .titleLarge!
//                         .copyWith(fontSize: 22, color: Theme.of(context).secondaryHeaderColor),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                   child: EntryField(
//                     // controller: _controller,
//                     readOnly: false,
//                     label: AppLocalizations.of(context)!.verificationCode,
//                     maxLength: 6,
//                     keyboardType: TextInputType.number,
//                     initialValue: '123456',
//                   ),
//                 ),
//                 const Spacer(),
//               ],
//             ),
//           ),
//         ),
//         PositionedDirectional(
//           bottom: 0,
//           start: 0,
//           end: 0,
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                     child: Text(
//                       '$_counter sec',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                     ),
//                   ),
//                   TextButton(
//                       style: TextButton.styleFrom(
//                         shape: const RoundedRectangleBorder(side: BorderSide.none),
//                         padding: const EdgeInsets.all(24.0),
//                       ),
//                       onPressed: _counter < 1
//                           ? () {
//                               verifyPhoneNumber();
//                             }
//                           : null,
//                       child: Text(
//                         AppLocalizations.of(context)!.resend!,
//                         style: TextStyle(
//                           color: kMainColor,
//                           fontSize: 16.7,
//                         ),
//                       )),
//                 ],
//               ),
//               BottomBar(
//                   text: AppLocalizations.of(context)!.continueText,
//                   onTap: () {
//                     widget.onVerificationDone();
//                   }),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
