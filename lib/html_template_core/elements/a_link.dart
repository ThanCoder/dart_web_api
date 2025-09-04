// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/elements/html_element.dart';
import 'package:web_api/html_template_core/core/html_widget.dart';
import 'package:web_api/html_template_core/tags/inner_css_style.dart';
import 'package:web_api/html_template_core/core/tag_types.dart';

class ALink extends HtmlWidget {
  final String url;
  final HtmlWidget child;
  final InnerCssStyle? innerCssStyle;
  ALink(this.url, {required this.child, this.innerCssStyle});

  @override
  String render() {
    return HtmlElement(
      tagType: TagTypes.a,
      innerCssStyle: innerCssStyle,
      child: child,
      attrs: {'href': url},
    ).toHtml();
  }
}
