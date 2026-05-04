# QuickHire – Flutter Job Portal App

> A simple, fast, and beginner-friendly job portal mobile app built with Flutter and Dart.

---

## Overview

QuickHire is a Flutter-based mobile application that simulates a real-world job portal. It allows users to browse job listings loaded from a local JSON file, search for specific roles, and filter jobs by type or location. The app is designed for college students learning Flutter, covering all core concepts like OOP, state management, JSON parsing, and multi-screen navigation in one practical project.

---

## Uses

- Learn Flutter multi-screen navigation using Navigator
- Understand how to load and parse real JSON data in Flutter
- Practice StatefulWidget and setState() for dynamic UI updates
- Build reusable UI components like Cards and Buttons
- Understand OOP in Dart using model classes
- Showcase as a mini project on GitHub or LinkedIn

---

## Features

| Feature              | Description                                          |
|----------------------|------------------------------------------------------|
| Home Screen          | Welcome page with app intro and Browse Jobs button   |
| Job Listings         | Displays all jobs loaded from assets/jobs.json       |
| Search               | Filter jobs by typing a job title in the search box  |
| Filter Buttons       | Filter by All, Full-Time, Part-Time, Remote, On-Site |
| Job Count            | Shows total number of jobs matching current filter   |
| Job Detail View      | Full job details shown in a Card layout              |
| Location Display     | Shows job location with an icon on each card         |
| Apply Now Button     | Tap to apply — shows ✅ Applied Successfully message  |
| JSON Data Loading    | Jobs loaded from local assets/jobs.json file         |
| 20 Job Listings      | Covers all filters with minimum 7 results each       |

---

## Project Structure

```
quickhire/
│
├── assets/
│   └── jobs.json                  ← All job data stored here 
│
├── lib/
│   ├── main.dart                  ← App entry point, runs MyApp
│   ├── job.dart                   ← Job model class with fromJson()
│   ├── home_screen.dart           ← Page 1 - Welcome screen
│   ├── job_list_screen.dart       ← Page 2 - Job list, search, filter
│   └── job_detail_screen.dart     ← Page 3 - Job details, apply button
│
├── pubspec.yaml                   ← Assets declared here
└── README.md
```

---

## App Flow

```
App Starts
    │
    ▼
HomeScreen
    │  User taps "Browse All Jobs"
    ▼
JobListScreen
    │  Jobs loaded from assets/jobs.json
    │  User can Search by title
    │  User can Filter by All / Full-Time / Part-Time / Remote / On-Site
    │  Job count updates automatically
    │
    │  User taps "View Details"
    ▼
JobDetailScreen
    │  Shows Title, Company, Salary, Type, Location, Description
    │  User taps "Apply Now"
    ▼
✅ Applied Successfully! message appears
```

---

## Concepts Covered

| Concept             | Where Used                          |
|---------------------|--------------------------------------|
| StatelessWidget     | HomeScreen, MyApp                   |
| StatefulWidget      | JobListScreen, JobDetailScreen      |
| setState()          | Search, Filter, Apply button        |
| OOP - Model Class   | job.dart with fromJson()            |
| JSON Parsing        | jsonDecode + rootBundle.loadString  |
| Dart Collections    | List<Job>, .where(), .toList()      |
| ListView.builder    | Rendering all job cards             |
| Navigator.push      | Moving between screens              |
| TextField           | Search input                        |
| Card + ElevatedButton | Job cards and action buttons      |
| Conditional Rendering | Apply button vs success message   |

---

## How to Run

```bash
# Step 1 - Go to project folder
cd quickhire

# Step 2 - Install dependencies
flutter pub get

# Step 3 - Run the app
flutter run
```

---

## Filter Results Summary

| Filter    | Matching Companies                                        | Count |
|-----------|-----------------------------------------------------------|-------|
| All       | All 20 jobs                                               | 20    |
| Full-Time | Zoho, TCS, Wipro, Flipkart, Infosys, Accenture + more    | 13    |
| Part-Time | Byju's, Amazon, Canva, Swiggy, YouTube, Reliance, Naukri | 7     |
| Remote    | Zoho, TCS, Wipro, Flipkart, Infosys, Accenture + more    | 12    |
| On-Site   | Samsung, IBM, Microsoft, Cognizant, Google + more         | 8     |

---

## Built With

- **Flutter** – UI framework
- **Dart** – Programming language
- **JSON** – Data storage (assets/jobs.json)

---

*QuickHire — Find Your Dream Job Today 🚀*
