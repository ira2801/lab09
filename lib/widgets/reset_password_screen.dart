import 'package:flutter/material.dart';
import 'signup_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email);
  }

  void _sendReset() {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      _showMsg("Помилка", "Поле email не може бути пустим");
      return;
    }

    if (!_isValidEmail(email)) {
      _showMsg("Помилка", "Введіть коректний email");
      return;
    }

    if (savedEmail != email) {
      _showMsg("Помилка", "Користувача з таким email не існує");
      return;
    }

    _showMsg("Готово", "Інструкції з відновлення пароля надіслано на ваш email!");
  }

  void _showMsg(String title, String msg) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Скидання пароля")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Введіть ваш email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _sendReset,
              child: const Text("Надіслати"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Назад"),
            ),
          ],
        ),
      ),
    );
  }
}
