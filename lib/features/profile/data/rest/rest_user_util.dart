import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/features/profile/data/rest/mapper/rest_user_mapper.dart';
import 'package:book_store_client/features/profile/data/rest/service/rest_user_service.dart';

import '../../../../core/common/response_model.dart';
import '../../domain/command/update_user_command.dart';
import '../../domain/model/user_model.dart';

class RestUserUtil {
  final RestUserService _service;
  final RestUserMapper _mapper;

  new(this._service, this._mapper);

  Future<Result<UserModel>> getProfile() async {
    final response = await _service.getProfile();
    return response.map((model) => _mapper.fromUserResponse(model));
  }

  Future<Result<UserModel>> updateProfile(UpdateUserCommand command) async {
    final response = await _service.updateProfile(
      _mapper.toUserUpdateRequest(command),
    );
    return response.map((model) => _mapper.fromUserResponse(model));
  }

  Future<Result<UserModel>> updateProfilePhoto(UploadFileModel avatar) async {
    final response = await _service.updateProfilePhoto(avatar);
    return response.map((model) => _mapper.fromUserResponse(model));
  }
}
