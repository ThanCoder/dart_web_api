import 'package:web_api/html_template_core/core/tag_types.dart';
import 'package:web_api/html_template_core/css_unit.dart';
import 'package:web_api/html_template_core/edge_inset.dart';
import 'package:web_api/html_template_core/elements/column.dart';
import 'package:web_api/html_template_core/elements/html_element.dart';
import 'package:web_api/html_template_core/tags/css_external_link.dart';
import 'package:web_api/html_template_core/tags/css_style.dart';
import 'package:web_api/html_template_core/elements/div.dart';
import 'package:web_api/html_template_core/elements/html_document.dart';
import 'package:web_api/html_template_core/tags/inner_css_style.dart';
import 'package:web_api/html_template_core/padding.dart';
import 'package:web_api/html_template_core/tags/script.dart';
import 'package:web_api/html_template_core/text_node.dart';
import 'package:web_api/server_core/http_extensions.dart';
import 'package:web_api/server_core/t_server.dart';

void main(List<String> arguments) async {
  TServer.instance.startListen();
  print('Server Running on http://localhost:${TServer.instance.getPort}');

  TServer.instance.get('/', (req) {
    req.sendHtml(getHtml());
  });
}

String getHtml() {
  return HtmlDocument(
    title: 'Web Render Api',
    cssStyle: CssStyle(
      styles: {
        '*': {'margin': '0', 'padding': '0'},
      },
    ),
    headers: [CssExternalLink(href: 'test.css')],
    scripts: [Script(src: 'i am js.js')],

    child: Div(
      child: Padding(
        padding: EdgeInset.all(4, cssUnit: CssUnit.em),
        child: Column(
          spacing: 20,
          children: [
            Div(
              innerCssStyle: InnerCssStyle({'color': 'red'}),
              child: TextNode('hello i am text node'),
            ),
            Div(child: TextNode('hello i am text node')),

            HtmlElement(tagType: TagTypes.h1, child: TextNode('i am h1 text')),
          ],
        ),
      ),
    ),
  ).toHtml();
}
