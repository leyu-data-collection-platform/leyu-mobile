import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/data/models/user.dart';
import 'package:leyu_mobile/features/auth/data/models/dialect.dart';
import 'package:leyu_mobile/features/auth/data/models/language.dart';

void main() {
  group('User', () {
    test('fromJson creates User with all fields', () {
      final json = {
        'id': 'user-123',
        'first_name': 'Gemechu',
        'middle_name': 'Bekele',
        'last_name': 'Tadesse',
        'email': 'gemechu@example.com',
        'phone_number': '+251912345678',
        'profile_picture': 'https://example.com/avatar.jpg',
        'gender': 'male',
        'birth_date': '1995-06-15T00:00:00.000Z',
        'is_active': true,
        'role_id': 'role-contributor',
        'role': {'id': 'role-001', 'name': 'contributor'},
        'language': {'id': 'lang-001', 'code': 'am', 'name': 'Amharic'},
        'dialect': {'id': 'dialect-001', 'name': 'Shewa'},
        'score': 150,
      };

      final user = User.fromJson(json);

      expect(user.id, 'user-123');
      expect(user.firstName, 'Gemechu');
      expect(user.middleName, 'Bekele');
      expect(user.lastName, 'Tadesse');
      expect(user.email, 'gemechu@example.com');
      expect(user.phoneNumber, '+251912345678');
      expect(user.profilePicture, 'https://example.com/avatar.jpg');
      expect(user.gender, 'male');
      expect(user.birthDate, '1995-06-15');
      expect(user.isActive, true);
      expect(user.roleId, 'role-contributor');
      expect(user.score, 150);
    });

    test('fromJson handles null optional fields', () {
      final json = <String, dynamic>{
        'id': 'user-123',
        'first_name': null,
        'middle_name': null,
        'last_name': null,
        'email': null,
        'phone_number': null,
        'profile_picture': null,
        'gender': null,
        'birth_date': null,
        'is_active': null,
        'role_id': null,
        'role': null,
        'language': null,
        'dialect': null,
        'score': null,
      };

      final user = User.fromJson(json);

      expect(user.id, 'user-123');
      expect(user.firstName, isNull);
      expect(user.middleName, isNull);
      expect(user.lastName, isNull);
      expect(user.email, isNull);
      expect(user.phoneNumber, isNull);
      expect(user.profilePicture, isNull);
      expect(user.gender, isNull);
      expect(user.birthDate, isNull);
      expect(user.isActive, isNull);
      expect(user.role, isNull);
      expect(user.language, isNull);
      expect(user.dialect, isNull);
      expect(user.score, isNull);
    });

    test('fromJson parses birth_date correctly by stripping time', () {
      final json = {
        'id': 'user-123',
        'birth_date': '2000-01-15T10:30:00.000Z',
      };

      final user = User.fromJson(json);
      expect(user.birthDate, '2000-01-15');
    });

    test('fromJson handles missing keys gracefully', () {
      final json = <String, dynamic>{'id': 'user-minimal'};

      final user = User.fromJson(json);

      expect(user.id, 'user-minimal');
      expect(user.firstName, isNull);
      expect(user.role, isNull);
      expect(user.language, isNull);
      expect(user.dialect, isNull);
    });

    test('fromJson parses nested Role correctly', () {
      final json = {
        'id': 'user-123',
        'role': {'id': 'role-admin', 'name': 'admin'},
      };

      final user = User.fromJson(json);

      expect(user.role, isNotNull);
      expect(user.role!.id, 'role-admin');
      expect(user.role!.name, 'admin');
    });

    test('fromJson parses nested Language correctly', () {
      final json = {
        'id': 'user-123',
        'language': {'id': 'lang-001', 'code': 'om', 'name': 'Oromo'},
      };

      final user = User.fromJson(json);

      expect(user.language, isNotNull);
      expect(user.language!.id, 'lang-001');
      expect(user.language!.code, 'om');
      expect(user.language!.name, 'Oromo');
    });

    test('fromJson parses nested Dialect correctly', () {
      final json = {
        'id': 'user-123',
        'dialect': {'id': 'dialect-001', 'name': 'Wellega'},
      };

      final user = User.fromJson(json);

      expect(user.dialect, isNotNull);
      expect(user.dialect!.id, 'dialect-001');
      expect(user.dialect!.name, 'Wellega');
    });
  });

  group('Role', () {
    test('fromJson creates Role correctly', () {
      final json = {'id': 'role-001', 'name': 'contributor'};
      final role = Role.fromJson(json);

      expect(role.id, 'role-001');
      expect(role.name, 'contributor');
    });
  });

  group('Dialect', () {
    test('fromJson creates Dialect correctly', () {
      final json = {'id': 'dialect-001', 'name': 'Shewa'};
      final dialect = Dialect.fromJson(json);

      expect(dialect.id, 'dialect-001');
      expect(dialect.name, 'Shewa');
    });

    test('toString returns readable format', () {
      final dialect = Dialect(id: '1', name: 'Shewa');
      expect(dialect.toString(), 'Dialect(name: Shewa)');
    });
  });

  group('Language', () {
    test('fromJson creates Language correctly', () {
      final json = {'id': 'lang-001', 'code': 'am', 'name': 'Amharic'};
      final language = Language.fromJson(json);

      expect(language.id, 'lang-001');
      expect(language.code, 'am');
      expect(language.name, 'Amharic');
    });

    test('toString returns readable format', () {
      final language = Language(id: '1', code: 'am', name: 'Amharic');
      expect(language.toString(), 'Language(code: am, name: Amharic)');
    });
  });
}
