import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
class AppFormFields {
  static Widget custTextFormOther({
    required BuildContext context,
    required String hintText,
    required TextEditingController controller,
    String? Function(String?)? validator,
    Function(String)? onChanged,
    Function(String)? onSubmitted,
    VoidCallback? onClicked,
    int maxLines = 1,
    int? maxLength,
    Widget? prefixIcon,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    bool autofocus = false,
    bool readOnly = false,
    FocusNode? focusNode,
    double? borderRadius,
    Color? borderColor,
    Color? hintColor,
    Color? textColor,
    TextCapitalization textCapitalization = TextCapitalization.none,
    FontWeight fontWeight = FontWeight.w500,
    double? fontSize,
    bool filled = false,
    Color? fillColor,
    double? width,
    double? height,
    AutovalidateMode? autovalidateMode,
    List<TextInputFormatter>? inputFormatters,
    bool isValid = false,
  }) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: TextFormField(
        controller: controller,
        cursorHeight: h * .025,
        cursorColor: Colors.grey,
        focusNode: focusNode,
        readOnly: readOnly,
        validator: validator,
        autofocus: autofocus,
        onTap: onClicked,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        style: TextStyle(
          fontSize: fontSize ?? w * .040,
          fontWeight: fontWeight,
          color: textColor ?? Colors.black87,
        ),
        keyboardType: keyboardType,
        maxLines: maxLines,
        maxLength: maxLength,
        autovalidateMode: autovalidateMode,
        decoration: InputDecoration(
          isDense: true,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          fillColor: fillColor,
          filled: filled,
          counterText: "",
          contentPadding: EdgeInsets.symmetric(
            horizontal: w * .020,
            vertical: w * .035,
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: fontSize ?? w * .040,
            fontWeight: fontWeight,
            color: hintColor ?? Colors.grey.shade400,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? w * .020),
            borderSide: BorderSide(color: borderColor ?? Colors.grey, width: 1),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? w * .020),
            borderSide: BorderSide(color: borderColor ?? Colors.grey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? w * .020),
            borderSide: BorderSide(color: borderColor ?? Colors.grey, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? w * .020),
            borderSide: BorderSide(color: Colors.grey, width: 1),
          ),
        ),
      ),
    );
  }
}
