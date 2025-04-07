import 'package:flutter/foundation.dart';
import 'package:right_2_stay/app.dart';
import 'package:right_2_stay/models/srv_prov_contact_info_model.dart';
import 'dart:math';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_error.dart';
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
    try {
      if (_database != null) return _database!;
      _database = await _initDB('service_provider_zip.db');
      debugPrint('Database initialized.');
      // Check if the database is open.
      if (_database == null) {
        debugPrint('Database is null.');
        throw Exception('Database not initialized.');
      }
      return _database!;
    } catch (e) {
      debugPrint('Error getting database: $e');
      return Future.error('Error getting database: $e');
    } finally {
      debugPrint('Database instance retrieved.');
    }
  }

  Future<Database> _initDB(String fileName) async {
    try {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final path = join(documentsDirectory.path, fileName);
      if (File(path).existsSync()) {
        debugPrint('Database already exists.');
        final Database tempDb = await openDatabase(path);
        final int currentVersion = await tempDb.getVersion();
        debugPrint('Current database version: $currentVersion');
        await tempDb.close();
        if (currentVersion < Constants.kNewVersion) {
          debugPrint('Database needs to be recreated.');
          await File(path).delete();
        }
      }
      // ✅ NEW: if the file was deleted (or didn't exist originally), copy it from assets
      if (!File(path).existsSync()) {
        debugPrint('Copying database from assets.');
        final ByteData data = await rootBundle.load(
          'assets/databases/service_provider_zip.db',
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
    } catch (e) {
      debugPrint('Error initializing database: $e');
      return Future.error('Error initializing database: $e');
    }
  }

  // not referenced in the code
  // Future<List<SrvProvContactInfoModel>> searchProviders({
  //   required BuildContext context,
  //   String query = '',
  //   String? typeFilter,
  //   String? stateFilter,
  // }) async {
  //   debugPrint('Searching for providers with query: $query');
  //   try {
  //     final db = await instance.database;
  //     String whereClause = '';
  //     final List<dynamic> whereArgs = [];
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
  //         result.map((json) => SrvProvContactInfoModel.fromMap(json)).toList();
  //     // Sort providers alphabetically by city.
  //     providers.sort((a, b) => a.state.compareTo(b.state));
  //     return providers;
  //   } catch (e) {
  //     CustomError.show(context, e);
  //     return [];
  //   }
  // }

  // not referenced in the code
  Future<void> close() async {
    try {
      final db = await instance.database;
      db.close();
    } catch (e) {
      debugPrint('Error closing database: $e');
    } finally {
      _database = null; // Reset the database instance
      debugPrint('Database closed and instance reset.');
    }
  }

  // not referenced in the code
  // Future<List<SrvProvContactInfoModel>> searchProvidersByZip({
  //   required BuildContext context,
  //   required String typeFilter,
  //   required String zipCode,
  // }) async {
  //   final localizations = AppLocalizations.of(context)!;
  //   debugPrint('Searching for providers by zip code: $zipCode');
  //   try {
  //     final db = await instance.database;

  //     enteredZip = await db.query(
  //       'zip_code_database',
  //       where: 'zip = ?',
  //       whereArgs: [zipCode],
  //       limit: 1,
  //     );
  //     // Checks if the entered zip code is valid
  //     if (enteredZip.isEmpty) {
  //       CustomError.show(context, localizations.service_invalid_zip_code);
  //       return [];
  //     }

  //     final enteredLat = enteredZip.first['latitude'] as double;
  //     final enteredLon = enteredZip.first['longitude'] as double;

  //     // Step 2: Filter service providers by type
  //     final result = await db.query(
  //       'service_provider_contact_info',
  //       where: 'LOWER(typeOfBusiness) = ?',
  //       whereArgs: [typeFilter.toLowerCase()],
  //     );
  //     final providers =
  //         result.map((json) => SrvProvContactInfoModel.fromMap(json)).toList();
  //     final withDistance = <Map<String, dynamic>>[];

  //     // Step 3: Get distance for each provider
  //     for (final provider in providers) {
  //       final zip = provider.zipCode;
  //       final zipData = await db.query(
  //         'zip_code_database',
  //         where: 'zip = ?',
  //         whereArgs: [zip],
  //         limit: 1,
  //       );
  //       if (zipData.isNotEmpty) {
  //         final lat = zipData.first['latitude'] as double;
  //         final lon = zipData.first['longitude'] as double;
  //         final distanceInMiles =
  //             (_calculateDistance(enteredLat, enteredLon, lat, lon) * 0.621371);
  //         provider.distance = distanceInMiles.toStringAsFixed(
  //           1,
  //         ); // ✔️ store as string
  //         withDistance.add({'provider': provider, 'distance': distanceInMiles});
  //       }
  //     }
  //     // Step 4: Sort by distance
  //     withDistance.sort(
  //       (a, b) => (a['distance'] as double).compareTo(b['distance'] as double),
  //     );
  //     return withDistance
  //         .map((e) => e['provider'] as SrvProvContactInfoModel)
  //         .toList();
  //   } catch (e) {
  //     CustomError.show(context, e);
  //     return [];
  //   }
  // }

  // not referenced in the code
  /// Searches for service providers by ZIP code with city, state and radius filters.
  // Future<List<SrvProvContactInfoModel>> searchProvidersByZipWithFilters({
  //   required BuildContext context,
  //   required String zipCode,
  //   String? city,
  //   String? state,
  //   required String typeFilter,
  //   int? radiusInMiles,
  // }) async {
  //   final localizations = AppLocalizations.of(context)!;
  //   debugPrint('searchProvidersByZipWithFilters called');
  //   try {
  //     final db = await instance.database;

  //     // Step 1: Lookup the latitude/longitude for the user's input ZIP
  //     enteredZip = await db.query(
  //       'zip_code_database',
  //       where: 'zip = ?',
  //       whereArgs: [zipCode],
  //       limit: 1,
  //     );

  //     if (enteredZip.isEmpty) {
  //       CustomError.show(context, localizations.service_invalid_zip_code);
  //       return [];
  //     }

  //     final enteredLat = enteredZip.first['latitude'] as double;
  //     final enteredLon = enteredZip.first['longitude'] as double;

  //     // Step 2: Load providers of the specified type
  //     final providerResults = await db.query(
  //       'service_provider_contact_info',
  //       where: 'LOWER(typeOfBusiness) = ?',
  //       whereArgs: [typeFilter.toLowerCase()],
  //     );

  //     final allProviders =
  //         providerResults
  //             .map((json) => SrvProvContactInfoModel.fromMap(json))
  //             .toList();

  //     final List<Map<String, dynamic>> withDistance = [];

  //     // Step 3: Loop through providers and calculate distance
  //     for (final provider in allProviders) {
  //       final providerZip = provider.zipCode;

  //       final zipData = await db.query(
  //         'zip_code_database',
  //         where: 'zip = ?',
  //         whereArgs: [providerZip],
  //         limit: 1,
  //       );

  //       if (zipData.isNotEmpty) {
  //         final lat = zipData.first['latitude'] as double;
  //         final lon = zipData.first['longitude'] as double;

  //         // Calculate distance between entered zip and provider zip
  //         final distanceInMiles =
  //             _calculateDistance(enteredLat, enteredLon, lat, lon) * 0.621371;
  //         provider.distance = distanceInMiles.toStringAsFixed(1);

  //         // Step 4: Apply optional filters
  //         final cityMatches =
  //             city == null ||
  //             city.isEmpty ||
  //             provider.city.toLowerCase() == city.toLowerCase();

  //         final stateMatches =
  //             state == null ||
  //             state.isEmpty ||
  //             provider.state.toLowerCase() == state.toLowerCase();

  //         // ✅ NEW: Radius filter
  //         if (radiusInMiles != null && distanceInMiles > radiusInMiles) {
  //           continue; // Skip this provider if it's too far
  //         }

  //         if (cityMatches && stateMatches) {
  //           withDistance.add({
  //             'provider': provider,
  //             'distance': distanceInMiles,
  //           });
  //         }
  //       }
  //     }

  //     // Step 5: Sort by distance before returning
  //     withDistance.sort(
  //       (a, b) => (a['distance'] as double).compareTo(b['distance'] as double),
  //     );

  //     return withDistance
  //         .map((e) => e['provider'] as SrvProvContactInfoModel)
  //         .toList();
  //   } catch (e) {
  //     CustomError.show(context, e);
  //     return [];
  //   }
  // }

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

  Future<List<SrvProvContactInfoModel>> getAllLegalProvidersWithDistance({
    required BuildContext context,
    required String zipCode,
    int? radiusInMiles,
  }) async {
    final localizations = AppLocalizations.of(context)!;

    try {
      final db = await instance.database;

      enteredZip = await db.query(
        'zip_code_database',
        where: 'zip = ?',
        whereArgs: [zipCode],
        limit: 1,
      );

      // if (enteredZip.isEmpty) {
      //   CustomError.show(context, localizations.service_invalid_zip_code);
      //   return [];
      // }

      // Check if the entered zip code is valid
      if (enteredZip.isEmpty) {
        debugPrint('Entered zip code is empty or invalid.');
        CustomError.show(context, localizations.service_invalid_zip_code);
        return [];
      }

      // if (enteredZip.isEmpty) {
      //   CustomError.show(context, localizations.service_invalid_zip_code);
      //   return [];
      // }

      final enteredLat = enteredZip.first['latitude'] as double;
      final enteredLon = enteredZip.first['longitude'] as double;
      final providerResults = await db.query(
        'service_provider_contact_info',
        where: 'LOWER(typeOfBusiness) = ?',
        whereArgs: ['legal'],
      );
      // debugPrint('Provider results: $providerResults');
      final allProviders =
          providerResults
              .map((json) => SrvProvContactInfoModel.fromMap(json))
              .toList();

      final filteredProviders = <SrvProvContactInfoModel>[];

      for (final provider in allProviders) {
        final providerZip = provider.zipCode;

        final zipData = await db.query(
          'zip_code_database',
          where: 'zip = ?',
          whereArgs: [providerZip],
          limit: 1,
        );
        if (zipData.isNotEmpty) {
          final lat = zipData.first['latitude'] as double;
          final lon = zipData.first['longitude'] as double;
          final distanceInMiles =
              _calculateDistance(enteredLat, enteredLon, lat, lon) * 0.621371;

          if (radiusInMiles != null && distanceInMiles > radiusInMiles) {
            continue; // skip if out of range
          }

          provider.distance = distanceInMiles.toStringAsFixed(1);

          // Ensure null or empty city/state don't crash sort logic later
          provider.city = provider.city.isNotEmpty ? provider.city : '';
          provider.state = provider.state.isNotEmpty ? provider.state : '';

          filteredProviders.add(provider);
        }
      }

      return filteredProviders;
    } catch (e) {
      debugPrint('Error getting all legal providers with distance: $e');
      CustomError.show(context, e);
      return [];
    }
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }
}
