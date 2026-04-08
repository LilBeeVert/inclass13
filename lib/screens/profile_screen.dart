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

  void logout() async {
    await _authService.signOut();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Logged out successfully")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthenticationScreen()),
    );
  }

  void changePassword() async {
    String? result =
        await _authService.changePassword(_passwordController.text);

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password updated!")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final isVerified = user?.emailVerified ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // USER CARD
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 25,
                  child: Icon(Icons.person),
                ),
                title: Text(
                  user?.email ?? "No user",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Logged in user"),
              ),
            ),

            const SizedBox(height: 10),

            // EMAIL VERIFICATION STATUS
            Row(
              children: [
                Icon(
                  isVerified ? Icons.verified : Icons.warning,
                  color: isVerified ? Colors.green : Colors.orange,
                ),
                const SizedBox(width: 8),
                Text(
                  isVerified
                      ? "Email Verified"
                      : "Email Not Verified (Check inbox)",
                ),
              ],
            ),

            const SizedBox(height: 30),

            // PASSWORD FIELD
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(labelText: "New Password"),
            ),

            const SizedBox(height: 15),

            // CHANGE PASSWORD
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: changePassword,
                child: const Text("Change Password"),
              ),
            ),

            const SizedBox(height: 10),

            // LOGOUT
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: logout,
                child: const Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
