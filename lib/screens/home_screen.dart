import 'package:flutter/material.dart';
import '../widgets/app_header.dart';

import 'doctor_list_screen.dart';
import 'profile_screen.dart';
import 'chatbot_screen.dart';
import 'my_appointments_screen.dart'; // ✅ IMPORTANT

class HomeScreen extends StatelessWidget {
  final String phone;
  final String name;

  const HomeScreen({super.key, required this.phone, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      backgroundColor: Colors.grey[100],

      body: Column(
        children: [

          // 🟢 HEADER CARD
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hi, $name 👋",
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 5),
                const Text(
                  "How can we help you today?",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // 🔥 GRID
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(15),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [

                buildCard(
                  context,
                  "Book Appointment",
                  Icons.calendar_today,
                  DoctorListScreen(phone: phone, name: name),
                ),

                buildCard(
                  context,
                  "My Appointments",
                  Icons.list,
                  MyAppointmentsScreen(phone: phone), // ✅ FIX
                ),

                buildCard(
                  context,
                  "Chatbot",
                  Icons.chat,
                  ChatbotScreen(),
                ),

                buildCard(
                  context,
                  "Profile",
                  Icons.person,
                  ProfileScreen(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.green),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}