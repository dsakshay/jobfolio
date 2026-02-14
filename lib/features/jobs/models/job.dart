import 'package:flutter/material.dart';

/// Represents the stages a job application moves through.
///
/// Each status has a human-readable [label] and a [color] for UI display.
/// The order here matches the typical progression of a job application.
enum JobStatus {
  saved,
  applied,
  interviewing,
  offer,
  rejected,
  ghosted;

  /// Human-friendly display name for this status.
  String get label {
    switch (this) {
      case JobStatus.saved:
        return 'Saved';
      case JobStatus.applied:
        return 'Applied';
      case JobStatus.interviewing:
        return 'Interviewing';
      case JobStatus.offer:
        return 'Offer';
      case JobStatus.rejected:
        return 'Rejected';
      case JobStatus.ghosted:
        return 'Ghosted';
    }
  }

  /// Color associated with this status for badges, chips, and Kanban columns.
  Color get color {
    switch (this) {
      case JobStatus.saved:
        return const Color(0xFF6B7280); // Gray — neutral, not yet acted on
      case JobStatus.applied:
        return const Color(0xFF2563EB); // Blue — active, in motion
      case JobStatus.interviewing:
        return const Color(0xFFF59E0B); // Amber — exciting, in progress
      case JobStatus.offer:
        return const Color(0xFF10B981); // Green — positive outcome
      case JobStatus.rejected:
        return const Color(0xFFEF4444); // Red — but not harsh
      case JobStatus.ghosted:
        return const Color(0xFF8B5CF6); // Purple — validating, not punishing
    }
  }
}

/// Core data model for a job application.
///
/// Maps directly to the `jobs` table in Supabase. All Supabase columns use
/// snake_case, so `fromJson` and `toJson` handle the conversion to/from
/// Dart's camelCase convention.
class Job {
  const Job({
    required this.id,
    required this.userId,
    required this.title,
    required this.company,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.url,
    this.location,
    this.salaryRange,
    this.appliedDate,
    this.deadline,
    this.notes,
    this.resumeId,
    this.coverLetterId,
    this.contactName,
    this.contactEmail,
  });

  /// Creates a [Job] from a Supabase row (JSON map with snake_case keys).
  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      company: json['company'] as String,
      url: json['url'] as String?,
      location: json['location'] as String?,
      salaryRange: json['salary_range'] as String?,
      status: JobStatus.values.firstWhere(
        (s) => s.name == json['status'],
      ),
      appliedDate: json['applied_date'] != null
          ? DateTime.parse(json['applied_date'] as String)
          : null,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'] as String)
          : null,
      notes: json['notes'] as String?,
      resumeId: json['resume_id'] as String?,
      coverLetterId: json['cover_letter_id'] as String?,
      contactName: json['contact_name'] as String?,
      contactEmail: json['contact_email'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  final String id;
  final String userId;
  final String title;
  final String company;
  final String? url;
  final String? location;
  final String? salaryRange;
  final JobStatus status;
  final DateTime? appliedDate;
  final DateTime? deadline;
  final String? notes;
  final String? resumeId;
  final String? coverLetterId;
  final String? contactName;
  final String? contactEmail;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Converts this [Job] to a JSON map for Supabase insert/update.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'company': company,
      'url': url,
      'location': location,
      'salary_range': salaryRange,
      'status': status.name,
      'applied_date': appliedDate?.toIso8601String(),
      'deadline': deadline?.toIso8601String(),
      'notes': notes,
      'resume_id': resumeId,
      'cover_letter_id': coverLetterId,
      'contact_name': contactName,
      'contact_email': contactEmail,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Returns a copy of this [Job] with the given fields replaced.
  /// Unspecified fields retain their current values.
  Job copyWith({
    String? id,
    String? userId,
    String? title,
    String? company,
    String? url,
    String? location,
    String? salaryRange,
    JobStatus? status,
    DateTime? appliedDate,
    DateTime? deadline,
    String? notes,
    String? resumeId,
    String? coverLetterId,
    String? contactName,
    String? contactEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Job(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      company: company ?? this.company,
      url: url ?? this.url,
      location: location ?? this.location,
      salaryRange: salaryRange ?? this.salaryRange,
      status: status ?? this.status,
      appliedDate: appliedDate ?? this.appliedDate,
      deadline: deadline ?? this.deadline,
      notes: notes ?? this.notes,
      resumeId: resumeId ?? this.resumeId,
      coverLetterId: coverLetterId ?? this.coverLetterId,
      contactName: contactName ?? this.contactName,
      contactEmail: contactEmail ?? this.contactEmail,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
