import 'package:book_store_client/features/profile/domain/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {}

class ProfileStateInitial extends ProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileStateData extends ProfileState {
  final UserModel? profile;

  new({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileStateLoading extends ProfileStateData {
  new({super.profile});

  @override
  List<Object?> get props => [];
}

class ProfileStateError extends ProfileStateData {
  final String message;

  new({required this.message, super.profile});

  @override
  List<Object?> get props => [message];
}

class ProfileStateLoaded extends ProfileStateData {
  new({required UserModel profile}) : super(profile: profile);

  @override
  List<Object?> get props => [profile];
}
