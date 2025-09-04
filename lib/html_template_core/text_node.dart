// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/core/html_widget.dart';

class TextNode extends HtmlWidget {
  final String text;
  TextNode(this.text);

  @override
  String render() {
    return text;
  }
}
