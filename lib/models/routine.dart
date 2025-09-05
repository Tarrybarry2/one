class Routine {
  final int? id;
  final String title;
  final DateTime time;      // when to do it
  final int? categoryId;    // foreign key to categories
  final String? userId;     // optional if you add auth later
  final DateTime createdAt; // when added

  Routine({
    this.id,
    required this.title,
    required this.time,
    required this.categoryId,
    this.userId,
    required this.createdAt,
  });

  Routine copyWith({
    int? id,
    String? title,
    DateTime? time,
    int? categoryId,
    String? userId,
    DateTime? createdAt,
  }) {
    return Routine(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      categoryId: categoryId ?? this.categoryId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Routine.fromMap(Map<String, dynamic> m) => Routine(
    id: m['id'] as int?,
    title: m['title'] as String,
    time: DateTime.fromMillisecondsSinceEpoch(m['time'] as int),
    categoryId: m['category_id'] as int?,
    userId: m['user_id'] as String?,
    createdAt:
    DateTime.fromMillisecondsSinceEpoch(m['created_at'] as int),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'time': time.millisecondsSinceEpoch,
    'category_id': categoryId,
    'user_id': userId,
    'created_at': createdAt.millisecondsSinceEpoch,
  };
}
