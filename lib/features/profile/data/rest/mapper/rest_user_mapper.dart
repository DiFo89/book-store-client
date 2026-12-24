import 'package:book_store_client/features/profile/data/rest/model/rest_user_model.dart';
import 'package:book_store_client/features/profile/data/rest/request/rest_update_user_request.dart';
import 'package:book_store_client/features/profile/domain/command/update_user_command.dart';
import 'package:book_store_client/features/profile/domain/model/user_model.dart';

class RestUserMapper {
  UserModel fromUserResponse(RestUserModel model) {
    return UserModel(
      id: model.id,
      firstName: model.firstName,
      lastName: model.lastName,
      secondName: model.secondName,
      email: model.email,
      login: model.login,
      avatarUrl: model.avatarUrl,
    );
  }

  RestUpdateUserRequest toUserUpdateRequest(UpdateUserCommand command) {
    return RestUpdateUserRequest(
      firstName: command.firstName,
      lastName: command.lastName,
      secondName: command.secondName,
      email: command.email,
    );
  }
}
