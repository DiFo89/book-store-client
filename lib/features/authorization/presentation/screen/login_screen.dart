import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/widget/default_check_box_widget.dart';
import 'package:book_store_client/core/widget/default_text_field_widget.dart';
import 'package:book_store_client/core/widget/primary_button_widget.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_event.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_state.dart';
import 'package:book_store_client/features/authorization/presentation/screen/registration_screen.dart';
import 'package:book_store_client/core/widget/panel_error_widget.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_bloc.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_event.dart';
import 'package:book_store_client/features/credentials/presentation/bloc/credentials_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  static String subRouteName = 'login_screen';
  static String routeName = '/$subRouteName';
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _loginController;
  late final TextEditingController _passwordController;
  late final ValueNotifier<bool> _remember;
  late final ValueNotifier<bool> _hideObfuscating;

  @override
  void initState() {
    _loginController = TextEditingController();
    _passwordController = TextEditingController();
    _remember = ValueNotifier(false);
    _hideObfuscating = ValueNotifier(false);
    super.initState();
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    _remember.dispose();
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
        child: MultiBlocListener(
          listeners: [
            BlocListener<CredentialsBloc, CredentialsState>(
              listenWhen: (previous, current) {
                return current is CredentialsStateLoaded;
              },
              listener: (context, state) {
                final loadedState = state as CredentialsStateLoaded;
                if (loadedState.credentials == null) {
                  return;
                }
                _loginController.text = loadedState.credentials!.login;
                _passwordController.text = loadedState.credentials!.password;
                _remember.value = true;
              },
            ),
            BlocListener<AuthorizationBloc, AuthorizationState>(
              listenWhen: (previous, current) {
                return current is AuthorizationStateLogin;
              },
              listener: (context, state) {
                if (_remember.value) {
                  context.read<CredentialsBloc>().add(
                    CredentialsEventSet(
                      _loginController.text,
                      _passwordController.text,
                    ),
                  );
                } else {
                  context.read<CredentialsBloc>().add(CredentialsEventRemove());
                }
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
                      BoxShadow(
                        color: context.colors.baseShadow,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      autovalidateMode:
                          AutovalidateMode.onUserInteractionIfError,
                      key: _formKey,
                      child: IntrinsicWidth(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Text(
                                context.localization.loginTitle,
                                style: context.textStyles.authorizationTitle,
                              ),
                            ),
                            gapH8,
                            Center(
                              child: Text(
                                context.localization.loginSubtitle,
                                style: context.textStyles.authorizationSutitle,
                              ),
                            ),

                            gapH16,
                            TextFieldWidget(
                              width: 300,
                              controller: _loginController,
                              keyboardType: TextInputType.text,
                              isValid: true,
                              placeholder: context.localization.loginHint,
                            ),

                            gapH8,
                            ValueListenableBuilder(
                              valueListenable: _hideObfuscating,
                              builder: (context, value, child) {
                                return TextFieldWidget(
                                  width: 300,
                                  controller: _passwordController,
                                  keyboardType: TextInputType.text,
                                  placeholder:
                                      context.localization.passwordHint,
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
                            gapH8,
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ValueListenableBuilder(
                                  valueListenable: _remember,
                                  builder: (context, value, child) {
                                    return DefaultCheckBoxWidget(
                                      value: value,
                                      onCheck: (newValue) {
                                        _remember.value = newValue ?? false;
                                      },
                                    );
                                  },
                                ),
                                gapW8,
                                Text(
                                  context.localization.loginRememberAuth,
                                  style: context.textStyles.loginRemember,
                                ),
                              ],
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
                                        text: context.localization.loginButton,
                                        isLoading:
                                            state is AuthorizationStateLoading,
                                        textStyle: context
                                            .textStyles
                                            .activePrimaryButton,
                                        onPressed: () async {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            context
                                                .read<AuthorizationBloc>()
                                                .add(
                                                  AuthorizationEventLogin(
                                                    login:
                                                        _loginController.text,
                                                    password:
                                                        _passwordController
                                                            .text,
                                                  ),
                                                );
                                          }
                                        },
                                      );
                                    },
                                  ),
                            ),

                            gapH16,

                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: context.localization.registrationText,
                                    style: context.textStyles.registrationText,
                                  ),
                                  TextSpan(
                                    text: context.localization.registrationLink,
                                    style:
                                        context.textStyles.registrationLinkText,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () async {
                                        context.go(
                                          '${GoRouter.of(context).routerDelegate.currentConfiguration.fullPath}${RegistrationScreen.routeName}',
                                        );
                                      },
                                  ),
                                ],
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
      ),
    );
  }
}
