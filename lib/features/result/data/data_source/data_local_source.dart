import 'dart:convert';
import 'dart:developer';

import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
import 'package:sqflite/sqflite.dart';

import 'package:path/path.dart';

class DataLocalSource {
  static const String _dbName = "data.db";
  static const String _tableName = "data";
  static const int _dbVersion = 1;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    log('Creating  data base>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>');
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
        resultCount INTEGER,
        polStatus INTEGER,
        currency TEXT,
        suppliers TEXT,
        flightTrips TEXT
      )
    ''');
      },
    );
  }

  /// Insert Data object
  Future<int> insertData(Data data) async {
    final db = await database;
    log('inserting to data base .............>>>>>>');
    return await db.insert('data', {
      "resultCount": data.resultCount,
      "polStatus": data.polStatus ? 1 : 0,
      "currency": currencyValues.reverse[data.currency],
      "suppliers": jsonEncode(data.suppliers),
      "flightTrips": jsonEncode(
        data.flightTrips.map((e) => e.toJson()).toList(),
      ),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Fetch all Data objects
  Future<Data> getAllData() async {
    final db = await database;
    await db.query('data');

    return Data(
      resultCount: ['resultCount'] as int,
      polStatus: (['polStatus'] as int) == 1,
      currency: currencyValues.map[['currency']]!,
      suppliers: List<String>.from(jsonDecode(['suppliers'] as String)),
      flightTrips: (jsonDecode(['flightTrips'] as String) as List)
          .map((x) => FlightTrip.fromJson(x))
          .toList(),
    );
  }

  /// Delete all data
  Future<int> clearData() async {
    final db = await database;
    return await db.delete('data');
  }
}
