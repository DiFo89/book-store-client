import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';

abstract class FilePickerRepository {
  Future<UploadFileModel?> pickFile();
}
