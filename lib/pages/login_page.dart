import 'package:material_ui/material_ui.dart';
import '../services/feed_service.dart';
import 'feed_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _handleCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _service = FeedService();

  void _handleLogin() {
    _service.login(_handleCtrl.text, _passCtrl.text);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const FeedPage()),
    );
  }

  @override
  void dispose() {
    _handleCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _handleCtrl,
              decoration: const InputDecoration(
                labelText: 'Username',
                hintText: 'Enter your username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _handleLogin,
                child: const Text('Login'),
              ),
            )
          ]
        )
      )
    );
  }
}