import 'package:agriculture_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'signup_page.dart';
import '../user_data.dart'; // make sure user_data.dart exists

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      User? matchedUser;
      try {
        matchedUser = registeredUsers.firstWhere(
              (user) =>
          user.email == _emailController.text &&
              user.password == _passwordController.text,
        );
      } catch (e) {
        matchedUser = null;
      }

      if (matchedUser != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('লগইন সফল হয়েছে!')),
        );

        // ✅ Instead of pop, go to HomeScreen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ভুল ইমেল বা পাসওয়ার্ড!')),
        );
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('লগইন')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'ইমেল',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                value == null || !value.contains('@') ? 'একটি বৈধ ইমেল লিখুন' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'পাসওয়ার্ড',
                  prefixIcon: Icon(Icons.lock),
                ),
                obscureText: true,
                validator: (value) =>
                value == null || value.length < 6 ? 'পাসওয়ার্ড ৬ অক্ষরের বেশি হতে হবে' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _login,
                child: const Text('লগইন'),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                child: const Text(
                  "কোনো অ্যাকাউন্ট নেই? সাইনআপ করুন",
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
