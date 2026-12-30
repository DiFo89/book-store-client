import 'dart:io';

import 'package:book_store_client/core/services/file_picker/domain/file_picker_repository.dart';
import 'package:book_store_client/core/services/file_picker/domain/upload_file_model.dart';
import 'package:book_store_client/core/widget/default_loader_widget.dart';
import 'package:book_store_client/core/widget/panel_error_widget.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_event.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/constants/style_constants.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../../../core/widget/default_text_field_widget.dart';
import '../../../../core/widget/primary_button_widget.dart';

class ProfileEditFormWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfileEditFormWidget> createState() => _ProfileEditFormWidgetState();
}

class _ProfileEditFormWidgetState extends State<ProfileEditFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _loginController;
  late final TextEditingController _passwordController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _secondNameController;
  late final TextEditingController _emailController;
  late final RegExp _emailRegex;

  late final ValueNotifier<UploadFileModel?> _newAvatar;

  @override
  void initState() {
    _loginController = TextEditingController();
    _passwordController = TextEditingController();
    _firstNameController = TextEditingController();
    _secondNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    _newAvatar = ValueNotifier(null);

    super.initState();
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _secondNameController.dispose();
    _newAvatar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return GetIt.I<ProfileBloc>()..add(ProfileEventFetch());
          },
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<ProfileBloc, ProfileState>(
            listenWhen: (previous, current) {
              return current is ProfileStateLoaded;
            },
            listener: (context, state) {
              final loadedState = state as ProfileStateLoaded;
              _firstNameController.text = loadedState.profile?.firstName ?? '';
              _secondNameController.text =
                  loadedState.profile?.secondName ?? '';
              _lastNameController.text = loadedState.profile?.lastName ?? '';
              _emailController.text = loadedState.profile?.email ?? '';

              _newAvatar.value = null;
            },
          ),
        ],
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 5,
                          color: context.colors.baseShadow,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () async {
                          final pickedAvatar =
                              await GetIt.I<FilePickerRepository>().pickFile();
                          _newAvatar.value = pickedAvatar;
                        },
                        child: BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            return ValueListenableBuilder(
                              valueListenable: _newAvatar,
                              builder: (context, value, child) {
                                final fit = BoxFit.cover;
                                final stub = Image.asset(
                                  'assets/images/avatar_stub.jpg',
                                  fit: fit,
                                );
                                if (value != null) {
                                  return Image.memory(value.bytes, fit: fit);
                                }
                                if (state is ProfileStateData) {
                                  if (state.profile?.avatarUrl == null) {
                                    return stub;
                                  }
                                  return Image.network(
                                    state.profile!.avatarUrl!,
                                    fit: fit,
                                  );
                                }

                                return stub;
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  gapH8,
                  ValueListenableBuilder(
                    valueListenable: _newAvatar,
                    builder: (context, value, child) {
                      return PrimaryButtonWidget(
                        text: context.localization.profileEditButton,
                        isLoading: value == null,
                        textStyle: value == null
                            ? context.textStyles.inactivePrimatyButton
                            : context.textStyles.activePrimaryButton,
                        onPressed: () async {
                          if (value == null) {
                            return;
                          }
                          context.read<ProfileBloc>().add(
                            ProfileEventUpdateAvatar(avatar: value),
                          );
                        },
                      );
                    },
                  ),
                  gapH16,
                  PrimaryButtonWidget(
                    text: context.localization.exitProfileButtonTitle,
                    textStyle: context.textStyles.activePrimaryButton,
                    onPressed: () async {
                      context.read<AuthorizationBloc>().add(
                        AuthorizationEventLogout(),
                      );
                    },
                  ),
                ],
              ),
            ),
            gapW16,
            Expanded(
              child: Form(
                key: _formKey,
                child: IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            if (state is! ProfileStateData ||
                                state.profile == null) {
                              return DefaultLoaderWidget();
                            }
                            return Text(
                              state.profile!.login,
                              style: context.textStyles.textField,
                            );
                          },
                        ),
                      ),
                      gapH16,
                      TextFieldWidget(
                        width: 300,
                        controller: _firstNameController,
                        keyboardType: TextInputType.text,
                        isValid: true,
                        placeholder: context.localization.firstNameHint,
                      ),
                      gapH16,
                      TextFieldWidget(
                        width: 300,
                        controller: _lastNameController,
                        keyboardType: TextInputType.text,
                        placeholder: context.localization.lastNameHint,
                        isValid: false,
                      ),
                      gapH16,
                      TextFieldWidget(
                        width: 300,
                        controller: _secondNameController,
                        keyboardType: TextInputType.text,
                        placeholder: context.localization.secondNameHint,
                        isValid: false,
                      ),
                      gapH16,
                      TextFieldWidget(
                        width: 300,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        isValid: true,
                        placeholder: context.localization.emailHint,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return null;
                          }
                          if (!_emailRegex.hasMatch(value)) {
                            return context.localization.emailValidationError;
                          }
                          if (value.length > 254) {
                            return context
                                .localization
                                .emailValiddationLongerError;
                          }
                          return null;
                        },
                      ),

                      gapH16,

                      BlocBuilder<ProfileBloc, ProfileState>(
                        builder: (context, state) {
                          if (state is! ProfileStateError) {
                            return SizedBox();
                          }
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: PanelErrorWidget(message: state.message),
                              ),
                              gapH16,
                            ],
                          );
                        },
                      ),

                      SizedBox(
                        width: 300,
                        child: BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            return PrimaryButtonWidget(
                              text: context.localization.profileEditButton,
                              isLoading: state is ProfileStateLoading,
                              textStyle: context.textStyles.activePrimaryButton,
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  context.read<ProfileBloc>().add(
                                    ProfileEventUpdate(
                                      firstName: _firstNameController.text,
                                      lastName: _lastNameController.text,
                                      secondName: _secondNameController.text,
                                      email: _emailController.text,
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
