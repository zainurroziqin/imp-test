import 'package:flutter/material.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';
import 'package:imp_test/utils/validator_field.dart';
import 'package:intl/intl.dart';

enum TextFieldType { date, time, none }

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.onChanged,
    this.onSubmitted,
    // this.onTap,
    this.prefixIcon,
    this.additionalValidator,
    this.isRequired = false,
    this.type = TextFieldType.none,
    this.focusNode,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final int maxLines;
  final bool isPassword;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  // final VoidCallback? onTap;
  final Widget? prefixIcon;
  final bool isRequired;
  final TextFieldType type;
  final FocusNode? focusNode;
  final String? Function(String?)? additionalValidator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obsecureText = false;
  final _fieldKey = GlobalKey<FormFieldState>();
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    obsecureText = widget.isPassword;
  }

  String? _validator(String? value) {
    String? errorMessage;

    if (widget.isRequired) {
      final requiredMessage = ValidatorField.validateEmpty(value);
      if (requiredMessage != null) errorMessage = requiredMessage;
    }
    if (widget.additionalValidator != null) {
      final additionalMessage = widget.additionalValidator!(value);
      if (additionalMessage != null) errorMessage = additionalMessage;
    }

    // Update hasError state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          hasError = errorMessage != null;
        });
      }
    });

    return errorMessage;
  }

  Future _showCustomTanggalPicker() async {
    var date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        final formattedDate = DateFormat('yyyy-MM-dd').format(date);
        widget.controller?.text = formattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasError = _fieldKey.currentState?.hasError ?? false;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: hasError
            ? []
            : [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
      ),
      child: TextFormField(
        style: MyFontStyle.mulishMediumTextRegular.copyWith(
          color: MyColors.textColor6,
        ),
        key: _fieldKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: _validator,
        readOnly: widget.type == TextFieldType.date,
        onTap: widget.type == TextFieldType.date
            ? _showCustomTanggalPicker
            : null,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        keyboardType: widget.isPassword
            ? TextInputType.visiblePassword
            : widget.keyboardType,
        controller: widget.controller,

        focusNode: widget.focusNode,
        maxLines: widget.maxLines,
        obscureText: obsecureText,
        decoration: InputDecoration(
          prefixIcon: widget.prefixIcon,

          // hintText: widget.hint,
          label: Text(widget.label, style: MyFontStyle.mulishMediumTextMedium),

          suffixIcon: !widget.isPassword
              ? null
              : GestureDetector(
                  onTap: () => setState(() {
                    obsecureText = !obsecureText;
                  }),
                  child: Icon(
                    obsecureText ? Icons.visibility : Icons.visibility_off,
                    color: MyColors.textColor5,
                  ),
                ),
          hintStyle: MyFontStyle.mulishMediumTextBold.copyWith(
            color: MyColors.textColor5,
          ),
          fillColor: MyColors.textColor1,
          filled: true,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:  BorderSide(
              width: 2,
              color: MyColors.primary1Color,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:  BorderSide(width: 2, color: MyColors.redColor),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:  BorderSide(width: 2, color: MyColors.redColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
