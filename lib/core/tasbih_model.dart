class Tasbih {
  int? id; // auto increment id (db primary key)
  String name; // tasbih ka name
  int count; // tasbih ke total counts

  Tasbih({this.id, required this.name, required this.count});

  // Convert Tasbih object -> Map (for inserting in DB)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{'name': name, 'count': count};
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Convert Map (from DB) -> Tasbih object
  factory Tasbih.fromMap(Map<String, dynamic> map) {
    return Tasbih(id: map['id'], name: map['name'], count: map['count']);
  }
}
