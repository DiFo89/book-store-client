import 'package:book_store_client/core/widget/panel_error_widget.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_event.dart';
import 'package:book_store_client/features/profile/presentation/bloc/profile_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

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

  @override
  void initState() {
    _loginController = TextEditingController();
    _passwordController = TextEditingController();
    _firstNameController = TextEditingController();
    _secondNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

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
      child: Form(
        key: _formKey,
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /*BlocBuilder<ProfileBloc, ProfileState>(builder:(context, state) {
                return 
              },),*/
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
                    return 'Неверный формат email';
                  }
                  if (value.length > 254) {
                    return 'Email слишком длинный';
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
                      text: context.localization.registrationButtonTitle,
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
    );
  }
}
