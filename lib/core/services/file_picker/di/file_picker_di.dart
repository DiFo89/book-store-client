import 'package:book_store_client/core/services/file_picker/domain/file_picker_repository.dart';
import 'package:book_store_client/core/services/file_picker/implementations/file_picker_impl/file_picker_repository_impl.dart';
import 'package:get_it/get_it.dart';

void registerFilePicker(GetIt getIt) {
  getIt.registerSingleton<FilePickerRepository>(FilePickerRepositoryImpl());
}
