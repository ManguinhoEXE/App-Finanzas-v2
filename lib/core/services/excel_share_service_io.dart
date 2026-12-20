import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

const _excelMimeType =
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

Future<void> shareExcelFile({
  required Uint8List bytes,
  required String fileName,
  String? subject,
}) async {
  final directory = await getTemporaryDirectory();
  final filePath = '${directory.path}/$fileName.xlsx';
  final file = File(filePath);
  await file.writeAsBytes(bytes);

  await Share.shareXFiles(
    [XFile(filePath, mimeType: _excelMimeType)],
    subject: subject,
  );
}
