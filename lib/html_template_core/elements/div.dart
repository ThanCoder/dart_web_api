// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/elements/html_element.dart';
import 'package:web_api/html_template_core/core/tag_types.dart';

class Div extends HtmlElement {
  Div({
    super.tagType = TagTypes.div,
    required super.child,
    super.attrs,
    super.innerCssStyle,
  });

  @override
  String render() {
    return getTagHtml(child.toHtml());
  }
}
