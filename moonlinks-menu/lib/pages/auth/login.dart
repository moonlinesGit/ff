import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonlinks/api/auth_service.dart';
import 'package:moonlinks/functions/device_info_plus.dart';
import 'package:moonlinks/functions/secure_storage.dart';
import 'package:moonlinks/main.dart';
import '../../style/style.dart';
import '../../elements/input.dart';
import '../../elements/button.dart';

class Login extends ConsumerStatefulWidget {
  const Login({super.key});
  @override
  ConsumerState<Login> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> {
  final authService = AuthService();
  final formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void logIn() async {
    try {
      if (formKey.currentState!.validate()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Checking inputs...')),
        );
        final response =
            await authService.login(email.text, password.text, deviceName);

        if (response != null && response['message'] == 'user logged in') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login successful!')),
          );
          final token = response['token'];
          await addToken(token);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Main()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response['message'] ?? 'Login failed')),
          );
        }
      }
    } catch (e) {
      throw Exception('error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(
        "LOG INTO YOUR ACCOUNT",
        style: appTextStyle(
          fontSize: 15,
          color: const Color.fromARGB(255, 168, 168, 168),
          fontWeight: FontWeight.bold,
        ),
      ),
      Form(
          key: formKey,
          child: Column(
            children: [
              CustomInput(
                  label: "EMAIL",
                  readOnly: false,
                  type: InputType.email,
                  controller: email),
              CustomInput(
                  label: "PASSWORD",
                  readOnly: false,
                  type: InputType.password,
                  controller: password),
              CustomButton(function: logIn, name: "LOG IN")
            ],
          ))
    ]);
  }
}
