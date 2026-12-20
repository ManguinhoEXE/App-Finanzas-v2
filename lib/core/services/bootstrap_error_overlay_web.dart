// ignore_for_file: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;

void showBootstrapError(Object error, StackTrace stack) {
  try {
    final detail = '$error\n\n$stack';
    final overlay = html.DivElement()
      ..style.cssText = '''
        position: fixed; inset: 0; z-index: 2147483647;
        background: #080808; color: #f5f5f5;
        padding: 32px; overflow: auto;
        font-family: ui-monospace, Consolas, monospace; font-size: 13px;
        line-height: 1.5; white-space: pre-wrap; word-break: break-word;
      ''';
    final title = html.HeadingElement.h2()
      ..text = 'Aura no pudo iniciar'
      ..style.cssText = 'color:#D4AF37;margin:0 0 16px;';
    final hint = html.ParagraphElement()
      ..text = 'Envia esta informacion para el diagnostico:'
      ..style.cssText = 'color:#999;margin:0 0 12px;';
    final pre = html.PreElement()..text = detail;
    overlay.append(title);
    overlay.append(hint);
    overlay.append(pre);
    (html.document.body ?? html.document.documentElement!).append(overlay);
  } catch (_) {}
}
