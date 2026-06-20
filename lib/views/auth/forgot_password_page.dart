import 'package:flutter/material.dart';
import '../../services/firebase_service.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final emailCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Masukkan Email')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await FirebaseService().resetPassword(emailCtrl.text.trim());
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Link reset terkirim!')));
                Navigator.pop(context);
              },
              child: const Text('Send to email'),
            )
          ],
        ),
      ),
    );
  }
}