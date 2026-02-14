/// The type of document stored by the user.
enum DocumentType {
  resume,
  coverLetter,
  other;

  /// Human-friendly display name.
  String get label {
    switch (this) {
      case DocumentType.resume:
        return 'Resume';
      case DocumentType.coverLetter:
        return 'Cover Letter';
      case DocumentType.other:
        return 'Other';
    }
  }

  /// The snake_case value stored in Supabase.
  /// Dart enum names use camelCase, but the DB uses snake_case.
  String get dbValue {
    switch (this) {
      case DocumentType.resume:
        return 'resume';
      case DocumentType.coverLetter:
        return 'cover_letter';
      case DocumentType.other:
        return 'other';
    }
  }

  /// Parse a snake_case DB value back into a [DocumentType].
  static DocumentType fromDbValue(String value) {
    switch (value) {
      case 'resume':
        return DocumentType.resume;
      case 'cover_letter':
        return DocumentType.coverLetter;
      case 'other':
        return DocumentType.other;
      default:
        return DocumentType.other;
    }
  }
}

/// A user-uploaded document (resume, cover letter, etc.).
///
/// Maps to the `documents` table in Supabase.
class Document {
  const Document({
    required this.id,
    required this.userId,
    required this.name,
    required this.type,
    required this.filePath,
    required this.createdAt,
  });

  /// Creates a [Document] from a Supabase row.
  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      type: DocumentType.fromDbValue(json['type'] as String),
      filePath: json['file_path'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  final String id;
  final String userId;
  final String name;
  final DocumentType type;
  final String filePath;
  final DateTime createdAt;

  /// Converts this [Document] to JSON for Supabase.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'type': type.dbValue,
      'file_path': filePath,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Returns a copy with the given fields replaced.
  Document copyWith({
    String? id,
    String? userId,
    String? name,
    DocumentType? type,
    String? filePath,
    DateTime? createdAt,
  }) {
    return Document(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      type: type ?? this.type,
      filePath: filePath ?? this.filePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
