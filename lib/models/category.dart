class Category {
  final String id;
  final String name;
  final int colorValue;
  final int iconCodePoint;

  const Category({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.iconCodePoint,
  });
}

class DefaultCategories {
  static const work = Category(
    id: 'work',
    name: 'Work',
    colorValue: 0xFF2962FF,
    iconCodePoint: 0xe30b, // Icons.work_outline.codePoint
  );

  static const study = Category(
    id: 'study',
    name: 'Study',
    colorValue: 0xFF00897B,
    iconCodePoint: 0xe02f, // Icons.school_outlined.codePoint
  );

  static const personal = Category(
    id: 'personal',
    name: 'Personal',
    colorValue: 0xFF5E35B1,
    iconCodePoint: 0xe7fd, // Icons.person_outline.codePoint
  );

  static const health = Category(
    id: 'health',
    name: 'Health',
    colorValue: 0xFFD81B60,
    iconCodePoint: 0xe3f3, // Icons.favorite_border.codePoint
  );

  static const all = <Category>[
    work,
    study,
    personal,
    health,
  ];
}

