import 'package:flutter/material.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  
  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final GlobalKey<FormState> _formKey;

  late bool _isLoading;
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _emailController.text = 'Текст';
    _passwordController = TextEditingController();
    _formKey = GlobalKey();
    _isLoading = false;
    _isObscured = true;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Handle form submission logic here
    }

    _emailController.clear();
    _passwordController.clear();


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Log In', style: TextStyle(fontSize: 24)),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: TextFormField(
                        validator: (value) => value == null || value.isEmpty ? 'Please enter your email' : null,
                        onSaved: (newValue) {},
                        decoration: InputDecoration(
                          labelText: 'Email',
                        ),
                        controller: _emailController,
                      ),
                    ),
                    ElevatedButton(onPressed: _submitForm, child: const Text('Submit')),
                  ],
                ),
              )
            ],
          ),
      ),
    );
  }
}