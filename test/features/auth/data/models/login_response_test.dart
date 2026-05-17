import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/data/models/login_response.dart';

void main() {
  group('LoginResponse', () {
    test('fromJson creates LoginResponse with all required fields', () {
      final json = {
        'data': {
          'user': {
            'id': 'user-123',
            'first_name': 'Test',
            'last_name': 'User',
            'email': 'test@example.com',
            'phone_number': '+251911111111',
            'is_active': true,
            'role_id': 'role-001',
          },
          'access_token': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.test',
          'refresh_token': 'refresh_token_value_here',
        },
      };

      final response = LoginResponse.fromJson(json);

      expect(response.user, isNotNull);
      expect(response.user.id, 'user-123');
      expect(response.user.firstName, 'Test');
      expect(response.accessToken, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.test');
      expect(response.refreshToken, 'refresh_token_value_here');
    });

    test('fromJson parses nested user with full details', () {
      final json = {
        'data': {
          'user': {
            'id': 'user-456',
            'first_name': 'Gemechu',
            'middle_name': 'Bekele',
            'last_name': 'Tadesse',
            'email': 'gemechu@example.com',
            'phone_number': '+251912345678',
            'gender': 'male',
            'birth_date': '1995-06-15T00:00:00.000Z',
            'is_active': true,
            'role_id': 'role-contributor',
            'score': 100,
          },
          'access_token': 'access_token_123',
          'refresh_token': 'refresh_token_456',
        },
      };

      final response = LoginResponse.fromJson(json);

      expect(response.user.id, 'user-456');
      expect(response.user.firstName, 'Gemechu');
      expect(response.user.middleName, 'Bekele');
      expect(response.user.lastName, 'Tadesse');
      expect(response.user.score, 100);
      expect(response.user.birthDate, '1995-06-15');
    });

    test('fromJson throws when data is missing', () {
      final json = <String, dynamic>{};

      expect(
        () => LoginResponse.fromJson(json),
        throwsA(isA<NoSuchMethodError>()),
      );
    });

    test('fromJson throws when user is missing from data', () {
      final json = {
        'data': {
          'access_token': 'token',
          'refresh_token': 'refresh',
        },
      };

      expect(
        () => LoginResponse.fromJson(json),
        throwsA(isA<TypeError>()),
        reason: 'User.fromJson should fail when receiving null',
      );
    });
  });
}
