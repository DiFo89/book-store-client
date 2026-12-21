import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:equatable/equatable.dart';

abstract class AuthorizationState extends Equatable {}

class AuthorizationStateInitial extends AuthorizationState {
  @override
  List<Object?> get props => [];
}

class AuthorizationStateLoading extends AuthorizationState {
  @override
  List<Object?> get props => [];
}

class AuthorizationStateError extends AuthorizationState {
  final String message;

  AuthorizationStateError({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthorizationStateLogin extends AuthorizationState {
  final AuthorizationModel authorization;

  AuthorizationStateLogin({required this.authorization});
  @override
  List<Object?> get props => [authorization];
}

class AuthorizationStateLogout extends AuthorizationState {
  AuthorizationStateLogout();
  @override
  List<Object?> get props => [];
}
