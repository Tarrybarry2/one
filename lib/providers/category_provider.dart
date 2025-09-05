import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import '../data/app_db.dart';
import '../models/category.dart' as model; // 👈 alias

class CategoryProvider extends ChangeNotifier {
  final _table = 'categories';
  List<model.Category> _items = []; // 👈 use model.Category
  List<model.Category> get items => _items;

  Future<void> init() async {
    await fetchAll();
  }

  Future<void> fetchAll() async {
    final d = await AppDB().db;
    final rows = await d.query(_table, orderBy: 'name ASC');
    _items = rows.map((e) => model.Category.fromMap(e)).toList(); // 👈 fixed
    notifyListeners();
  }

  Future<int> add(model.Category c) async {
    final d = await AppDB().db;
    final id = await d.insert(_table, c.toMap(),
        conflictAlgorithm: ConflictAlgorithm.abort); // works now
    await fetchAll();
    return id;
  }

  Future<void> update(model.Category c) async {
    final d = await AppDB().db;
    await d.update(_table, c.toMap(), where: 'id = ?', whereArgs: [c.id]);
    await fetchAll();
  }

  Future<void> delete(int id) async {
    final d = await AppDB().db;
    await d.delete(_table, where: 'id = ?', whereArgs: [id]);
    await fetchAll();
  }

  model.Category? byId(int? id) {
    if (id == null) return null;
    return _items.firstWhere((c) => c.id == id, orElse: () => _items.first);
  }
}
