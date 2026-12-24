import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';

abstract class ProfileEvent {}

class ProfileEventFetch extends ProfileEvent {}

class ProfileEventUpdate extends ProfileEvent {
  final String firstName;
  final String? lastName;
  final String? secondName;
  final String? email;

  new({
    required this.firstName,
    required this.lastName,
    required this.secondName,
    required this.email,
  });
}

class ProfileEventUpdateAvatar extends ProfileEvent {
  final UploadFileModel avatar;

  new({required this.avatar});
}
