import 'package:flutter/material.dart';
import 'package:moonlinks/elements/gradient.dart';
import 'package:moonlinks/functions/secure_storage.dart';
import 'pages/profile/logged.dart';
import './pages/auth/login_signup.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});
  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? token;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final storedToken = await readToken();
    setState(() {
      token = storedToken;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RadialBackground(
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : (token != null && token!.isNotEmpty ? Logged() : NotLogged()),
      ),
    );
  }
}
