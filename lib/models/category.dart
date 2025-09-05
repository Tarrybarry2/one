class Category {
  final int? id;
  final String name;
  final String? color; // hex string like #FF6A11CB
  final String? icon;  // emoji or material name if you want later

  Category({this.id, required this.name, this.color, this.icon});

  Category copyWith({int? id, String? name, String? color, String? icon}) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
    );
  }

  factory Category.fromMap(Map<String, dynamic> m) => Category(
    id: m['id'] as int?,
    name: m['name'] as String,
    color: m['color'] as String?,
    icon: m['icon'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'color': color,
    'icon': icon,
  };
}
