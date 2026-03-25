import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MyAppointmentsScreen extends StatelessWidget {
  final String phone;

  const MyAppointmentsScreen({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("నా అపాయింట్మెంట్లు")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('appointments')
            .where('user_phone', isEqualTo: phone)
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Appointments"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {

              var data =
                  snapshot.data!.docs[index].data() as Map<String, dynamic>;

              String doctor = data['doctor_name'] ?? "Doctor";
              String spec = data['specialization'] ?? "General";
              String time = data['time_slot'] ?? "";
              String status = data['status'] ?? "Pending";

              Color color = status == "Approved"
                  ? Colors.green
                  : status == "Rejected"
                      ? Colors.red
                      : Colors.orange;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(doctor),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(spec),
                      Text("Time: $time"),
                      Text("Status: $status",
                          style: TextStyle(color: color)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}