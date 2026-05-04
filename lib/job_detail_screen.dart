import 'package:flutter/material.dart';
import 'job.dart';

// Page 3 - Job Detail Screen (StatefulWidget)
class JobDetailScreen extends StatefulWidget {
  final Job job;

  JobDetailScreen({required this.job});

  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen> {

  // State - tracks if applied
  bool isApplied = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Job Details"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Job Title
                Text(
                  widget.job.title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 6),

                // Company
                Text(
                  widget.job.company,
                  style: TextStyle(fontSize: 15, color: Colors.grey),
                ),

                SizedBox(height: 6),

                // Salary
                Text(
                  widget.job.salary,
                  style: TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 8),

                // Type Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.job.type,
                    style: TextStyle(color: Colors.blue, fontSize: 13),
                  ),
                ), // Container

                SizedBox(height: 8),

                // Location Row
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      widget.job.location,
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ), // Row

                Divider(height: 30),

                // Description label
                Text(
                  "About this Job",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 8),

                // Description
                Text(
                  widget.job.description,
                  style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.6),
                ),

                SizedBox(height: 24),

                // Apply Button or Success Message
                isApplied
                    ? Center(
                        child: Text(
                          "✅ Applied Successfully!",
                          style: TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: () {
                          setState(() {
                            isApplied = true;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: Colors.blue,
                        ),
                        child: Text(
                          "Apply Now",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ), // ElevatedButton

              ],
            ), // Column
          ), // Padding
        ), // Card
      ), // Padding
    ); // Scaffold
  }
}
