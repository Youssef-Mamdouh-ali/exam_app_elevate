import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/constants/app_strings/auth_strings.dart';
import 'package:exam_app_elevate/core/constants/app_strings/profile_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/core/utils/app_validators.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/edit_profile_cubit.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/edit_profile_event.dart';
import 'package:exam_app_elevate/features/profile/presentation/cubit/edit_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EditProfileCubit>()..doEvent(LoadProfileEvent()),
      child: const _EditProfileContent(),
    );
  }
}

class _EditProfileContent extends StatelessWidget {
  const _EditProfileContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      buildWhen: (previous, current) =>
          previous.profileState != current.profileState,
      builder: (context, state) {
        if (state.profileState.data != null) {
          return _EditProfileForm(user: state.profileState.data!);
        }

        final errorMessage = state.profileState.errMsg;

        return Scaffold(
          appBar: AppBar(title: const Text(ProfileStrings.editProfile)),
          body: Center(
            child: errorMessage == null
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(errorMessage),
                      TextButton(
                        onPressed: () {
                          context.read<EditProfileCubit>().doEvent(
                            LoadProfileEvent(),
                          );
                        },
                        child: const Text(ProfileStrings.retry),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _EditProfileForm extends StatefulWidget {
  final UserEntity user;

  const _EditProfileForm({required this.user});

  @override
  State<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<_EditProfileForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _userNameController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();

    _userNameController = TextEditingController(
      text: widget.user.username ?? '',
    );

    _firstNameController = TextEditingController(
      text: widget.user.firstName ?? '',
    );

    _lastNameController = TextEditingController(
      text: widget.user.lastName ?? '',
    );

    _emailController = TextEditingController(text: widget.user.email ?? '');

    _phoneController = TextEditingController(text: widget.user.phone ?? '');
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();

    super.dispose();
  }

  void _onChanged(String value) {
    context.read<EditProfileCubit>().doEvent(
      ProfileFieldsChangedEvent(
        UserEntity(
          id: widget.user.id,
          username: _userNameController.text,
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          role: widget.user.role,
          isVerified: widget.user.isVerified,
          createdAt: widget.user.createdAt,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditProfileCubit, EditProfileState>(
      listenWhen: (previous, current) =>
          previous.updateState.isLoading && !current.updateState.isLoading,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                state.updateState.errMsg ?? ProfileStrings.profileUpdated,
              ),
            ),
          );
      },
      child: Scaffold(
        appBar: AppBar(title: const Text(ProfileStrings.editProfile)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: _userNameController,
                  onChanged: _onChanged,
                  validator: AppValidators.validateUsername,
                  decoration: const InputDecoration(
                    labelText: AuthStrings.userName,
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _firstNameController,
                        onChanged: _onChanged,
                        validator: AppValidators.validateName,
                        decoration: const InputDecoration(
                          labelText: AuthStrings.firstName,
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: TextFormField(
                        controller: _lastNameController,
                        onChanged: _onChanged,
                        validator: AppValidators.validateName,
                        decoration: const InputDecoration(
                          labelText: AuthStrings.lastName,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _emailController,
                  onChanged: _onChanged,
                  validator: AppValidators.email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: AppStrings.email,
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  initialValue: ProfileStrings.passwordMask,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: AppStrings.password,
                    suffixIcon: TextButton(
                      onPressed: () {
                        context.push(AppRoutes.changePassword);
                      },
                      child: const Text(ProfileStrings.change),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _phoneController,
                  onChanged: _onChanged,
                  validator: AppValidators.validatePhoneNumber,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: AuthStrings.phoneNumber,
                  ),
                ),

                const SizedBox(height: 32),

                BlocBuilder<EditProfileCubit, EditProfileState>(
                  builder: (context, state) {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed:
                            state.hasChanges && !state.updateState.isLoading
                            ? () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<EditProfileCubit>().doEvent(
                                    SubmitProfileEvent(),
                                  );
                                }
                              }
                            : null,
                        child: state.updateState.isLoading
                            ? const CircularProgressIndicator()
                            : const Text(ProfileStrings.update),
                      ),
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
