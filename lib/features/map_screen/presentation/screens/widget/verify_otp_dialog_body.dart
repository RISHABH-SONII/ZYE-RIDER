import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zye_rides/core/widgets/app_toast.dart';

class VerifyOtpDialogBody extends StatefulWidget {
  final String rideId;
  final String driverId;
  final String customerName;
  final void Function(String otp) onConfirm;

  const VerifyOtpDialogBody({
    super.key,
    required this.rideId,
    required this.driverId,
    required this.customerName,
    required this.onConfirm,
  });

  @override
  State<VerifyOtpDialogBody> createState() => _VerifyOtpDialogBodyState();
}

class _VerifyOtpDialogBodyState extends State<VerifyOtpDialogBody> {
  late final List<TextEditingController> _otpControllers;
  late final List<FocusNode> _otpFocusNodes;

  String get _otpValue => _otpControllers.map((c) => c.text).join();

  @override
  void initState() {
    super.initState();
    _otpControllers =
        List.generate(4, (index) => TextEditingController(), growable: false);
    _otpFocusNodes = List.generate(4, (index) => FocusNode(), growable: false);

    for (final node in _otpFocusNodes) {
      node.addListener(
        () {
          if (mounted) setState(() {});
        },
      );
    }
  }

  @override
  void dispose() {
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged(int index, String value) {
    if (value.length == 1 && index < 3) {
      _otpFocusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _otpFocusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Paper plane image
            Image.asset(
              "assets/images/icons/dialer.png",
              height: 60,
              width: 60,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Enter ${widget.customerName}'s PIN",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // OTP boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (i) => Padding(
                  padding: EdgeInsets.only(
                    left: i == 0 ? 0 : 8,
                    right: i == 3 ? 0 : 8,
                  ),
                  child: _buildSmallOtpBox(i),
                ),
              ),
            ),

            const Spacer(),

            GestureDetector(
              onTap: () {
                final otp = _otpValue;
                if (otp.length < 4) {
                  AppToast.error(context, "Please enter a valid OTP");
                  return;
                }
                widget.onConfirm(otp);
              },
              child: Container(
                width: double.infinity,
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFF0993AC),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0993AC).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Confirm",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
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
  }

  Widget _buildSmallOtpBox(int index) {
    final hasFocus = _otpFocusNodes[index].hasFocus;
    final hasValue = _otpControllers[index].text.isNotEmpty;

    return Container(
      width: 44,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: hasFocus
              ? const Color(0xFF0993AC)
              : hasValue
                  ? const Color(0xFF0993AC).withOpacity(0.5)
                  : Colors.grey.withOpacity(0.3),
          width: hasFocus ? 2.5 : 1.5,
        ),
        boxShadow: [
          if (hasFocus)
            BoxShadow(
              color: const Color(0xFF0993AC).withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          else
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
        ],
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _otpFocusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.top,
        cursorHeight: 22,
        cursorWidth: 2,
        cursorColor: const Color(0xFF0993AC),
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        maxLength: 1,
        decoration: const InputDecoration(
          counterText: "",
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) => _onOtpChanged(index, value),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
      ),
    );
  }
}
