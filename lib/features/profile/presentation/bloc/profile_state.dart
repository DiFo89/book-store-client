import 'package:book_store_client/features/profile/domain/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {}

class ProfileStateInitial extends ProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileStateLoading extends ProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileStateError extends ProfileState {
  final String message;

  new({required this.message});

  @override
  List<Object?> get props => [message];
}

class ProfileStateLoaded extends ProfileState {
  final UserModel profile;

  new(this.profile);

  @override
  List<Object?> get props => [profile];
}
