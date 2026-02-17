import 'package:flutter/material.dart';
import '../../style/style.dart';
import '../../elements/input.dart';
import '../../elements/button.dart';
import '../../elements/terms_check.dart';
import '../../api/auth_service.dart';
import './otp_verification.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final authService = AuthService();
  final formKey = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool acceptedTerms = false;
  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<dynamic> registerTap() async {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registering...')),
      );
    }
    if (!acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You must accept terms and conditions")),
      );
      return;
    }
    try {
      final data = await authService.register(
          true, name.text, email.text, password.text);
      if (data != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpVerification(
              verificationId: data['verificationId'],
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(
        "SIGN UP FOR A NEW ACCOUNT",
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
                  label: "NAME",
                  readOnly: false,
                  type: InputType.text,
                  controller: name),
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
              TermsCheckbox(
                value: acceptedTerms,
                onChanged: (val) {
                  setState(() {
                    acceptedTerms = val ?? false;
                  });
                },
              ),
              CustomButton(function: registerTap, name: "REGISTER")
            ],
          ))
    ]);
  }
}
