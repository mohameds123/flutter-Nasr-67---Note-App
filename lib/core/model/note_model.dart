import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String headline;
  final String description;
  final Timestamp createAt;

  NoteModel({
    required this.headline,
    required this.description,
    required this.createAt,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      headline: json['headline'] as String,
      description: json['description'] as String,
      createAt: json['createAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'headline': headline,
      'description': description,
      'createAt': createAt,
    };
  }
}