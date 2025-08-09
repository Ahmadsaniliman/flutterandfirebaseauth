import 'package:flutire/Provider/auth_state_provider.dart';
import 'package:flutire/Screen/home.dart';
import 'package:flutire/Screen/register.dart';
import 'package:flutire/Util/loading.dart';
import 'package:flutire/Util/util.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool hidePassword = true;

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 140),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(
                Icons.lock,
                size: 100,
              ),
              const SizedBox(height: 100),
              TextFormField(
                validator: (value) => Vaidator().emailValidator(value!),
                controller: emailController,
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                  label: const Text('Email'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              TextFormField(
                validator: (value) => Vaidator().passwordValidator(value!),
                controller: passwordController,
                obscureText: hidePassword,
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                  label: const Text('password'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ref.read(authStateProvider.notifier).login(
                        emailController.text.trim(),
                        passwordController.text.trim());
                    if (authState.errorMess != null) {
                      modalLoading(context, authState.errorMess!);
                    }
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ),
                    );
                  }
                },
                child: const Text('Login'),
              ),
              //
              InkWell(
                onTap: () {
                  ref.read(authStateProvider.notifier).logInWithGoogle();
                },
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(),
                  ),
                  child: const Icon(Icons.login),
                ),
              ),
              const SizedBox(height: 10),
              const Text('Sign in with google'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Alreday have an account'),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    child: const Text('Register'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
