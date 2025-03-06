import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class ServiceProviderContactInfoRepository {
  static final ServiceProviderContactInfoRepository instance =
      ServiceProviderContactInfoRepository._init();

  static Database? _database;

  ServiceProviderContactInfoRepository._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('service_provider_contact_info.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE service_provider_contact_info (
        id $idType,
        typeOfBusiness $textType,
        companyName $textType,
        websiteUrl $textType,
        contactName $textType,
        streetAddress $textType,
        city $textType,
        state $textType,
        zipCode $textType,
        mobilePhoneNumber $textType,
        officePhoneNumber $textType,
        emailAddress $textType
      )
    ''');
  }

  Future<ServiceProviderContactInfo> create(ServiceProviderContactInfo info) async {
    final db = await instance.database;
    final id = await db.insert('service_provider_contact_info', info.toMap());
    return info.copyWith(id: id);
  }

  Future<List<ServiceProviderContactInfo>> readAllProviders() async {
    final db = await instance.database;
    final result = await db.query('service_provider_contact_info');
    return result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();
  }

  Future<List<ServiceProviderContactInfo>> searchProviders({String query = '', String? typeFilter}) async {
    final db = await instance.database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (query.isNotEmpty) {
      whereClause += '(LOWER(companyName) LIKE ? OR LOWER(contactName) LIKE ? OR LOWER(websiteUrl) LIKE ?)';
      whereArgs.addAll([
        '%${query.toLowerCase()}%',
        '%${query.toLowerCase()}%',
        '%${query.toLowerCase()}%',
      ]);
    }

    if (typeFilter != null && typeFilter.isNotEmpty) {
      if (whereClause.isNotEmpty) {
        whereClause += ' AND ';
      }
      whereClause += 'LOWER(typeOfBusiness) = ?';
      whereArgs.add(typeFilter.toLowerCase());
    }

    final result = await db.query(
      'service_provider_contact_info',
      where: whereClause.isEmpty ? null : whereClause,
      whereArgs: whereClause.isEmpty ? null : whereArgs,
    );
    return result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
