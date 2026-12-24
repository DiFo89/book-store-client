import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/features/profile/domain/command/update_user_command.dart';
import 'package:book_store_client/features/profile/domain/model/user_model.dart';

abstract class UserRepository {
  Future<Result<UserModel>> getProfile();
  Future<Result<UserModel>> updateProfile(UpdateUserCommand command);
  Future<Result<UserModel>> updateProfilePhoto(UploadFileModel avatar);
}
