class Lesson {
  final String id;             // unique ID (used for notes & bookmarks)
  final String title;          // lesson title
  final String? description;   // optional description
  final String? fileType;      // pdf, video, etc.
  final String? filePath;      // local storage path

  Lesson({
    required this.id,
    required this.title,
    this.description,
    this.fileType,
    this.filePath,
  });

  // Convert Map (e.g., from SQLite or API) -> Lesson
  factory Lesson.fromMap(Map<String, dynamic> map) {
    return Lesson(
      id: (map['id'] ?? '').toString(),
      title: map['title'] ?? 'Untitled Lesson',
      description: map['description'],
      fileType: map['fileType'],
      filePath: map['filePath'],
    );
  }

  // Convert Lesson -> Map (for saving in DB if needed)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'fileType': fileType,
      'filePath': filePath,
    };
  }
}
