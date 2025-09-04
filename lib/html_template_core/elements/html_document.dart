import 'package:web_api/html_template_core/tags/css_style.dart';
import 'package:web_api/html_template_core/core/html_widget.dart';

class HtmlDocument extends HtmlWidget {
  final String? title;
  final HtmlWidget child;
  final List<HtmlWidget> headers;
  final List<HtmlWidget> scripts;
  final CssStyle? cssStyle;
  final String lang;
  HtmlDocument({
    required this.child,
    this.title = 'Document',
    this.lang = 'en',
    this.cssStyle,
    this.headers = const [],
    this.scripts = const [],
  });

  @override
  String render() {
    return '''
<!DOCTYPE html>
<html lang="$lang">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$title</title>
    $_getHtmlHeaders
    ${cssStyle != null ? cssStyle!.toHtml() : ''}
</head>
<body>
    ${child.toHtml()}

    $_getHtmlScripts
</body>
</html>
  ''';
  }

  String get _getHtmlHeaders {
    final res = headers.map((e) => e.toHtml());
    if (res.isNotEmpty) {
      return res.join('\n');
    }
    return '';
  }

  String get _getHtmlScripts {
    final res = scripts.map((e) => e.toHtml());
    if (res.isNotEmpty) {
      return res.join('\n');
    }
    return '';
  }
}
