// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/css_unit.dart';

class EdgeInset {
  final double left;
  final double right;
  final double bottom;
  final double top;
  final CssUnit cssUnit;
  EdgeInset({
    required this.left,
    required this.right,
    required this.bottom,
    required this.top,
    required this.cssUnit,
  });

  factory EdgeInset.all(double value, {CssUnit cssUnit = CssUnit.px}) {
    return EdgeInset(
      left: value,
      right: value,
      bottom: value,
      top: value,
      cssUnit: cssUnit,
    );
  }

  factory EdgeInset.lf({
    required double left,
    required double right,
    CssUnit cssUnit = CssUnit.px,
  }) {
    return EdgeInset(
      left: left,
      right: right,
      bottom: 0,
      top: 0,
      cssUnit: cssUnit,
    );
  }

  factory EdgeInset.bt({
    required double bottom,
    required double top,
    CssUnit cssUnit = CssUnit.px,
  }) {
    return EdgeInset(
      left: 0,
      right: 0,
      bottom: bottom,
      top: top,
      cssUnit: cssUnit,
    );
  }
}
