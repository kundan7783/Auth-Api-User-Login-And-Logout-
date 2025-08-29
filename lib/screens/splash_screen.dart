import 'package:auth_sign_log_api/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),() {
      Provider.of<AuthProvider>(context,listen: false).checkApplicationUserLoginAndLogout(context);
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(child: CircleAvatar(radius: 70,backgroundColor: Colors.blue,)),
            CircularProgressIndicator(),
            SizedBox(height: 30,)
          ],
        ),
      ),
    );
  }
}
