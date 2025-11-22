import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/core/themes/colors.dart';

class ReusableCard extends StatelessWidget {
  final Widget? cardChild;
  final Function? onPress;

  const ReusableCard({super.key, this.cardChild, this.onPress});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress as void Function()?,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: kVeryLightPurple.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: kVeryLightPurple.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: cardChild,
      ),
    );
  }
}
