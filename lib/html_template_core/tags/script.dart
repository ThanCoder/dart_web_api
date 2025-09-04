// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:web_api/html_template_core/core/html_widget.dart';

class Script extends HtmlWidget {
  final String src;
  final String? type;
  Script({required this.src, this.type});

  @override
  String render() {
    if (type != null) {
      return ' <script type="$type" src="$src"></script>';
    }
    return ' <script src="$src"></script>';
  }
}
