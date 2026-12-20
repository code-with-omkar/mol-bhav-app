import 'dart:typed_data';

import 'file_saver_io.dart'
    if (dart.library.js_interop) 'file_saver_web.dart'
    as platform;

/// Hands a downloaded file to the user: a browser download on the web; on
/// mobile it is written to the app's documents folder and opened in the
/// system viewer. Returns `false` when nothing could open it. With
/// [noticeTitle] a "downloaded" notification is also posted on Android.
/// [onSaved] gets the path of the saved file (mobile only), so it can be
/// reopened later with [openSavedFile].
Future<bool> saveAndOpenFile({
  required String name,
  required String mimeType,
  required Uint8List bytes,
  String? noticeTitle,
  void Function(String path)? onSaved,
}) => platform.saveAndOpen(
  name: name,
  mimeType: mimeType,
  bytes: bytes,
  noticeTitle: noticeTitle,
  onSaved: onSaved,
);

/// Whether a file saved earlier by [saveAndOpenFile] is still on the phone.
Future<bool> savedFileExists(String path) => platform.savedFileExists(path);

/// Opens a file saved earlier. `false` when no app can show it.
Future<bool> openSavedFile(String path, String mimeType) =>
    platform.openSavedFile(path, mimeType);
