import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../main.dart';
import '../widgets/app_logo.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 101, 155, 106),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const AppLogo(size: 50),

            const SizedBox(height: 20),

            const Text(
              "Welcome to Gramseva+",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const GramSevaApp()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Login"),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: const Text("Login with Google"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () async {
                final googleUser = await GoogleSignIn().signIn();
                if (googleUser == null) return;

                final googleAuth = await googleUser.authentication;

                final credential = GoogleAuthProvider.credential(
                  accessToken: googleAuth.accessToken,
                  idToken: googleAuth.idToken,
                );

                final userCredential = await FirebaseAuth.instance
                    .signInWithCredential(credential);

                final user = userCredential.user!;

                final ref = FirebaseFirestore.instance
                    .collection('users')
                    .doc(user.uid);

                final doc = await ref.get();

                if (!doc.exists) {
                  await ref.set({
                    'name': user.displayName,
                    'email': user.email,
                    'role': 'patient',
                  });
                }

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const GramSevaApp()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}