import 'dart:typed_data';

Future<void> shareExcelFile({
  required Uint8List bytes,
  required String fileName,
  String? subject,
}) async {
  throw UnsupportedError('Compartir archivos Excel no está soportado en esta plataforma');
}
