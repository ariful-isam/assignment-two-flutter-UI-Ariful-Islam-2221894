import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 10,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/profile.png'),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome back,",
                style: TextStyle(color: Colors.black54, fontSize: 14)),
            Text("STUDENT NAME",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              Icons.notifications_on_outlined,
              color: Colors.black,
              size: 30,
            ),
          ),
        ],
      ),

      // ================= BODY CONTENT =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // ---- Heading ----
              SizedBox(height: 10),
              Text(
                "User Profile",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.black),
              ),

              SizedBox(height: 20),

              // ---------------- PROFILE ICON ---------------
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.purple,
                child: Text(
                  "SN",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 25),

              // ================= NAME BOX =================
              profileBox(
                "Name",
                "STUDENT NAME (YOUR NAME HERE)",
              ),

              SizedBox(height: 15),

              // ================= STUDENT ID =================
              profileBox(
                "Student ID",
                "S12345 (YOUR ID HERE)",
              ),

              SizedBox(height: 15),

              // ================= EMAIL =================
              profileBox(
                "Email",
                "student.name@iub.edu (YOUR IUB EMAIL HERE)",
              ),

              SizedBox(height: 15),

              // ================= BIO =================
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Bio / Story",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87)),
                    SizedBox(height: 8),
                    Text(
                      "\"I'm nearing the end of my academic journey and juggling my classes with the development of new personal projects. I feel that keeping my finances in good shape plays a big role in staying focused on my goals. Weekends usually find me out on a trail somewhere, and I'm always excitedly mapping out my next travel experience.I love discovering new places that inspire me. Working on different ideas keeps me motivated. And every step forward brings me closer to the future I'm dreaming of.\"",
                      
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "(Note: Students should replace the text above with their own description here!)",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================ SIMPLE REUSABLE BOX WIDGET ================
  Widget profileBox(String title, String value) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontSize: 14, color: Colors.black54)),
          SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
