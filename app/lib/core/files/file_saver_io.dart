import 'dart:io';
import 'dart:typed_data';

import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import 'download_notice.dart';

Future<bool> saveAndOpen({
  required String name,
  required String mimeType,
  required Uint8List bytes,
  String? noticeTitle,
  void Function(String path)? onSaved,
}) async {
  final dir = await getApplicationDocumentsDirectory();
  // Names come from the server's Content-Disposition; keep them to one
  // path segment.
  final safe = name.replaceAll(RegExp(r'[\/:*?"<>|]'), '_');
  final file = File('${dir.path}${Platform.pathSeparator}$safe');
  await file.writeAsBytes(bytes, flush: true);
  onSaved?.call(file.path);
  if (noticeTitle != null) {
    await DownloadNotice.show(title: noticeTitle, body: safe, path: file.path);
  }
  final result = await OpenFilex.open(file.path, type: mimeType);
  return result.type == ResultType.done;
}

/// Whether a file saved earlier is still on the phone.
Future<bool> savedFileExists(String path) => File(path).exists();

/// Opens a file saved earlier. `false` when no app can show it.
Future<bool> openSavedFile(String path, String mimeType) async {
  final result = await OpenFilex.open(path, type: mimeType);
  return result.type == ResultType.done;
}
