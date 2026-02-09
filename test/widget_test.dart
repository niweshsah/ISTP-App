// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:istp/features/biodiversity/domain/entities/biodiversity_entry.dart';
import 'package:istp/features/biodiversity/data/models/biodiversity_entry_model.dart';

void main() {
  group('BiodiversityEntry', () {
    test('should create a BiodiversityEntry with all required fields', () {
      final entry = BiodiversityEntry(
        id: 'test-id-123',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15, 10, 30),
      );

      expect(entry.id, 'test-id-123');
      expect(entry.name, 'Oak Tree');
      expect(entry.imagePath, '/path/to/image.jpg');
      expect(entry.latitude, 51.5074);
      expect(entry.longitude, -0.1278);
      expect(entry.timestamp, DateTime(2024, 1, 15, 10, 30));
    });

    test('should support value equality', () {
      final entry1 = BiodiversityEntry(
        id: 'test-id',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15),
      );

      final entry2 = BiodiversityEntry(
        id: 'test-id',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15),
      );

      expect(entry1, equals(entry2));
    });

    test('copyWith should create a copy with updated values', () {
      final original = BiodiversityEntry(
        id: 'test-id',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15),
      );

      final updated = original.copyWith(name: 'Pine Tree');

      expect(updated.id, original.id);
      expect(updated.name, 'Pine Tree');
      expect(updated.imagePath, original.imagePath);
    });
  });

  group('BiodiversityEntryModel', () {
    test('should convert to JSON correctly', () {
      final model = BiodiversityEntryModel(
        id: 'test-id',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15, 10, 30),
      );

      final json = model.toJson();

      expect(json['id'], 'test-id');
      expect(json['name'], 'Oak Tree');
      expect(json['imagePath'], '/path/to/image.jpg');
      expect(json['latitude'], 51.5074);
      expect(json['longitude'], -0.1278);
      expect(json['timestamp'], '2024-01-15T10:30:00.000');
    });

    test('should parse from JSON correctly', () {
      final json = {
        'id': 'test-id',
        'name': 'Oak Tree',
        'imagePath': '/path/to/image.jpg',
        'latitude': 51.5074,
        'longitude': -0.1278,
        'timestamp': '2024-01-15T10:30:00.000',
      };

      final model = BiodiversityEntryModel.fromJson(json);

      expect(model.id, 'test-id');
      expect(model.name, 'Oak Tree');
      expect(model.imagePath, '/path/to/image.jpg');
      expect(model.latitude, 51.5074);
      expect(model.longitude, -0.1278);
      expect(model.timestamp, DateTime(2024, 1, 15, 10, 30));
    });

    test('should convert from entity correctly', () {
      final entity = BiodiversityEntry(
        id: 'test-id',
        name: 'Oak Tree',
        imagePath: '/path/to/image.jpg',
        latitude: 51.5074,
        longitude: -0.1278,
        timestamp: DateTime(2024, 1, 15),
      );

      final model = BiodiversityEntryModel.fromEntity(entity);

      expect(model.id, entity.id);
      expect(model.name, entity.name);
      expect(model.imagePath, entity.imagePath);
    });
  });
}
