import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/widget/default_text_field_widget.dart';
import 'package:book_store_client/core/widget/primary_button_widget.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_state.dart';
import 'package:book_store_client/core/widget/panel_error_widget.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_bloc.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegistrationScreen extends StatefulWidget {
  static String subRouteName = 'registration_screen';
  static String routeName = '/$subRouteName';

  const new({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _loginController;
  late final TextEditingController _passwordController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _secondNameController;
  late final TextEditingController _emailController;
  late final ValueNotifier<bool> _hideObfuscating;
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

    _hideObfuscating = ValueNotifier(true);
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
    _hideObfuscating.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.scaffoldBackground,
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) {
              return GetIt.I<AuthorizationBloc>();
            },
          ),
          BlocProvider(
            create: (context) {
              return GetIt.I<CredentialsBloc>()..add(CredentialsEventFetch());
            },
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 900, minWidth: 400),
              child: Container(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: context.colors.authorizationPanelBackground,
                  boxShadow: [
                    BoxShadow(color: context.colors.baseShadow, blurRadius: 5),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: IntrinsicWidth(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Stack(
                            children: [
                              Center(
                                child: Text(
                                  context.localization.registrationTitle,
                                  style: context.textStyles.authorizationTitle,
                                ),
                              ),
                              if (context.canPop())
                                IconButton(
                                  onPressed: () {
                                    context.pop();
                                  },
                                  constraints: const BoxConstraints(),
                                  padding: const EdgeInsets.all(4),
                                  style: const ButtonStyle(
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: context.colors.textFieldSuffixIcon,
                                    size: 22,
                                  ),
                                ),
                            ],
                          ),
                          gapH8,
                          Center(
                            child: Text(
                              context.localization.registrationSubtitle,
                              style: context.textStyles.authorizationSutitle,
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
                                return 'Неверный формат email';
                              }
                              if (value.length > 254) {
                                return 'Email слишком длинный';
                              }
                              return null;
                            },
                          ),

                          gapH16,
                          TextFieldWidget(
                            width: 300,
                            controller: _loginController,
                            keyboardType: TextInputType.text,
                            isValid: true,
                            placeholder: context.localization.loginHint,
                          ),

                          gapH16,
                          ValueListenableBuilder(
                            valueListenable: _hideObfuscating,
                            builder: (context, value, child) {
                              return TextFieldWidget(
                                width: 300,
                                controller: _passwordController,
                                keyboardType: TextInputType.text,
                                placeholder: context.localization.passwordHint,
                                obfuscating: value,
                                suffix: IconButton(
                                  onPressed: () {
                                    _hideObfuscating.value =
                                        !_hideObfuscating.value;
                                  },
                                  constraints: const BoxConstraints(),
                                  padding: const EdgeInsets.all(6),
                                  style: const ButtonStyle(
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  icon: Icon(
                                    value
                                        ? Icons.remove_red_eye_rounded
                                        : Icons.remove_red_eye_outlined,
                                    color: context.colors.textFieldSuffixIcon,
                                  ),
                                ),
                                isValid: true,
                              );
                            },
                          ),

                          gapH16,

                          BlocBuilder<AuthorizationBloc, AuthorizationState>(
                            builder: (context, state) {
                              if (state is! AuthorizationStateError) {
                                return SizedBox();
                              }
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: double.infinity,
                                    child: PanelErrorWidget(
                                      message: state.message,
                                    ),
                                  ),
                                  gapH16,
                                ],
                              );
                            },
                          ),

                          SizedBox(
                            width: 300,
                            child:
                                BlocBuilder<
                                  AuthorizationBloc,
                                  AuthorizationState
                                >(
                                  builder: (context, state) {
                                    return PrimaryButtonWidget(
                                      text: context
                                          .localization
                                          .registrationButtonTitle,
                                      isLoading:
                                          state is AuthorizationStateLoading,
                                      textStyle: context
                                          .textStyles
                                          .activePrimaryButton,
                                      onPressed: () async {
                                        if (_formKey.currentState!.validate()) {
                                          context.read<AuthorizationBloc>().add(
                                            AuthorizationEventRegistration(
                                              login: _loginController.text,
                                              password:
                                                  _passwordController.text,
                                              firstName:
                                                  _firstNameController.text,
                                              lastName:
                                                  _lastNameController.text,
                                              secondName:
                                                  _secondNameController.text,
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
