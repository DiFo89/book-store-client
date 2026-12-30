import 'package:book_store_client/core/common/response_model.dart';
import 'package:book_store_client/core/config/constants/url_store.dart';
import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/core/utils/dio_utils.dart';
import 'package:book_store_client/features/profile/data/rest/model/rest_user_model.dart';
import 'package:book_store_client/features/profile/data/rest/request/rest_update_user_request.dart';
import 'package:dio/dio.dart';

class RestUserService {
  final Dio _dio;

  new(this._dio);

  Future<Result<RestUserModel>> getProfile() async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.get(UrlStore.user);
      return Result.success(RestUserModel.fromJson(response.data));
    });
  }

  Future<Result<RestUserModel>> updateProfile(
    RestUpdateUserRequest request,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final response = await _dio.patch(UrlStore.user, data: request.toJson);
      return Result.success(RestUserModel.fromJson(response.data));
    });
  }

  Future<Result<RestUserModel>> updateProfilePhoto(
    UploadFileModel avatar,
  ) async {
    return await DioUtils.catchErrorsAtRequest(() async {
      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(
          avatar.bytes,
          filename: avatar.fileName,
          contentType: avatar.mimeType != null
              ? DioMediaType.parse(avatar.mimeType!)
              : null,
        ),
      });
      final response = await _dio.post(UrlStore.userAvatar, data: formData);
      return Result.success(RestUserModel.fromJson(response.data));
    });
  }
}
