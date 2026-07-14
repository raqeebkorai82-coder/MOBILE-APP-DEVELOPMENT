import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../models/app_enums.dart';
import '../models/user_model.dart';
import '../utils/validators.dart';
import '../widgets/app_text_field.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const routeName = '/register';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  Gender? _gender;
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [
      _firstNameController,
      _lastNameController,
      _emailController,
      _passwordController,
      _confirmPasswordController,
    ]) {
      controller.addListener(_validateForm);
    }
  }

  void _validateForm() {
    final isValid =
        Validators.requiredField(_firstNameController.text, 'First name') ==
                null &&
            Validators.requiredField(_lastNameController.text, 'Last name') ==
                null &&
            Validators.email(_emailController.text) == null &&
            Validators.password(_passwordController.text) == null &&
            Validators.confirmPassword(
                  _confirmPasswordController.text,
                  _passwordController.text,
                ) ==
                null &&
            _gender != null;
    if (isValid != _isValid) {
      setState(() => _isValid = isValid);
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate() || _gender == null) return;
    final auth = context.read<AuthController>();
    await auth.register(
      AppUser(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        email: _emailController.text.trim(),
        gender: _gender!,
      ),
      _passwordController.text,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration successful. Please login.')),
    );
    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading =
        context.watch<AuthController>().status == AuthStateStatus.loading;
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _firstNameController,
                  label: 'First Name',
                  validator: (value) =>
                      Validators.requiredField(value, 'First name'),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _lastNameController,
                  label: 'Last Name',
                  validator: (value) =>
                      Validators.requiredField(value, 'Last name'),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<Gender>(
                  initialValue: _gender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: Gender.values
                      .map(
                        (gender) => DropdownMenuItem(
                          value: gender,
                          child: Text(
                            gender.name[0].toUpperCase() +
                                gender.name.substring(1),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => _gender = value);
                    _validateForm();
                  },
                  validator: (value) =>
                      value == null ? 'Gender is required' : null,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _passwordController,
                  label: 'Password',
                  obscureText: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _confirmPasswordController,
                  label: 'Confirm Password',
                  obscureText: true,
                  validator: (value) => Validators.confirmPassword(
                    value,
                    _passwordController.text,
                  ),
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: _isValid && !isLoading ? _register : null,
                  child: Text(isLoading ? 'Creating Account...' : 'Register'),
                ),
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    LoginScreen.routeName,
                  ),
                  child: const Text('Already have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
