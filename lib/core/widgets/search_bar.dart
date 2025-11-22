import 'package:flutter/material.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/themes/colors.dart';

class CustomSearchBar extends StatelessWidget {
  final String? hint;
  final Function? onTap;
  final Color? color;
  final BoxShadow? boxShadow;

  const CustomSearchBar({
    super.key,
    this.hint,
    this.onTap,
    this.color,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 24.0),
      decoration: BoxDecoration(
        boxShadow: [
          boxShadow ?? BoxShadow(color: kVeryLightPurple.withOpacity(0.3)),
        ],
        borderRadius: BorderRadius.circular(30.0),
        color: color ?? kVeryLightPurple.withOpacity(0.8),
      ),
      child: TextField(
        textCapitalization: TextCapitalization.sentences,
        cursorColor: kMainColor,
        decoration: InputDecoration(
          icon: const ImageIcon(
            AssetImage(AppImages.icSearch),
            color: Colors.black,
            size: 16,
          ),
          hintText: hint,
          hintStyle: Theme.of(context).textTheme.titleLarge,
          border: InputBorder.none,
        ),
        onTap: onTap as void Function()?,
      ),
    );
  }
}
