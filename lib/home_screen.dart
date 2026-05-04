import 'package:flutter/material.dart';
import 'job_list_screen.dart';

// Page 1 - Home Screen (StatelessWidget)
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("QuickHire"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Icon
              Icon(Icons.work_outline, size: 80, color: Colors.blue),

              SizedBox(height: 20),

              // Heading
              Text(
                "Find Your Dream Job Today",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              // Sub text
              Text(
                "Simple. Fast. 3 clicks away.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              SizedBox(height: 30),

              // Browse Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => JobListScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.blue,
                ),
                child: Text(
                  "Browse All Jobs",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ), // ElevatedButton

            ],
          ), // Column
        ), // Padding
      ), // Center
    ); // Scaffold
  }
}
