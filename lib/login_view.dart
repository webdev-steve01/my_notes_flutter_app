import 'package:dart_project/inheritance.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

enum PersonProperties { firstName, lastName, age }

void test() {
  print(PersonProperties.firstName);
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  void test() async {
    // print(person);
    // final woof = Dog(breed: "Husky");
    // print(woof.breed);
    // woof.run();
    // final result = await heavyFeature(5);
    // print(result);
    // final value = await  getName();
    // await for (final value in getName()) {
    //   print(value);
    // }
    // print("Stream finished working");

    // for (final value in getOneTwoThree()) {
    //   print(value);
    // }

    // final names = Pair("string", 4);
  }

  var poodle = Dog(breed: "Poodle");

  late final TextEditingController _email;
  late final TextEditingController _password;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController();
    _password = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _email.dispose();
    _password.dispose();
  }

  // WidgetsFlutterBinding
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"), backgroundColor: Colors.blue),
      body: Column(
        children: [
          TextField(
            controller: _email,
            enableSuggestions: false,
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(hintText: "Input email"),
          ),
          TextField(
            controller: _password,
            enableSuggestions: false,
            autocorrect: false,
            obscureText: true,
            decoration: InputDecoration(hintText: "Input password"),
          ),
          TextButton(
            onPressed: () async {
              final email = _email.text;
              final password = _password.text;
              try {
                final userCredentials = await FirebaseAuth.instance
                    .signInWithEmailAndPassword(
                      email: email,
                      password: password,
                    );
                print(userCredentials);
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil("/dashboard/", (route) => false);
              } on FirebaseAuthException catch (e) {
                if (e.code == "invalid-credential") {
                  print("Invalid email or password");
                } else {
                  print("Error logging in: $e");
                }
              } catch (e) {
                // print(e.runtimeType);
                print("Error performing action: $e");
              }
            },
            child: Text("Login"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil("/register/", (route) => false);
            },
            child: Text("Don't have an account? Register"),
          ),
        ],
      ),
    );
  }
}
