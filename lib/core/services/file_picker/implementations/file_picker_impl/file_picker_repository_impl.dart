import 'package:book_store_client/core/services/file_picker/domain/file_picker_repository.dart';
import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class FilePickerRepositoryImpl implements FilePickerRepository {
  @override
  Future<UploadFileModel?> pickFile() async {
    final PlatformFile? f = await FilePicker.pickFile();
    if (f == null) return null;

    try {
      final Uint8List bytes = await f.readAsBytes();
      if (bytes.isEmpty) return null;

      return UploadFileModel.fromBytes(
        bytes: bytes,
        fileName: f.name,
        mimeType: _guessMime(f.extension),
      );
    } catch (e) {
      return null;
    }
  }

  String? _guessMime(String? ext) {
    switch (ext?.toLowerCase()) {
      case 'pdf':
        return 'application/pdf';
      case 'png':
        return 'image/png';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      default:
        return null;
    }
  }
}
