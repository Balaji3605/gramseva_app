import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:url_launcher/url_launcher.dart';

import 'login_screen.dart';

class DoctorDashboardScreen extends StatelessWidget {
  final String email;

  const DoctorDashboardScreen({super.key, required this.email});

  Future<void> logout(BuildContext context) async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  // 🎥 VIDEO CALL FUNCTION
  Future<void> joinCall(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("Dr. ${user?.displayName ?? ""}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          )
        ],
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('appointments')
            .where('doctor_email', isEqualTo: email)
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          int total = docs.length;
          int pending =
              docs.where((d) => d['status'] == 'Pending').length;

          return Column(
            children: [

              // 📊 STATS
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    statCard("Total", total, Colors.blue),
                    statCard("Pending", pending, Colors.orange),
                  ],
                ),
              ),

              // 📋 LIST
              Expanded(
                child: ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    var doc = docs[index];
                    var data = doc.data() as Map<String, dynamic>;

                    String name = data['user_name'] ?? "Unknown";
                    String time = data['time_slot'] ?? "";
                    String status = data['status'] ?? "Pending";
                    String meetingLink = data['meeting_link'] ?? "";

                    Color color = status == "Approved"
                        ? Colors.green
                        : status == "Rejected"
                            ? Colors.red
                            : Colors.orange;

                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 8),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text("Patient: $name",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),

                          const SizedBox(height: 5),

                          Text("Time: $time"),

                          const SizedBox(height: 5),

                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(color: color),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [

                              // ✅ APPROVE
                              ElevatedButton(
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('appointments')
                                      .doc(doc.id)
                                      .update({'status': 'Approved'});
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                                child: const Text("Approve"),
                              ),

                              const SizedBox(width: 10),

                              // ❌ REJECT
                              ElevatedButton(
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('appointments')
                                      .doc(doc.id)
                                      .update({'status': 'Rejected'});
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                child: const Text("Reject"),
                              ),

                              const Spacer(),

                              // 🎥 START CALL (🔥 NEW)
                              if (status == "Approved" &&
                                  meetingLink.isNotEmpty)
                                ElevatedButton.icon(
                                  onPressed: () =>
                                      joinCall(meetingLink),
                                  icon: const Icon(Icons.video_call),
                                  label: const Text("Call"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget statCard(String title, int value, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text("$value",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color)),
          Text(title),
        ],
      ),
    );
  }
}