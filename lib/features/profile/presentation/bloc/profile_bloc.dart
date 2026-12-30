import 'package:book_store_client/features/profile/domain/model/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:book_store_client/features/profile/domain/command/update_user_command.dart';
import 'package:book_store_client/features/profile/domain/use_case/profile_use_case.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_event.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileUseCase _useCase;

  new(this._useCase) : super(ProfileStateInitial()) {
    on<ProfileEventFetch>(_onProfileEventFetch);
    on<ProfileEventUpdate>(_onProfileEventUpdate);
    on<ProfileEventUpdateAvatar>(_onProfileEventUpdateAvatar);
  }

  Future<void> _onProfileEventFetch(
    ProfileEventFetch event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileStateLoading());
    final response = await _useCase.getProfile();
    response.when(
      success: (data) {
        emit(ProfileStateLoaded(profile: data));
      },
      failure: (error) {
        emit(ProfileStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onProfileEventUpdate(
    ProfileEventUpdate event,
    Emitter<ProfileState> emit,
  ) async {
    final UserModel? prevState = state is ProfileStateData
        ? (state as ProfileStateData).profile
        : null;
    emit(ProfileStateLoading(profile: prevState));
    final response = await _useCase.updateProfile(
      UpdateUserCommand(
        firstName: event.firstName,
        lastName: event.lastName,
        secondName: event.secondName,
        email: event.email,
      ),
    );
    response.when(
      success: (data) {
        emit(ProfileStateLoaded(profile: data));
      },
      failure: (error) {
        emit(ProfileStateError(message: error.displayMessage));
      },
    );
  }

  Future<void> _onProfileEventUpdateAvatar(
    ProfileEventUpdateAvatar event,
    Emitter<ProfileState> emit,
  ) async {
    final UserModel? prevState = state is ProfileStateData
        ? (state as ProfileStateData).profile
        : null;
    emit(ProfileStateLoading(profile: prevState));
    final response = await _useCase.updateProfilePhoto(event.avatar);
    response.when(
      success: (data) {
        emit(ProfileStateLoaded(profile: data));
      },
      failure: (error) {
        emit(ProfileStateError(message: error.displayMessage));
      },
    );
  }
}
