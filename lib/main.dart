import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';

// ✅ CORRECT IMPORTS ONLY
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/doctor_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const GramSevaApp());
}

class GramSevaApp extends StatelessWidget {
  const GramSevaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: FirebaseAuth.instance.currentUser == null
          ? LoginScreen()
          : FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('users')
                  .doc(FirebaseAuth.instance.currentUser!.uid)
                  .get(),
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                if (!snapshot.hasData || !snapshot.data!.exists) {
                  return HomeScreen(
                    phone: FirebaseAuth.instance.currentUser?.phoneNumber ?? "N/A",
                    name: FirebaseAuth.instance.currentUser?.displayName ?? "User",
                  );
                }

                final data = snapshot.data!;
                String role = data['role'] ?? 'patient';

                // 👨‍⚕️ DOCTOR
                if (role == 'doctor') {
                  return DoctorDashboardScreen(
                    email: FirebaseAuth.instance.currentUser?.email ?? "",
                  );
                }

                // 👤 PATIENT
                return HomeScreen(
                  phone: FirebaseAuth.instance.currentUser?.phoneNumber ?? "N/A",
                  name: FirebaseAuth.instance.currentUser?.displayName ?? "User",
                );
              },
            ),
    );
  }
}