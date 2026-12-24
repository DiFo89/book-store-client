import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/features/profile/domain/repository/user_repository.dart';

import '../../../../core/common/response_model.dart';
import '../command/update_user_command.dart';
import '../model/user_model.dart';

class ProfileUseCase {
  final UserRepository _repository;

  new(this._repository);

  Future<Result<UserModel>> getProfile() async {
    return _repository.getProfile();
  }

  Future<Result<UserModel>> updateProfile(UpdateUserCommand command) {
    return _repository.updateProfile(command);
  }

  Future<Result<UserModel>> updateProfilePhoto(UploadFileModel avatar) {
    return _repository.updateProfilePhoto(avatar);
  }
}
