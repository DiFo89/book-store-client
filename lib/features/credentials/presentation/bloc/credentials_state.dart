import 'package:book_store_client/features/credentials/domain/model/credentials_model.dart';
import 'package:equatable/equatable.dart';

abstract class CredentialsState extends Equatable {}

class CredentialsStateInitial extends CredentialsState {
  @override
  List<Object?> get props => [];
}

class CredentialsStateLoding extends CredentialsState {
  @override
  List<Object?> get props => [];
}

class CredentialsStateError extends CredentialsState {
  final String message;

  new({required this.message});

  @override
  List<Object?> get props => [];
}

class CredentialsStateLoaded extends CredentialsState {
  final CredentialsModel? credentials;

  new({required this.credentials});

  @override
  List<Object?> get props => [];
}
