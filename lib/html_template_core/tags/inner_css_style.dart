class InnerCssStyle {
  final Map<String, dynamic> styles;
  InnerCssStyle(this.styles);

  void set(Map<String, dynamic> styles) {
    for (var style in styles.entries) {
      this.styles[style.key] = style.value;
    }
  }

  String toHtml() {
    if (styles.isEmpty) return '';
    return 'style="$_getAttrs"';
  }

  String get _getAttrs {
    return styles.entries.map((e) => '${e.key}:${e.value};').join('');
  }
}
