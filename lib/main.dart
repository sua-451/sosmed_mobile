import 'package:material_ui/material_ui.dart';
import 'pages/feed_page.dart';
import 'pages/login_page.dart';
import 'services/feed_service.dart';

void main() {
  final loggedIn = FeedService().isLoggedIn();
  runApp(MyApp(isLoggedIn: loggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue
      ),
      home: isLoggedIn ? const FeedPage() : const LoginPage(),
    );
  }
}
