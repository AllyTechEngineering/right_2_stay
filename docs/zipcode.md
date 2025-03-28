
# ZIP Code Proximity Sorting in Flutter (with SQLite)

This document explains how to sort service provider records by proximity to a user-entered ZIP code using real geolocation, without needing lat/lon for each provider.

---

## ✅ Recommended Strategy: Use a ZIP → Lat/Lon Lookup Table

You do **not** need to store lat/lon for each service provider.

Instead:
- Keep ZIP code on each service provider
- Add a new SQLite table: `zip_coordinates` with:
  - `zip TEXT PRIMARY KEY`
  - `latitude REAL`
  - `longitude REAL`

Then:
- Lookup the coordinates of the user-entered ZIP
- Lookup coordinates of each provider's ZIP
- Use Haversine formula to calculate distance
- Sort by that distance

---

## ✅ Example Method in `DatabaseService`

```dart
Future<List<ServiceProviderContactInfo>> searchProvidersByZip({
  required String typeFilter,
  required String zipCode,
}) async {
  final db = await instance.database;

  final enteredZip = await db.query(
    'zip_coordinates',
    where: 'zip = ?',
    whereArgs: [zipCode],
    limit: 1,
  );

  if (enteredZip.isEmpty) {
    throw Exception('Invalid ZIP code or ZIP not found.');
  }

  final enteredLat = enteredZip.first['latitude'] as double;
  final enteredLon = enteredZip.first['longitude'] as double;

  final result = await db.query(
    'service_provider_contact_info',
    where: 'LOWER(typeOfBusiness) = ?',
    whereArgs: [typeFilter.toLowerCase()],
  );

  final providers = result.map((json) => ServiceProviderContactInfo.fromMap(json)).toList();

  final withDistance = <Map<String, dynamic>>[];

  for (final provider in providers) {
    final zip = provider.zipCode;
    final zipData = await db.query(
      'zip_coordinates',
      where: 'zip = ?',
      whereArgs: [zip],
      limit: 1,
    );

    if (zipData.isNotEmpty) {
      final lat = zipData.first['latitude'] as double;
      final lon = zipData.first['longitude'] as double;
      final distance = _calculateDistance(enteredLat, enteredLon, lat, lon);
      withDistance.add({'provider': provider, 'distance': distance});
    }
  }

  withDistance.sort((a, b) => (a['distance'] as double).compareTo(b['distance'] as double));

  return withDistance.map((e) => e['provider'] as ServiceProviderContactInfo).toList();
}
```

---

## 📐 Haversine Formula Helper

```dart
double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
  const earthRadiusKm = 6371.0;

  double dLat = _degreesToRadians(lat2 - lat1);
  double dLon = _degreesToRadians(lon2 - lon1);

  double a = 
      (sin(dLat / 2) * sin(dLat / 2)) +
      cos(_degreesToRadians(lat1)) *
          cos(_degreesToRadians(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadiusKm * c;
}

double _degreesToRadians(double degrees) {
  return degrees * pi / 180;
}
```

---

## ⚠️ Option: Numeric ZIP Distance (Not Recommended)

```dart
providers.sort((a, b) {
  final zipDiffA = (int.parse(a.zipCode) - int.parse(userZip)).abs();
  final zipDiffB = (int.parse(b.zipCode) - int.parse(userZip)).abs();
  return zipDiffA.compareTo(zipDiffB);
});
```

⚠️ Not accurate. ZIPs are not spatially linear.

---

## ✅ Summary: Method Comparison

| Option                           | Accurate | Requires lat/lon per provider? | Needs ZIP → Lat/Lon table? |
|----------------------------------|----------|-------------------------------|-----------------------------|
| **ZIP lookup + distance math**   | ✅ Yes   | ❌ No                          | ✅ Yes                      |
| Numeric ZIP diff sort            | ❌ No    | ❌ No                          | ❌ No                       |

---

## 🔚 Conclusion

Use the ZIP-to-lat/lon table for best accuracy and scalability without changing your provider schema.

You can get the ZIP data from:
- https://simplemaps.com/data/us-zips
- https://www.unitedstateszipcodes.org/zip-code-database/
