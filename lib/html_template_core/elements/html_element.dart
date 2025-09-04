import 'package:web_api/html_template_core/core/html_widget.dart';
import 'package:web_api/html_template_core/tags/inner_css_style.dart';
import 'package:web_api/html_template_core/core/tag_types.dart';

class HtmlElement extends HtmlWidget {
  final HtmlWidget child;
  final TagTypes tagType;
  final InnerCssStyle? innerCssStyle;
  HtmlElement({
    required this.tagType,
    required this.child,
    super.attrs = const {},
    this.innerCssStyle,
  });

  @override
  String render() {
    return getTagHtml(child.toHtml());
  }

  String getTagHtml(String html) {
    return '<${tagType.name} ${innerCssStyle != null ? innerCssStyle!.toHtml() : ''} $getAttrs>$html</${tagType.name}>';
  }
}
