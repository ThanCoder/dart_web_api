// ignore_for_file: public_member_api_docs, sort_constructors_first
abstract class HtmlWidget {
  final Map<String, String> attrs;
  HtmlWidget({this.attrs = const {}});

  String render();

  String toHtml() => render();

  String get getAttrs {
    final attrStr = attrs.entries.map((e) => '${e.key}="${e.value}"').join(' ');
    return attrStr.isNotEmpty ? attrStr : '';
  }
}
