import 'dart:typed_data';
import 'package:share_plus/share_plus.dart';

const _excelMimeType =
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

Future<void> shareExcelFile({
  required Uint8List bytes,
  required String fileName,
  String? subject,
}) async {
  await Share.shareXFiles(
    [
      XFile.fromData(
        bytes,
        name: '$fileName.xlsx',
        mimeType: _excelMimeType,
      ),
    ],
    subject: subject,
  );
}
