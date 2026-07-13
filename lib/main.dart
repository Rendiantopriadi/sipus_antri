import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'views/login_page.dart';
import 'views/home_page.dart';
import 'providers/doctor_provider.dart';
import 'utils/shared_pref_helper.dart';

import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  final isLogin = await SharedPrefHelper.getLogin();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => DoctorProvider())],
      child: MyApp(isLogin: isLogin),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLogin;

  const MyApp({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIPus Antri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: isLogin ? const HomePage() : const LoginPage(),
    );
  }
}
