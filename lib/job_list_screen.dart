import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'job.dart';
import 'job_detail_screen.dart';

// Page 2 - Job List Screen (StatefulWidget)
class JobListScreen extends StatefulWidget {
  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {

  // Dart List to hold jobs loaded from JSON
  List<Job> allJobs   = [];
  String searchText   = "";
  String activeFilter = "All";
  bool isLoading      = true;

  @override
  void initState() {
    super.initState();
    loadJobs(); // Load JSON on screen start
  }

  // Load jobs from assets/jobs.json
  Future<void> loadJobs() async {
    String jsonString = await rootBundle.loadString("assets/jobs.json");
    Map<String, dynamic> jsonMap = jsonDecode(jsonString); // decode as Map
    List jsonList = jsonMap["jobs"];                       // extract the list

    setState(() {
      allJobs   = jsonList.map((item) => Job.fromJson(item)).toList();
      isLoading = false;
    });
  }

  // Filter logic - search + type/location filter
  List<Job> getFilteredJobs() {
    return allJobs.where((job) {
      bool matchSearch = job.title.toLowerCase().contains(searchText.toLowerCase());
      bool matchFilter = activeFilter == "All"
                      || job.type     == activeFilter
                      || job.location == activeFilter;
      return matchSearch && matchFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    List<Job> filteredJobs = getFilteredJobs();

    return Scaffold(
      appBar: AppBar(
        title: Text("All Jobs"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [

                Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [

                      // Search Box
                      TextField(
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: "Search job title...",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ), // TextField

                      SizedBox(height: 10),

                      // Filter Buttons - Row
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _filterButton("All"),
                            SizedBox(width: 8),
                            _filterButton("Full-Time"),
                            SizedBox(width: 8),
                            _filterButton("Part-Time"),
                            SizedBox(width: 8),
                            _filterButton("Remote"),
                            SizedBox(width: 8),
                            _filterButton("On-Site"),
                          ],
                        ), // Row
                      ), // SingleChildScrollView

                    ],
                  ), // Column
                ), // Padding

                // Job Count
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "${filteredJobs.length} jobs found",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ),
                ),

                SizedBox(height: 6),

                // Job Cards List
                Expanded(
                  child: filteredJobs.isEmpty
                      ? Center(child: Text("No jobs found."))
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          itemCount: filteredJobs.length,
                          itemBuilder: (context, index) {
                            Job job = filteredJobs[index];

                            // Job Card
                            return Card(
                              margin: EdgeInsets.only(bottom: 10),
                              child: Padding(
                                padding: EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    // Job Title
                                    Text(
                                      job.title,
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),

                                    SizedBox(height: 4),

                                    // Company
                                    Text(job.company, style: TextStyle(color: Colors.grey)),

                                    SizedBox(height: 4),

                                    // Salary
                                    Text(
                                      job.salary,
                                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                    ),

                                    SizedBox(height: 4),

                                    // Location
                                    Row(
                                      children: [
                                        Icon(Icons.location_on, size: 14, color: Colors.grey),
                                        SizedBox(width: 4),
                                        Text(job.location, style: TextStyle(color: Colors.grey, fontSize: 13)),
                                      ],
                                    ), // Row

                                    SizedBox(height: 8),

                                    // Type Badge + View Details Button
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [

                                        // Type badge
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            job.type,
                                            style: TextStyle(color: Colors.blue, fontSize: 12),
                                          ),
                                        ), // Container

                                        // View Details Button
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => JobDetailScreen(job: job),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                          ),
                                          child: Text(
                                            "View Details",
                                            style: TextStyle(color: Colors.white, fontSize: 13),
                                          ),
                                        ), // ElevatedButton

                                      ],
                                    ), // Row

                                  ],
                                ), // Column
                              ), // Padding
                            ); // Card

                          },
                        ), // ListView.builder
                ), // Expanded

              ],
            ), // Column
    ); // Scaffold
  }

  // Reusable Filter Button
  Widget _filterButton(String label) {
    bool isActive = activeFilter == label;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          activeFilter = label;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? Colors.blue : Colors.grey.shade200,
        foregroundColor: isActive ? Colors.white : Colors.black87,
        elevation: 0,
      ),
      child: Text(label),
    ); // ElevatedButton
  }
}
