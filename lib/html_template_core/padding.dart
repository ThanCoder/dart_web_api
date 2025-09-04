import 'package:web_api/html_template_core/css_unit.dart';
import 'package:web_api/html_template_core/edge_inset.dart';
import 'package:web_api/html_template_core/elements/html_element.dart';
import 'package:web_api/html_template_core/tags/inner_css_style.dart';
import 'package:web_api/html_template_core/core/tag_types.dart';

class Padding extends HtmlElement {
  final EdgeInset? padding;
  Padding({super.tagType = TagTypes.div, required super.child, this.padding});

  @override
  String getTagHtml(String html) {
    final styles = innerCssStyle ?? InnerCssStyle({});
    if (padding != null) {
      styles.set({'padding': _getParseEdgeInset});
    }
    return '<${tagType.name} ${styles.toHtml()} $getAttrs>$html</${tagType.name}>';
  }

  String get _getParseEdgeInset {
    if (padding == null) return '';
    var unit = padding!.cssUnit.name;
    if (unit == CssUnit.percentage.name) {
      unit = '%';
    }

    return '${padding!.top}$unit ${padding!.right}$unit ${padding!.bottom}$unit ${padding!.left}$unit ';
  }
}
