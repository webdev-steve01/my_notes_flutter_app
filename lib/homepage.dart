import 'package:dart_project/firebase_options.dart';
import 'package:dart_project/login_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ),
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.done:
            // final user = FirebaseAuth.instance.currentUser;
            // print(user);
            // if (user?.emailVerified ?? false) {
            //   return const Text("Verified!");
            // } else {
            //   return const VerifyEmailView();
            //   // print("Please verify your email");
            //   // Navigator.of(context).push(
            //   //   MaterialPageRoute(
            //   //     builder: (context) => const
            //   //   ),
            //   // );
            // }
            // return Text("Done");
            return const LoginView();
          default:
            return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
