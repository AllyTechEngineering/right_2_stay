import 'package:flutter/foundation.dart';
import 'dart:math';

import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/services.dart'; // For rootBundle

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static late List<Map<String, Object?>> enteredZip;
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('service_provider_zip.db');
    // debugPrint('Database initialized.');
    // Check if the database is open.
    if (_database == null) {
      debugPrint('Database is null.');
      throw Exception('Database not initialized.');
    }
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    // Get the device's documents directory.
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, fileName);

    // Check if the database file already exists.
    if (File(path).existsSync()) {
      // debugPrint('Database already exists.');
      // Open the database temporarily to get its version.
      final Database tempDb = await openDatabase(path);
      final int currentVersion = await tempDb.getVersion();
      debugPrint('Current database version: $currentVersion');
      await tempDb.close();

      // kPreviousVersion is updated in the Constants class.
      if (currentVersion < Constants.kNewVersion) {
        debugPrint('Database needs to be recreated.');
        await File(path).delete();
      }
    }

    // If the file does not exist (or was just deleted), copy the pre-populated database from assets.
    if (File(path).existsSync()) {
      debugPrint('Copying database from assets.');
      final ByteData data = await rootBundle.load(
        'assets/databases/service_provider_contact_info.db',
      );
      final List<int> bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      await File(path).writeAsBytes(bytes, flush: true);
    }

    // Finally, open the database with the new version number.
    // kNewVersion is updated in the Constants class.
    // If you do not update the version number, the database will not be recreated in the devices.
    return await openDatabase(path, version: Constants.kNewVersion);
  }

  Future<List<ServiceProviderContactInfo>> searchProviders({
    String query = '',
    String? typeFilter,
    String? stateFilter,
  }) async {
    final db = await instance.database;
    String whereClause = '';
    final List<dynamic> whereArgs = [];

    // We're not using a free-text query in this new version, so only use type and state.
    if (typeFilter != null && typeFilter.isNotEmpty) {
      whereClause += 'LOWER(typeOfBusiness) = ?';
      whereArgs.add(typeFilter.toLowerCase());
    }

    if (stateFilter != null && stateFilter.isNotEmpty) {
      if (whereClause.isNotEmpty) {
        whereClause += ' AND ';
      }
      whereClause += 'LOWER(state) = ?';
      whereArgs.add(stateFilter.toLowerCase());
    }

    final result = await db.query(
      'service_provider_contact_info',
      where: whereClause.isEmpty ? null : whereClause,
      whereArgs: whereClause.isEmpty ? null : whereArgs,
    );

    final providers =
        result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();

    // Sort providers alphabetically by city.
    providers.sort((a, b) => a.city.compareTo(b.city));
    return providers;
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }

  Future<List<ServiceProviderContactInfo>> getAllServiceProviders() async {
    final db = await database;

    final result = await db.query('service_provider_contact_info');

    return result
        .map((json) => ServiceProviderContactInfo.fromMap(json))
        .toList();
  }

  Future<List<ServiceProviderContactInfo>> searchProvidersByZip({
    required String typeFilter,
    required String zipCode,
  }) async {
    // debugPrint('Searching for providers in ZIP: $zipCode');
    // debugPrint('Type filter: $typeFilter');
    final db = await instance.database;

    // Step 1: Get lat/lon for the entered ZIP
    try {
      // debugPrint('Querying ZIP coordinates...');
      enteredZip = await db.query(
        'zip_code_database',
        where: 'zip = ?',
        whereArgs: [zipCode],
        limit: 1,
      );
    } on Exception catch (e) {
      debugPrint('Error querying ZIP coordinates: $e');
    }
    debugPrint('ZIP coordinates: $enteredZip');
    try {
      if (enteredZip.isEmpty) {
        // debugPrint('ZIP code not found.');
      } else {
        // debugPrint('ZIP code found: $enteredZip');
      }
    } on Exception catch (e) {
      debugPrint('Error processing ZIP code: $e');
    }

    if (enteredZip.isEmpty) {
      debugPrint('Invalid ZIP code or ZIP not found.');
    }

    final enteredLat = enteredZip.first['latitude'] as double;
    final enteredLon = enteredZip.first['longitude'] as double;

    // Step 2: Filter service providers by type
    final result = await db.query(
      'service_provider_contact_info',
      where: 'LOWER(typeOfBusiness) = ?',
      whereArgs: [typeFilter.toLowerCase()],
    );

    final providers =
        result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();

    final withDistance = <Map<String, dynamic>>[];

    // Step 3: Get distance for each provider
    for (final provider in providers) {
      // debugPrint('Provider: $provider, ZIP: ${provider.zipCode}');
      final zip = provider.zipCode;
      final zipData = await db.query(
        'zip_code_database',
        where: 'zip = ?',
        whereArgs: [zip],
        limit: 1,
      );
      // debugPrint('ZIP data: $zipData');
      if (zipData.isNotEmpty) {
        // debugPrint('ZIP data found: $zipData');
        final lat = zipData.first['latitude'] as double;
        final lon = zipData.first['longitude'] as double;
        final distance = _calculateDistance(enteredLat, enteredLon, lat, lon);
        // debugPrint('Distance: $distance km');
        withDistance.add({'provider': provider, 'distance': distance});
        // debugPrint('Provider: $provider, Distance: $distance km');
      }
    }

    // Step 4: Sort by distance
    withDistance.sort(
      (a, b) => (a['distance'] as double).compareTo(b['distance'] as double),
    );
    // debugPrint('Sorted providers by distance: $withDistance');
    return withDistance
        .map((e) => e['provider'] as ServiceProviderContactInfo)
        .toList();
  }

  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a =
        (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }
}
