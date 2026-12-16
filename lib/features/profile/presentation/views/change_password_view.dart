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
  final _confirmFieldKey = GlobalKey<FormFieldState<String>>();

  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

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
          messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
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
            child: Column(
              children: [
                TextFormField(
                  controller: _currentController,
                  obscureText: _obscureCurrent,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: AppValidators.requiredField,
                  decoration: InputDecoration(
                    labelText: ProfileStrings.currentPassword,
                    hintText: ProfileStrings.currentPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureCurrent
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscureCurrent = !_obscureCurrent),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _newController,
                  obscureText: _obscureNew,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: AppValidators.newPassword,
                  onChanged: (_) {
                    if (_confirmController.text.isNotEmpty) {
                      _confirmFieldKey.currentState?.validate();
                    }
                  },
                  decoration: InputDecoration(
                    labelText: ProfileStrings.newPassword,
                    hintText: ProfileStrings.newPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureNew ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscureNew = !_obscureNew),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: _confirmFieldKey,
                  controller: _confirmController,
                  obscureText: _obscureConfirm,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) =>
                      AppValidators.confirmPassword(_newController.text)(value),
                  decoration: InputDecoration(
                    labelText: ProfileStrings.confirmPassword,
                    hintText: ProfileStrings.confirmPassword,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                    ),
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
                        final isLoading = state.changeState.isLoading;
                        return SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: isFilled && !isLoading ? _submit : null,
                            child: isLoading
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
