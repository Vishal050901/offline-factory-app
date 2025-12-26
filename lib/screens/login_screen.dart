import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  String role = 'operator';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: role,
              items: const [
                DropdownMenuItem(value: 'operator', child: Text("Operator")),
                DropdownMenuItem(value: 'supervisor', child: Text("Supervisor")),
              ],
              onChanged: (value) {
                setState(() => role = value!);
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Provider.of<AuthProvider>(context, listen: false)
                    .login(emailController.text, role);
              },
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}
