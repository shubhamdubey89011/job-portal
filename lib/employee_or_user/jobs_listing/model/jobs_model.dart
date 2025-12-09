import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';



class Job {
  final String jobId;
  final String title;
  final String description;
  final String experience;
  final List<String> skills;
  final String createdBy;
  final DateTime? createdAt;
  bool isApplied;

  Job({
    required this.jobId,
    required this.title,
    required this.description,
    required this.experience,
    required this.skills,
    required this.createdBy,
    this.createdAt,
    this.isApplied = false,
  });

  factory Job.fromJson(Map<String, dynamic> json, String id, {bool isApplied = false}) {
    return Job(
      jobId: id,
      title: json['title'],
      description: json['description'],
      experience: json['experience'],
      skills: List<String>.from(json['skills'] ?? []),
      createdBy: json['createdBy'] ?? '',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate(),
      isApplied: isApplied,
    );
  }

  factory Job.fromFirestore(Map<String, dynamic> json, String id, {bool isApplied = false}) {
    return Job(
      jobId: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      experience: json['experience'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      createdBy: json['createdBy'] ?? '',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate(),
      isApplied: isApplied,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'experience': experience,
      'skills': skills,
      'createdBy': createdBy,
      'createdAt': createdAt
    };
  }
}

