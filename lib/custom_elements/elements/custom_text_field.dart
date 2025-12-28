import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_mall/custom_elements/custom_elements.dart';
import 'package:media_mall/widgets/easy_autocomplete.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    required this.controller,
    this.radius = 6.0,
    this.keyboardType,
    this.borderColor = CustomColors.checkBoxColor,
    this.fillColor = CustomColors.white,
    this.boderWidth = 1,
    this.outPadding = 0,
    this.fontSize,
    this.contentPadding = const EdgeInsets.all(12),
    this.maxLength,
    this.counter = false,
    this.hint = '',
    this.hintStyle,
    this.obscureText = false,
    this.textAlign,
    this.enabled,
    this.onChange,
    this.onFieldSubmitted,
    this.validator,
    this.displayError = true,
    this.height,
    this.width,
    this.errorTextStyle,
    this.border,
    this.filled = true,
    this.prefixIcon,
    this.suffixIcon,
    this.style,
    this.textInputAction,
    this.onTap,
    this.maxLines,
    this.isDense = true,
    this.readOnly = false,
    this.autofocus = false,
    this.obscuringCharacter = "*",
    this.decoration,
    this.prefix,
    this.prefixIconConstraints,
    this.inputFormatter,
  });

  final TextEditingController controller;
  double radius;
  Color borderColor;
  bool displayError;
  Color fillColor;
  double boderWidth;
  bool? enabled;
  double? height;
  double? width;
  double? fontSize;
  double outPadding;
  EdgeInsets? contentPadding;
  int? maxLength;
  bool counter;
  bool obscureText;
  bool autofocus;
  String hint;
  TextStyle? hintStyle;
  TextInputType? keyboardType;
  TextAlign? textAlign;
  TextStyle? errorTextStyle;
  List<TextInputFormatter>? inputFormatter;
  int? maxLines;
  Function(String)? onChange;
  Function(String)? onFieldSubmitted;
  String? Function(String?)? validator;
  InputBorder? border;
  bool filled;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextStyle? style;
  bool isDense;
  bool readOnly;
  TextInputAction? textInputAction;
  String obscuringCharacter;
  VoidCallback? onTap;
  InputDecoration? decoration;
  Widget? prefix;
  BoxConstraints? prefixIconConstraints;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(outPadding),
      child: SizedBox(
        height: height,
        width: width,
        child: TextFormField(
          style: style ??
              CustomStyles.textStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
              ),
          controller: controller,
          expands: false,
          cursorColor: CustomColors.primary,
          inputFormatters: inputFormatter,
          maxLines: maxLines ?? 1,
          onChanged: onChange,
          onFieldSubmitted: onFieldSubmitted,
          onTap: onTap,
          enabled: enabled,
          keyboardType: keyboardType,
          readOnly: readOnly,
          textInputAction: textInputAction,
          autofocus: autofocus,
          textAlign: textAlign ?? TextAlign.start,
          obscureText: obscureText,
          validator: validator,
          maxLength: maxLength,
          obscuringCharacter: obscuringCharacter,
          textAlignVertical: TextAlignVertical.center,
          decoration: decoration ??
              InputDecoration(
                filled: filled,
                counterText: counter ? null : '',
                contentPadding: contentPadding,
                fillColor: fillColor,
                prefixIcon:
                    prefixIcon == null ? null : Center(child: prefixIcon),
                suffixIcon: suffixIcon,
                prefix: prefix,
                suffixIconConstraints: BoxConstraints(maxWidth: 110),
                prefixIconConstraints: prefixIconConstraints ?? BoxConstraints(maxWidth: 30),
                enabledBorder: border ??
                    OutlineInputBorder(
                        borderSide:
                            BorderSide(color: borderColor, width: boderWidth),
                        borderRadius: BorderRadius.circular(radius)),
                disabledBorder: border ??
                    OutlineInputBorder(
                        borderSide: BorderSide(
                            color: borderColor.withOpacity(0.2),
                            width: boderWidth),
                        borderRadius: BorderRadius.circular(radius)),
                focusedBorder: border ??
                    OutlineInputBorder(
                        borderSide: BorderSide(
                            color: CustomColors.checkBoxColor, width: boderWidth),
                        borderRadius: BorderRadius.circular(radius)),
                border: border ??
                    OutlineInputBorder(
                        borderSide: BorderSide(color: CustomColors.checkBoxColor)),
                // errorText: '',
                errorStyle: displayError
                    ? errorTextStyle ?? CustomStyles.textStyle(fontSize: 10)
                    : TextStyle(fontSize: 0),
                hintText: hint,
                isDense: isDense,
                hintStyle: hintStyle ??
                    TextStyle(
                        color: CustomColors.textFiledIconColor,
                        fontWeight: FontWeight.normal,
                        fontSize: fontSize ?? 15,
                        fontFamily: 'Palanquin'),
              ),
        ),
      ),
    );
  }
}

class CustomEasyAutocompleteTextField extends StatelessWidget {
  CustomEasyAutocompleteTextField({
    required this.controller,
    this.radius = 10,
    this.keyboardType,
    this.borderColor = CustomColors.checkBoxColor,
    this.fillColor = CustomColors.white,
    this.boderWidth = 1,
    this.outPadding = 0,
    this.fontSize,
    this.contentPadding,
    this.counter = false,
    this.hint = '',
    this.hintStyle,
    this.onChange,
    this.validator,
    this.displayError = false,
    this.height,
    this.errorTextStyle,
    this.border,
    this.filled = true,
    this.prefixIcon,
    this.suffixIcon,
    this.style,
    this.suggestions,
    this.prefixIconConstraints,
    this.isDense = true,
  });

  final TextEditingController controller;
  List<String>? suggestions;
  double radius;
  Color borderColor;
  bool displayError;
  Color? fillColor;
  double boderWidth;
  double? height;
  double? fontSize;
  double outPadding;
  EdgeInsets? contentPadding;
  bool counter;
  String hint;
  TextStyle? hintStyle;
  TextInputType? keyboardType;
  TextStyle? errorTextStyle;
  List<TextInputFormatter>? inputFormatter;
  Function(String)? onChange;
  String? Function(String?)? validator;
  InputBorder? border;
  bool filled;
  Widget? prefixIcon;
  BoxConstraints? prefixIconConstraints;
  Widget? suffixIcon;
  TextStyle? style;
  bool isDense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(outPadding),
      child: SizedBox(
        height: height,
        child: EasyAutocomplete(
          inputTextStyle: style ?? CustomStyles.textStyle(fontSize: fontSize),
          controller: controller,
          suggestions: suggestions,
          suggestionTextStyle: style ?? CustomStyles.textStyle(fontSize: fontSize),
          cursorColor: CustomColors.primary,
          inputFormatter: inputFormatter ?? [],
          onChanged: onChange,
          keyboardType: keyboardType ?? TextInputType.text,
          autofocus: false,
          validator: validator,
          decoration: InputDecoration(
            filled: filled,
            counterText:  counter ? null : '',
            contentPadding: contentPadding,
            fillColor: fillColor,
            prefixIcon: prefixIcon,
            prefixIconConstraints: prefixIconConstraints,
            suffixIcon: suffixIcon,
            enabledBorder: border ?? OutlineInputBorder(
                borderSide: BorderSide(
                    color: borderColor,
                    width: boderWidth),
                borderRadius: BorderRadius.circular(radius)),
            disabledBorder: border ?? OutlineInputBorder(
                borderSide: BorderSide(
                    color: borderColor.withOpacity(0.2),
                    width: boderWidth),
                borderRadius: BorderRadius.circular(radius)),
            focusedBorder: border ?? OutlineInputBorder(
                borderSide: BorderSide(
                    color: borderColor,
                    width: boderWidth),
                borderRadius: BorderRadius.circular(radius)),
            border: border ?? OutlineInputBorder(
                borderSide: BorderSide(color: CustomColors.textColor)),
            // errorText: '',
            errorStyle:  displayError ? errorTextStyle ?? CustomStyles.textStyle(fontSize: 10.sp) : TextStyle(fontSize: 0),
            hintText: hint,
            isDense: isDense,
            hintStyle: hintStyle ?? TextStyle(color: CustomColors.grey,fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
  }
}
