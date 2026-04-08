import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'authentication_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _authService = AuthService();
  final _passwordController = TextEditingController();
  String message = "";

  void logout() async {
    await _authService.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthenticationScreen()),
    );
  }

  void changePassword() async {
    String? result =
        await _authService.changePassword(_passwordController.text);

    if (result == null) {
      setState(() => message = "Password updated!");
    } else {
      setState(() => message = result!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Email: ${user?.email ?? 'No user'}"),
            const SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              decoration:
                  const InputDecoration(labelText: "New Password"),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: changePassword,
              child: const Text("Change Password"),
            ),
            ElevatedButton(
              onPressed: logout,
              child: const Text("Logout"),
            ),
            Text(message, style: const TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
