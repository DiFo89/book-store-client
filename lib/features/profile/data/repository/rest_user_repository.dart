import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/features/profile/data/rest/rest_user_util.dart';
import 'package:book_store_client/features/profile/domain/command/update_user_command.dart';
import 'package:book_store_client/features/profile/domain/model/user_model.dart';
import 'package:book_store_client/features/profile/domain/repository/user_repository.dart';

class RestUserRepository implements UserRepository {
  final RestUserUtil _util;

  new(this._util);
  @override
  Future<Result<UserModel>> getProfile() async {
    return _util.getProfile();
  }

  @override
  Future<Result<UserModel>> updateProfile(UpdateUserCommand command) async {
    return _util.updateProfile(command);
  }

  @override
  Future<Result<UserModel>> updateProfilePhoto(UploadFileModel avatar) async {
    return _util.updateProfilePhoto(avatar);
  }
}
