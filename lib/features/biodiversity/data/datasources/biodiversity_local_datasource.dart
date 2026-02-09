import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/biodiversity_entry.dart';
import '../models/biodiversity_entry_model.dart';

/// Abstract class defining the local data source interface
/// This can be implemented with SQLite, Hive, SharedPreferences, etc.
abstract class BiodiversityLocalDataSource {
  /// Adds a new biodiversity entry to local storage
  Future<BiodiversityEntryModel> addEntry(BiodiversityEntry entry);

  /// Gets all biodiversity entries from local storage
  Future<List<BiodiversityEntryModel>> getAllEntries();

  /// Gets a specific biodiversity entry by ID
  Future<BiodiversityEntryModel> getEntry(String id);

  /// Deletes a biodiversity entry by ID
  Future<bool> deleteEntry(String id);

  /// Updates an existing biodiversity entry
  Future<BiodiversityEntryModel> updateEntry(BiodiversityEntry entry);
}

/// Mock implementation of [BiodiversityLocalDataSource]
/// Stores data in memory and logs to console
/// This can be easily swapped with SQLite or Firebase implementation
class MockBiodiversityLocalDataSource implements BiodiversityLocalDataSource {
  // In-memory storage for mock data
  final Map<String, BiodiversityEntryModel> _storage = {};

  MockBiodiversityLocalDataSource() {
    _log('MockBiodiversityLocalDataSource initialized');
    _log('Ready to swap with SQLite or Firebase implementation');
  }

  void _log(String message) {
    developer.log(
      message,
      name: 'BiodiversityDataSource',
      time: DateTime.now(),
    );
    // Note: In debug builds, logs are visible in DevTools
    // To enable console output, use: flutter run --dart-define=DEBUG=true
    assert(() {
      // ignore: avoid_print
      // ignore: avoid_print - This is intentional for debugging
      debugPrint('[BiodiversityDataSource] $message');
      return true;
    }());
  }

  @override
  Future<BiodiversityEntryModel> addEntry(BiodiversityEntry entry) async {
    // Simulate network/database delay
    await Future.delayed(const Duration(milliseconds: 300));

    final model = BiodiversityEntryModel.fromEntity(entry);
    _storage[model.id] = model;

    _log('=== NEW ENTRY ADDED ===');
    _log('ID: ${model.id}');
    _log('Name: ${model.name}');
    _log('Image Path: ${model.imagePath}');
    _log('Latitude: ${model.latitude}');
    _log('Longitude: ${model.longitude}');
    _log('Timestamp: ${model.timestamp.toIso8601String()}');
    _log('JSON: ${model.toJson()}');
    _log('Total entries in storage: ${_storage.length}');
    _log('======================');

    return model;
  }

  @override
  Future<List<BiodiversityEntryModel>> getAllEntries() async {
    // Simulate network/database delay
    await Future.delayed(const Duration(milliseconds: 200));

    final entries = _storage.values.toList();

    // Sort by timestamp, newest first
    entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    _log('=== FETCHING ALL ENTRIES ===');
    _log('Total entries: ${entries.length}');
    for (final entry in entries) {
      _log('  - ${entry.name} (${entry.id})');
    }
    _log('============================');

    return entries;
  }

  @override
  Future<BiodiversityEntryModel> getEntry(String id) async {
    // Simulate network/database delay
    await Future.delayed(const Duration(milliseconds: 100));

    final entry = _storage[id];

    if (entry == null) {
      _log('=== ENTRY NOT FOUND ===');
      _log('Requested ID: $id');
      _log('======================');
      throw const DatabaseException('Entry not found');
    }

    _log('=== ENTRY RETRIEVED ===');
    _log('ID: ${entry.id}');
    _log('Name: ${entry.name}');
    _log('======================');

    return entry;
  }

  @override
  Future<bool> deleteEntry(String id) async {
    // Simulate network/database delay
    await Future.delayed(const Duration(milliseconds: 200));

    final entry = _storage.remove(id);

    if (entry == null) {
      _log('=== DELETE FAILED ===');
      _log('Entry not found: $id');
      _log('====================');
      throw const DatabaseException('Entry not found');
    }

    _log('=== ENTRY DELETED ===');
    _log('ID: $id');
    _log('Name: ${entry.name}');
    _log('Remaining entries: ${_storage.length}');
    _log('====================');

    return true;
  }

  @override
  Future<BiodiversityEntryModel> updateEntry(BiodiversityEntry entry) async {
    // Simulate network/database delay
    await Future.delayed(const Duration(milliseconds: 200));

    if (!_storage.containsKey(entry.id)) {
      _log('=== UPDATE FAILED ===');
      _log('Entry not found: ${entry.id}');
      _log('====================');
      throw const DatabaseException('Entry not found');
    }

    final model = BiodiversityEntryModel.fromEntity(entry);
    _storage[model.id] = model;

    _log('=== ENTRY UPDATED ===');
    _log('ID: ${model.id}');
    _log('Name: ${model.name}');
    _log('JSON: ${model.toJson()}');
    _log('====================');

    return model;
  }
}
