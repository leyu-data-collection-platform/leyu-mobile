import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/data/models/verification_response.dart';

void main() {
  group('VerificationResponse', () {
    test('fromJson creates VerificationResponse correctly', () {
      final json = {
        'user': {
          'phone_number': '+251912345678',
          'is_active': true,
          'role_id': 'role-001',
          'id': 'user-123',
          'created_date': '2025-01-01T00:00:00.000Z',
          'updated_date': '2025-01-01T00:00:00.000Z',
        },
        'access_token': 'jwt_token_here',
      };

      final response = VerificationResponse.fromJson(json);

      expect(response.user.phoneNumber, '+251912345678');
      expect(response.user.isActive, true);
      expect(response.user.roleId, 'role-001');
      expect(response.user.id, 'user-123');
      expect(response.accessToken, 'jwt_token_here');
    });

    test('toJson serializes correctly and round-trips', () {
      final json = {
        'user': {
          'phone_number': '+251911111111',
          'is_active': false,
          'role_id': 'role-002',
          'first_name': 'Test',
          'middle_name': null,
          'last_name': 'User',
          'email': 'test@example.com',
          'profile_picture': null,
          'birth_date': null,
          'gender': 'male',
          'created_by': null,
          'updated_by': null,
          'language_id': 'lang-001',
          'dialect_id': 'dialect-001',
          'woreda': null,
          'city': 'Addis Ababa',
          'zone_id': null,
          'region_id': null,
          'sectors': null,
          'id': 'user-456',
          'created_date': '2025-06-01T10:00:00.000Z',
          'updated_date': '2025-06-01T10:00:00.000Z',
        },
        'access_token': 'access_token_123',
      };

      final response = VerificationResponse.fromJson(json);
      final outputJson = response.toJson();

      expect(outputJson['access_token'], 'access_token_123');
      expect(outputJson['user'], isA<Map<String, dynamic>>());
      expect(outputJson['user']['id'], 'user-456');
      expect(outputJson['user']['city'], 'Addis Ababa');
    });
  });

  group('VerificationResponse.User', () {
    test('fromJson creates User with all required fields', () {
      final json = {
        'phone_number': '+251912345678',
        'is_active': true,
        'role_id': 'role-001',
        'id': 'user-123',
        'created_date': '2025-01-01T00:00:00.000Z',
        'updated_date': '2025-01-01T00:00:00.000Z',
      };

      final user = User.fromJson(json);

      expect(user.phoneNumber, '+251912345678');
      expect(user.isActive, true);
      expect(user.roleId, 'role-001');
      expect(user.id, 'user-123');
      expect(user.createdDate, '2025-01-01T00:00:00.000Z');
      expect(user.updatedDate, '2025-01-01T00:00:00.000Z');
    });

    test('fromJson handles all optional fields', () {
      final json = {
        'phone_number': '+251912345678',
        'is_active': true,
        'role_id': 'role-001',
        'first_name': 'Gemechu',
        'middle_name': 'Bekele',
        'last_name': 'Tadesse',
        'email': 'gemechu@example.com',
        'profile_picture': 'https://example.com/pic.jpg',
        'birth_date': '1995-06-15',
        'gender': 'male',
        'created_by': 'admin',
        'updated_by': 'admin',
        'language_id': 'lang-001',
        'dialect_id': 'dialect-001',
        'woreda': 'Woreda-1',
        'city': 'Addis Ababa',
        'zone_id': 'zone-001',
        'region_id': 'region-001',
        'sectors': 'technology',
        'id': 'user-789',
        'created_date': '2025-06-01T10:00:00.000Z',
        'updated_date': '2025-06-15T12:00:00.000Z',
      };

      final user = User.fromJson(json);

      expect(user.firstName, 'Gemechu');
      expect(user.middleName, 'Bekele');
      expect(user.lastName, 'Tadesse');
      expect(user.email, 'gemechu@example.com');
      expect(user.profilePicture, 'https://example.com/pic.jpg');
      expect(user.birthDate, '1995-06-15');
      expect(user.gender, 'male');
      expect(user.languageId, 'lang-001');
      expect(user.dialectId, 'dialect-001');
      expect(user.woreda, 'Woreda-1');
      expect(user.city, 'Addis Ababa');
      expect(user.zoneId, 'zone-001');
      expect(user.regionId, 'region-001');
      expect(user.sectors, 'technology');
    });

    test('toJson contains all fields', () {
      final user = User(
        phoneNumber: '+251912345678',
        isActive: true,
        roleId: 'role-001',
        firstName: 'Test',
        id: 'user-001',
        createdDate: '2025-01-01T00:00:00.000Z',
        updatedDate: '2025-01-01T00:00:00.000Z',
      );

      final json = user.toJson();

      expect(json.containsKey('is_active'), true);
      expect(json.containsKey('role_id'), true);
      expect(json.containsKey('first_name'), true);
      expect(json.containsKey('id'), true);
      expect(json.containsKey('created_date'), true);
      expect(json.containsKey('updated_date'), true);
      // Note: phone_number is not in toJson - it's only in fromJson
    });

    test('fromJson with null optional fields', () {
      final json = {
        'phone_number': '+251911111111',
        'is_active': false,
        'role_id': 'role-001',
        'first_name': null,
        'middle_name': null,
        'last_name': null,
        'email': null,
        'profile_picture': null,
        'birth_date': null,
        'gender': null,
        'created_by': null,
        'updated_by': null,
        'language_id': null,
        'dialect_id': null,
        'woreda': null,
        'city': null,
        'zone_id': null,
        'region_id': null,
        'sectors': null,
        'id': 'user-minimal',
        'created_date': '2025-01-01T00:00:00.000Z',
        'updated_date': '2025-01-01T00:00:00.000Z',
      };

      final user = User.fromJson(json);

      expect(user.firstName, isNull);
      expect(user.middleName, isNull);
      expect(user.lastName, isNull);
      expect(user.email, isNull);
      expect(user.city, isNull);
    });
  });
}
