import 'dart:convert';
import 'dart:io';

Future<String?> storeImage({required String path}) async {
  if (path.startsWith('http') || path.startsWith('data:')) return path;
  if (path.isEmpty) return null;

  final file = File(path);
  if (!await file.exists()) return null;

  final bytes = await file.readAsBytes();
  return 'data:image/jpeg;base64,${base64Encode(bytes)}';
}

Future<bool> imageExists(String? path) async {
  if (path == null ||
      path.isEmpty ||
      path.startsWith('http') ||
      path.startsWith('data:')) {
    return true;
  }
  return File(path).exists();
}
