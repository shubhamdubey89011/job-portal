class AddJobModel {
  final String jobId;
  final String title;
  final String description;
  final String experience;
  final List<String> skills;
  final String createdBy;
  final DateTime createdAt;

  AddJobModel({
    required this.jobId,
    required this.title,
    required this.description,
    required this.experience,
    required this.skills,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "jobId": jobId,
      "title": title,
      "description": description,
      "experience": experience,
      "skills": skills,
      "createdBy": createdBy,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  factory AddJobModel.fromJson(Map<String, dynamic> json) {
    return AddJobModel(
      jobId: json["jobId"],
      title: json["title"],
      description: json["description"],
      experience: json["experience"],
      skills: List<String>.from(json["skills"] ?? []),
      createdBy: json["createdBy"],
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }
}
