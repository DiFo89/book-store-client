import 'dart:typed_data';

class UploadFileModel {
  final Uint8List bytes;
  final String fileName;
  final String? mimeType;
  final int size;

  const UploadFileModel({
    required this.bytes,
    required this.fileName,
    this.mimeType,
    required this.size,
  });

  factory UploadFileModel.fromBytes({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
  }) {
    return UploadFileModel(
      bytes: bytes,
      fileName: fileName,
      mimeType: mimeType,
      size: bytes.length,
    );
  }

  String get extension {
    final dot = fileName.lastIndexOf('.');
    return dot == -1 ? '' : fileName.substring(dot + 1).toLowerCase();
  }
}
