import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings/profile_strings.dart';
import 'package:exam_app_elevate/core/utils/app_validators.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/change_password_cubit.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/change_password_event.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/change_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePasswordCubit>(),
      child: const _ChangePasswordContent(),
    );
  }
}

class _ChangePasswordContent extends StatefulWidget {
  const _ChangePasswordContent();

  @override
  State<_ChangePasswordContent> createState() => _ChangePasswordContentState();
}

class _ChangePasswordContentState extends State<_ChangePasswordContent> {
  final _formKey = GlobalKey<FormState>();

  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();

    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<ChangePasswordCubit>().doEvent(
      SubmitChangePasswordEvent(
        ChangePasswordParams(
          currentPassword: _currentController.text,
          newPassword: _newController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordCubit, ChangePasswordState>(
      listenWhen: (previous, current) =>
          previous.changeState.isLoading && !current.changeState.isLoading,
      listener: (context, state) {
        final errorMessage = state.changeState.errMsg;

        final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();

        if (errorMessage != null) {
          if (errorMessage != ChangePasswordParams.invalidPassword) {
            messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
          }

          return;
        }

        messenger.showSnackBar(
          const SnackBar(content: Text(ProfileStrings.passwordUpdated)),
        );

        context.pop();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text(ProfileStrings.resetPassword)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                  builder: (context, state) {
                    final errorMessage = state.changeState.errMsg;

                    return TextFormField(
                      controller: _currentController,
                      obscureText: true,
                      onChanged: (_) {
                        context.read<ChangePasswordCubit>().doEvent(
                          CurrentPasswordEditedEvent(),
                        );
                      },
                      decoration: InputDecoration(
                        labelText: ProfileStrings.currentPassword,
                        hintText: ProfileStrings.currentPassword,
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: const OutlineInputBorder(),
                        errorText:
                            errorMessage == ChangePasswordParams.invalidPassword
                            ? errorMessage
                            : null,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _newController,
                  obscureText: true,
                  validator: AppValidators.password,
                  decoration: const InputDecoration(
                    labelText: ProfileStrings.newPassword,
                    hintText: ProfileStrings.newPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _confirmController,
                  obscureText: true,
                  validator: (value) =>
                      AppValidators.confirmPassword(_newController.text)(value),
                  decoration: const InputDecoration(
                    labelText: ProfileStrings.confirmPassword,
                    hintText: ProfileStrings.confirmPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 40),

                ListenableBuilder(
                  listenable: Listenable.merge([
                    _currentController,
                    _newController,
                    _confirmController,
                  ]),
                  builder: (context, _) {
                    final isFilled =
                        _currentController.text.isNotEmpty &&
                        _newController.text.isNotEmpty &&
                        _confirmController.text.isNotEmpty;

                    return BlocBuilder<
                      ChangePasswordCubit,
                      ChangePasswordState
                    >(
                      builder: (context, state) {
                        return SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: isFilled && !state.changeState.isLoading
                                ? _submit
                                : null,
                            child: state.changeState.isLoading
                                ? const CircularProgressIndicator()
                                : const Text(ProfileStrings.update),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
