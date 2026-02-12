import 'package:flutter/material.dart';

class CustomTextWidget extends StatelessWidget {
  final String text;

  /// Typography
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final double? letterSpacing;
  final double? wordSpacing;
  final double? height;

  /// Layout & Behavior
  final TextAlign textAlign;
  final TextOverflow overflow;
  final int? maxLines;
  final bool softWrap;
  final bool selectable;

  /// Decoration
  final TextDecoration decoration;
  final Color? decorationColor;
  final TextDecorationStyle decorationStyle;
  final double decorationThickness;

  /// Font
  final String? fontFamily;
  final FontStyle fontStyle;

  const CustomTextWidget({
    super.key,
    required this.text,

    // Typography
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.color,
    this.letterSpacing,
    this.wordSpacing,
    this.height,

    // Layout
    this.textAlign = TextAlign.start,
    this.overflow = TextOverflow.ellipsis,
    this.maxLines,
    this.softWrap = true,
    this.selectable = false,

    // Decoration
    this.decoration = TextDecoration.none,
    this.decorationColor,
    this.decorationStyle = TextDecorationStyle.solid,
    this.decorationThickness = 1.0,

    // Font
    this.fontFamily,
    this.fontStyle = FontStyle.normal,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? Theme.of(context).textTheme.bodyMedium?.color,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      height: height,
      fontFamily: fontFamily,
      fontStyle: fontStyle,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
      decorationThickness: decorationThickness,
    );

    return selectable
        ? SelectableText(
      text,
      style: textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
    )
        : Text(
      text,
      style: textStyle,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
    );
  }
}
