import 'dart:convert';
import 'dart:io';

Future<String> storeImage({required String path}) async {
  if (path.startsWith('http') || path.startsWith('data:')) return path;

  final bytes = await File(path).readAsBytes();
  return 'data:image/jpeg;base64,${base64Encode(bytes)}';
}
