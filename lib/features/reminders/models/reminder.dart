/// A follow-up reminder linked to a specific job application.
///
/// Maps to the `reminders` table in Supabase.
class Reminder {
  const Reminder({
    required this.id,
    required this.userId,
    required this.jobId,
    required this.remindAt,
    required this.message,
    required this.createdAt,
    this.isCompleted = false,
  });

  /// Creates a [Reminder] from a Supabase row.
  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      jobId: json['job_id'] as String,
      remindAt: DateTime.parse(json['remind_at'] as String),
      message: json['message'] as String,
      isCompleted: json['is_completed'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  final String id;
  final String userId;
  final String jobId;
  final DateTime remindAt;
  final String message;
  final bool isCompleted;
  final DateTime createdAt;

  /// Converts this [Reminder] to JSON for Supabase.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'job_id': jobId,
      'remind_at': remindAt.toIso8601String(),
      'message': message,
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Returns a copy with the given fields replaced.
  Reminder copyWith({
    String? id,
    String? userId,
    String? jobId,
    DateTime? remindAt,
    String? message,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Reminder(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      jobId: jobId ?? this.jobId,
      remindAt: remindAt ?? this.remindAt,
      message: message ?? this.message,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
