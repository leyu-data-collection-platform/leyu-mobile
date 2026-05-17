import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/data/models/new_user.dart';

void main() {
  group('NewUser', () {
    test('toJson serializes all fields correctly', () {
      final newUser = NewUser(
        firstName: 'Gemechu',
        middleName: 'Bekele',
        lastName: 'Tadesse',
        birthDate: '1995-06-15',
        gender: 'male',
        languageId: 'lang-001',
        dialectId: 'dialect-001',
        email: 'gemechu@example.com',
        password: 'securePassword123',
      );

      final json = newUser.toJson();

      expect(json['first_name'], 'Gemechu');
      expect(json['middle_name'], 'Bekele');
      expect(json['last_name'], 'Tadesse');
      expect(json['birth_date'], '1995-06-15');
      expect(json['gender'], 'male');
      expect(json['language_id'], 'lang-001');
      expect(json['dialect_id'], 'dialect-001');
      expect(json['email'], 'gemechu@example.com');
      expect(json['password'], 'securePassword123');
    });

    test('toJson uses snake_case keys', () {
      final newUser = NewUser(
        firstName: 'Test',
        middleName: 'Middle',
        lastName: 'User',
        birthDate: '2000-01-01',
        gender: 'female',
        languageId: 'lang-002',
        dialectId: 'dialect-002',
        email: 'test@example.com',
        password: 'pass123',
      );

      final json = newUser.toJson();

      // Verify all keys use snake_case format
      expect(json.containsKey('first_name'), true);
      expect(json.containsKey('middle_name'), true);
      expect(json.containsKey('last_name'), true);
      expect(json.containsKey('birth_date'), true);
      expect(json.containsKey('gender'), true);
      expect(json.containsKey('language_id'), true);
      expect(json.containsKey('dialect_id'), true);
      expect(json.containsKey('email'), true);
      expect(json.containsKey('password'), true);

      // Verify no camelCase keys
      expect(json.containsKey('firstName'), false);
      expect(json.containsKey('lastName'), false);
      expect(json.containsKey('languageId'), false);
    });

    test('toJson returns exactly 9 keys', () {
      final newUser = NewUser(
        firstName: 'A',
        middleName: 'B',
        lastName: 'C',
        birthDate: '2000-01-01',
        gender: 'male',
        languageId: 'l1',
        dialectId: 'd1',
        email: 'a@b.com',
        password: 'pwd',
      );

      final json = newUser.toJson();
      expect(json.length, 9);
    });

    test('fields are mutable', () {
      final newUser = NewUser(
        firstName: 'Original',
        middleName: 'Middle',
        lastName: 'Name',
        birthDate: '2000-01-01',
        gender: 'male',
        languageId: 'lang-001',
        dialectId: 'dialect-001',
        email: 'original@example.com',
        password: 'password123',
      );

      newUser.firstName = 'Updated';
      newUser.email = 'updated@example.com';

      expect(newUser.firstName, 'Updated');
      expect(newUser.email, 'updated@example.com');
      expect(newUser.toJson()['first_name'], 'Updated');
      expect(newUser.toJson()['email'], 'updated@example.com');
    });
  });
}
