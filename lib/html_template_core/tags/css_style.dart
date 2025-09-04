class CssStyle {
  final Map<String, Map<String, dynamic>> styles;
  CssStyle({required this.styles});

  String toHtml() {
    return '<style>$getStyleString</style>';
  }

  String get getStyleString {
    if (styles.isNotEmpty) {
      return styles.entries
          .map(
            (e) =>
                '${e.key} {${e.value.entries.map((v) => '${v.key}:${v.value};').join('\n')}}',
          )
          .join('\n');
    }
    return '';
  }
}
