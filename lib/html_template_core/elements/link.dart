import 'package:web_api/html_template_core/core/html_widget.dart';

class Link extends HtmlWidget {
  Link({required super.attrs});

  @override
  String render() {
    return '<link $getAttrs />';
  }
}
