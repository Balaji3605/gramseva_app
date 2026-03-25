import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppointmentBookingScreen extends StatefulWidget {
  final String doctorName;
  final String doctorEmail;
  final String doctorSpecialization; // ✅ ADD THIS
  final String userName;
  final String userPhone;

  const AppointmentBookingScreen({
    super.key,
    required this.doctorName,
    required this.doctorEmail,
    required this.doctorSpecialization,
    required this.userName,
    required this.userPhone,
  });

  @override
  State<AppointmentBookingScreen> createState() =>
      _AppointmentBookingScreenState();
}

class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {

  String? selectedTime;

  final List<String> timeSlots = [
    "09:00 AM",
    "10:00 AM",
    "11:00 AM",
    "02:00 PM",
    "03:00 PM",
  ];

  Future<void> bookAppointment() async {
    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select time")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection('appointments').add({
      'doctor_name': widget.doctorName,
      'doctor_email': widget.doctorEmail,
      'specialization': widget.doctorSpecialization, // ✅ IMPORTANT
      'user_name': widget.userName,
      'user_phone': widget.userPhone,
      'time_slot': selectedTime,
      'status': 'Pending',
      'created_at': Timestamp.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Appointment Booked")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.doctorName)),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              widget.doctorSpecialization,
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            const Text("Select Time"),

            Wrap(
              spacing: 10,
              children: timeSlots.map((time) {
                return ChoiceChip(
                  label: Text(time),
                  selected: selectedTime == time,
                  onSelected: (_) {
                    setState(() {
                      selectedTime = time;
                    });
                  },
                );
              }).toList(),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: bookAppointment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Confirm Appointment"),
            ),
          ],
        ),
      ),
    );
  }
}