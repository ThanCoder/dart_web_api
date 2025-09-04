import 'package:web_api/html_template_core/core/html_widget.dart';
import 'package:web_api/html_template_core/tags/inner_css_style.dart';

class Row extends HtmlWidget {
  final List<HtmlWidget> children;
  final InnerCssStyle? innerCssStyle;
  Row({super.attrs, required this.children, this.innerCssStyle});

  @override
  String render() {
    final styles = innerCssStyle ?? InnerCssStyle({});
    styles.set({'display': 'flex'});

    return '<div ${styles.toHtml()} $getAttrs>$_getChildrenHtml</div>';
  }

  String get _getChildrenHtml {
    return children.map((e) => e.toHtml()).join('');
  }
}
