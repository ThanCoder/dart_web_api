// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/core/html_widget.dart';
import 'package:web_api/html_template_core/elements/link.dart';

class CssExternalLink extends HtmlWidget {
  final String href;
  CssExternalLink({required this.href});
  @override
  String render() {
    return Link(attrs: {'rel': 'stylesheet', 'href': href}).toHtml();
  }
}
