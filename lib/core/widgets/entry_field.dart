import 'package:flutter/material.dart';
import 'package:zye_rides/core/themes/colors.dart';

class EntryField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? image;
  final String? initialValue;
  final bool? readOnly;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final String? hint;
  final InputBorder? border;
  final Widget? suffixIcon;
  final Function? onTap;
  final TextCapitalization? textCapitalization;
  final String? Function(String?)? validator;
  final bool isEnabled;
  final InputDecoration?
      decoration; // Added for input decoration on error or any other

  const EntryField({
    super.key,
    this.controller,
    this.label,
    this.image,
    this.initialValue,
    this.readOnly,
    this.keyboardType,
    this.maxLength,
    this.hint,
    this.border,
    this.maxLines,
    this.suffixIcon,
    this.onTap,
    this.textCapitalization,
    this.validator,
    this.isEnabled = true,
    this.decoration,
  });

  @override
  State<EntryField> createState() => _EntryFieldState();
}

class _EntryFieldState extends State<EntryField> {
  bool _showError = false; // Added state to track error

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Image if you want to show an icon or image next to the field
            // Image.asset(widget.image, height: 24.0),
            const SizedBox(width: 12.0),
            Expanded(
              child: TextFormField(
                textCapitalization:
                    widget.textCapitalization ?? TextCapitalization.sentences,
                cursorColor: kMainColor, // Customize cursor color
                onTap: widget.onTap as void Function()?,
                autofocus: false,
                controller: widget.controller,
                initialValue: widget.initialValue,
                readOnly: widget.readOnly ?? false,
                keyboardType: widget.keyboardType,
                style: Theme.of(context).textTheme.bodySmall,
                minLines: 1,
                maxLength: widget.maxLength,
                maxLines: widget.maxLines,
                validator: widget.validator,
                decoration: widget.decoration?.copyWith(
                  suffixIcon: widget.suffixIcon,
                  labelText: widget.label,
                  hintText: widget.hint,
                  counter: const Offstage(),
                  icon: widget.image != null
                      ? ImageIcon(
                          AssetImage(widget.image!),
                          color: kMainColor, // Customize icon color
                          size: 20.0,
                        )
                      : null,
                  errorText: _showError
                      ? widget.validator?.call(widget.controller?.text)
                      : null,
                  errorStyle: const TextStyle(
                    color: Colors.red,
                    fontSize: 12.0,
                  ),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: _showError
                          ? Colors.red
                          : kMainColor, // Highlight error or normal state
                    ),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: _showError
                          ? Colors.red
                          : kMainColor, // Highlight error or normal state
                      width: 2.0,
                    ),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: _showError
                          ? Colors.red
                          : kMainColor, // Highlight error or normal state
                      width: 1.0,
                    ),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _showError = widget.validator?.call(value) !=
                        null; // Set error state based on validation
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12.0),
      ],
    );
  }
}
