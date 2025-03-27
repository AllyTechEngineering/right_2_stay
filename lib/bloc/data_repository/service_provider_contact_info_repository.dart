// import 'package:flutter/foundation.dart';
// import 'package:right_2_stay/models/service_provider_contact_info.dart';
// import 'package:right_2_stay/utilities/constants.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

// import 'package:path_provider/path_provider.dart';
// import 'dart:io';
// import 'package:flutter/services.dart'; // For rootBundle

// class ServiceProviderContactInfoRepository {
//   static final ServiceProviderContactInfoRepository instance =
//       ServiceProviderContactInfoRepository._init();

//   static Database? _database;

//   ServiceProviderContactInfoRepository._init();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('service_provider_contact_info.db');
//     return _database!;
//   }

//   Future<Database> _initDB(String fileName) async {
//     // Get the device's documents directory.
//     final documentsDirectory = await getApplicationDocumentsDirectory();
//     final path = join(documentsDirectory.path, fileName);

//     // Check if the database file already exists.
//     if (File(path).existsSync()) {
//       debugPrint('Database already exists.');
//       // Open the database temporarily to get its version.
//       final Database tempDb = await openDatabase(path);
//       final int currentVersion = await tempDb.getVersion();
//       debugPrint('Current version: $currentVersion');
//       await tempDb.close();

//       // kPreviousVersion is updated in the Constants class.
//       if (currentVersion < Constants.kNewVersion) {
//         debugPrint('Database needs to be recreated.');
//         await File(path).delete();
//       }
//     }

//     // If the file does not exist (or was just deleted), copy the pre-populated database from assets.
//     if (File(path).existsSync()) {
//       debugPrint('Copying database from assets.');
//       final ByteData data = await rootBundle.load(
//         'assets/databases/service_provider_contact_info.db',
//       );
//       final List<int> bytes = data.buffer.asUint8List(
//         data.offsetInBytes,
//         data.lengthInBytes,
//       );
//       await File(path).writeAsBytes(bytes, flush: true);
//     }

//     // Finally, open the database with the new version number.
//     // kNewVersion is updated in the Constants class.
//     // If you do not update the version number, the database will not be recreated in the devices.
//     return await openDatabase(path, version: Constants.kNewVersion);
//   }

//   Future<List<ServiceProviderContactInfo>> searchProviders({
//     String query = '',
//     String? typeFilter,
//     String? stateFilter,
//   }) async {
//     final db = await instance.database;
//     String whereClause = '';
//     final List<dynamic> whereArgs = [];

//     // We're not using a free-text query in this new version, so only use type and state.
//     if (typeFilter != null && typeFilter.isNotEmpty) {
//       whereClause += 'LOWER(typeOfBusiness) = ?';
//       whereArgs.add(typeFilter.toLowerCase());
//     }

//     if (stateFilter != null && stateFilter.isNotEmpty) {
//       if (whereClause.isNotEmpty) {
//         whereClause += ' AND ';
//       }
//       whereClause += 'LOWER(state) = ?';
//       whereArgs.add(stateFilter.toLowerCase());
//     }

//     final result = await db.query(
//       'service_provider_contact_info',
//       where: whereClause.isEmpty ? null : whereClause,
//       whereArgs: whereClause.isEmpty ? null : whereArgs,
//     );

//     final providers =
//         result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();

//     // Sort providers alphabetically by city.
//     providers.sort((a, b) => a.city.compareTo(b.city));
//     return providers;
//   }

//   Future<void> close() async {
//     final db = await instance.database;
//     db.close();
//   }
// }
