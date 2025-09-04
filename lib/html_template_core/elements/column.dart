import '../core/html_widget.dart';

import '../tags/inner_css_style.dart';

class Column extends HtmlWidget {
  final List<HtmlWidget> children;
  final InnerCssStyle? innerCssStyle;
  double? spacing;
  Column({
    super.attrs,
    required this.children,
    this.innerCssStyle,
    this.spacing,
  });

  @override
  String render() {
    final styles = innerCssStyle ?? InnerCssStyle({});
    styles.set({'display': 'grid'});
    if (spacing != null) {
      styles.set({'gap': '${spacing}px'});
    }

    return '<div ${styles.toHtml()} $getAttrs>$_getChildrenHtml</div>';
  }

  String get _getChildrenHtml {
    return children.map((e) => e.toHtml()).join('');
  }
}
