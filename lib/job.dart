// OOP - Job Model Class
class Job {
  String title;
  String company;
  String salary;
  String type;
  String location;
  String description;

  Job({
    required this.title,
    required this.company,
    required this.salary,
    required this.type,
    required this.location,
    required this.description,
  });

  // Convert JSON map to Job object
  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      title:       json["title"],
      company:     json["company"],
      salary:      json["salary"],
      type:        json["type"],
      location:    json["location"],
      description: json["description"],
    );
  }
}
