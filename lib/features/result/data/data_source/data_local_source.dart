// import 'dart:convert';
// import 'dart:developer';

// import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
// import 'package:sqflite/sqflite.dart';

// import 'package:path/path.dart';

// class DataLocalSource {
//   static const String _dbName = "data.db";
//   static const String _tableName = "data";
//   static const int _dbVersion = 1;

//   Database? _db;

//   Future<Database> get database async {
//     if (_db != null) return _db!;
//     _db = await _initDB();
//     return _db!;
//   }

//   Future<Database> _initDB() async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, _dbName);

//     log('Creating  data base>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>');
//     return await openDatabase(
//       path,
//       version: _dbVersion,
//       onCreate: (db, version) async {
//         await db.execute('''
//           CREATE TABLE $_tableName (
//                 id INTEGER PRIMARY KEY AUTOINCREMENT,
//         resultCount INTEGER,
//         polStatus INTEGER,
//         currency TEXT,
//         suppliers TEXT,
//         flightTrips TEXT
//       )
//     ''');
//       },
//     );
//   }
// Future<int> insertData(Data data) async {
//     try {
//       final db = await database;
//       log('inserting to database .............>>>>>>');
//       return await db.insert(_tableName, {
//         "resultCount": data.resultCount,
//         "polStatus": data.polStatus ? 1 : 0,
//         "currency": currencyValues.reverse[data.currency],
//         "suppliers": jsonEncode(data.suppliers),
//         "flightTrips": jsonEncode(
//           data.flightTrips.map((e) => e.toJson()).toList(),
//         ),
//       }, conflictAlgorithm: ConflictAlgorithm.replace);
//     } catch (e) {
//       log('Error inserting data: $e');
//       rethrow;
//     }
//   }

//   /// Fetch all Data objects
//   Future<Data> getAllData() async {
//     try {
//       final db = await database;
//       final List<Map<String, dynamic>> maps = await db.query(_tableName);
      
//       if (maps.isEmpty) {
//         throw Exception('No data found in database');
//       }
      
//       // Get the first (and presumably only) record
//       final Map<String, dynamic> record = maps.first;
//       log('Database record: $record');
      
//       // Use safe type conversion
//       final resultCount = _safeInt(record['resultCount']);
//       final polStatus = _safeBool(record['polStatus']);
//       final currencyString = _safeString(record['currency']);
//       final suppliersString = _safeString(record['suppliers']);
//       final flightTripsString = _safeString(record['flightTrips']);
      
//       // Parse currency
//       final currency = currencyValues.map[currencyString] ?? Currency.KWD;
      
//       // Parse suppliers
//       List<String> suppliers = [];
//       try {
//         suppliers = List<String>.from(jsonDecode(suppliersString));
//       } catch (e) {
//         log('Error parsing suppliers: $e');
//         suppliers = [];
//       }
      
//       // Parse flight trips
//       List<FlightTrip> flightTrips = [];
//       try {
//         final flightTripsJson = jsonDecode(flightTripsString) as List;
//         flightTrips = flightTripsJson
//             .map((x) => FlightTrip.fromJson(x as Map<String, dynamic>))
//             .toList();
//       } catch (e) {
//         log('Error parsing flight trips: $e');
//         flightTrips = [];
//       }
      
//       return Data(
//         resultCount: resultCount,
//         polStatus: polStatus,
//         currency: currency,
//         suppliers: suppliers,
//         flightTrips: flightTrips,
//       );
      
//     } catch (e) {
//       log('Error getting data from database: $e');
//       rethrow;
//     }
//   }

//   /// Delete all data
//   Future<int> clearData() async {
//     final db = await database;
//     return await db.delete(_tableName);
//   }
  
//   // Helper methods for safe type conversion
//   int _safeInt(dynamic value) {
//     if (value == null) return 0;
//     if (value is int) return value;
//     if (value is double) return value.round();
//     if (value is String) return int.tryParse(value) ?? 0;
//     return 0;
//   }
  
//   bool _safeBool(dynamic value) {
//     if (value == null) return false;
//     if (value is bool) return value;
//     if (value is int) return value == 1;
//     if (value is String) return value.toLowerCase() == 'true' || value == '1';
//     return false;
//   }
  
//   String _safeString(dynamic value) {
//     if (value == null) return '';
//     if (value is String) return value;
//     return value.toString();
//   }
// }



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

    log('Creating database>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>');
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

  Future<int> insertData(Data data) async {
    try {
      final db = await database;
      log('Inserting to database .............>>>>>>');

      // Clear existing data before inserting new data
      await db.delete(_tableName);

      return await db.insert(_tableName, {
        "resultCount": data.resultCount,
        "polStatus": data.polStatus ? 1 : 0,
        "currency": data.currency,
        "suppliers": jsonEncode(data.suppliers),
        "flightTrips": jsonEncode(
          data.flightTrips.map((e) => e.toJson()).toList(),
        ),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      log('Error inserting data: $e');
      rethrow;
    }
  }

  /// Fetch all Data objects
  Future<Data?> getAllData() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(_tableName);

      if (maps.isEmpty) {
        log('No data found in database');
        return null;
      }

      final Map<String, dynamic> record = maps.first;
      log('Database record: $record');

      final resultCount = _safeInt(record['resultCount']);
      final polStatus = _safeBool(record['polStatus']);
      final currencyString = _safeString(record['currency']);
      final suppliersString = _safeString(record['suppliers']);
      final flightTripsString = _safeString(record['flightTrips']);

      // Parse suppliers
      List<String> suppliers = [];
      try {
        if (suppliersString.isNotEmpty) {
          suppliers = List<String>.from(jsonDecode(suppliersString));
        }
      } catch (e) {
        log('Error parsing suppliers: $e');
      }

      // Parse flight trips
      List<FlightTrip> flightTrips = [];
      try {
        if (flightTripsString.isNotEmpty) {
          final flightTripsJson = jsonDecode(flightTripsString) as List;
          flightTrips = flightTripsJson
              .map((x) => FlightTrip.fromJson(x as Map<String, dynamic>))
              .toList();
        }
      } catch (e) {
        log('Error parsing flight trips: $e');
      }

      return Data(
        resultCount: resultCount,
        polStatus: polStatus,
        currency: currencyString,
        suppliers: suppliers,
        flightTrips: flightTrips,
      );
    } catch (e) {
      log('Error getting data from database: $e');
      return null;
    }
  }

  Future<int> clearData() async {
    try {
      final db = await database;
      return await db.delete(_tableName);
    } catch (e) {
      log('Error clearing data: $e');
      return 0;
    }
  }

  // --- Helpers ---
  int _safeInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is String) return int.tryParse(value) ?? 0;
    if (value is num) return value.round();
    return 0;
  }

  bool _safeBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is double) return value == 1.0;
    if (value is String) return value.toLowerCase() == 'true' || value == '1';
    return false;
  }

  String _safeString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    return value.toString();
  }

  Future<bool> hasData() async {
    try {
      final db = await database;
      final count = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM $_tableName'),
      );
      return count != null && count > 0;
    } catch (e) {
      log('Error checking data existence: $e');
      return false;
    }
  }
}