import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Super.key});

  @override
  state<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState wxtends
  State<LoginScreen>{
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;
  bool _isLoading = false;

  void _Login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const: SnackBar(
          content: Text('please enter both email and password')
          backgroundcolor: Colours.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    if (mounted){
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContent content){
    return Scaffold(
      body: Container(
        decoratiob: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:[Color(0xFF0A1628),Color(0xFF1A2A4A)], 
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: column(
              crossAxisAlignment: CrossAlignment.start,
              xhildren: [
                
              ]
            ),
          ),
        ),
      ),
    ),
  }
  }