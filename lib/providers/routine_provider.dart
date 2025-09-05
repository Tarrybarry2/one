import 'package:flutter/foundation.dart';
import '../data/app_db.dart';
import '../models/routine.dart';

class RoutineProvider extends ChangeNotifier {
  final _table = 'routines';
  List<Routine> _items = [];
  List<Routine> get items => _items;

  Future<void> init() async {
    await fetchAll();
  }

  Future<void> fetchAll() async {
    final d = await AppDB().db;
    final rows = await d.query(_table, orderBy: 'time ASC');
    _items = rows.map((e) => Routine.fromMap(e)).toList();
    notifyListeners();
  }

  Future<int> add(Routine r) async {
    final d = await AppDB().db;
    final id = await d.insert(_table, r.toMap());
    await fetchAll();
    return id;
  }

  Future<void> update(Routine r) async {
    final d = await AppDB().db;
    await d.update(_table, r.toMap(), where: 'id = ?', whereArgs: [r.id]);
    await fetchAll();
  }

  Future<void> delete(int id) async {
    final d = await AppDB().db;
    await d.delete(_table, where: 'id = ?', whereArgs: [id]);
    await fetchAll();
  }
}
