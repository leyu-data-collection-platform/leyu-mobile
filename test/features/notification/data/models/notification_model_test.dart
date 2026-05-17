import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/notification/data/models/notification_model.dart';

void main() {
  group('NotificationModel', () {
    test('fromJson creates NotificationModel with all fields', () {
      final json = {
        'id': 'notif-001',
        'user_id': 'user-123',
        'title': 'New Task Available',
        'message': 'A new Amharic recording task is available for you.',
        'type': 'task_assignment',
        'is_read': false,
        'created_date': '2025-11-18T10:30:00.000Z',
        'updated_date': '2025-11-18T10:30:00.000Z',
      };

      final notification = NotificationModel.fromJson(json);

      expect(notification.id, 'notif-001');
      expect(notification.userId, 'user-123');
      expect(notification.title, 'New Task Available');
      expect(notification.message, 'A new Amharic recording task is available for you.');
      expect(notification.type, 'task_assignment');
      expect(notification.isRead, false);
      expect(notification.createdDate.year, 2025);
      expect(notification.createdDate.month, 11);
      expect(notification.updatedDate.day, 18);
    });

    test('fromJson uses defaults for null values', () {
      final json = <String, dynamic>{
        'id': null,
        'user_id': null,
        'title': null,
        'message': null,
        'type': null,
        'is_read': null,
        'created_date': null,
        'updated_date': null,
      };

      final notification = NotificationModel.fromJson(json);

      expect(notification.id, '');
      expect(notification.userId, '');
      expect(notification.title, '');
      expect(notification.message, '');
      expect(notification.type, '');
      expect(notification.isRead, false);
      // created_date and updated_date default to DateTime.now()
      expect(notification.createdDate, isNotNull);
      expect(notification.updatedDate, isNotNull);
    });

    test('toJson serializes correctly', () {
      final createdDate = DateTime.utc(2025, 11, 18, 10, 30);
      final updatedDate = DateTime.utc(2025, 11, 18, 11, 0);

      final notification = NotificationModel(
        id: 'notif-002',
        userId: 'user-456',
        title: 'Task Approved',
        message: 'Your submission has been approved!',
        type: 'approval',
        isRead: true,
        createdDate: createdDate,
        updatedDate: updatedDate,
      );

      final json = notification.toJson();

      expect(json['id'], 'notif-002');
      expect(json['user_id'], 'user-456');
      expect(json['title'], 'Task Approved');
      expect(json['message'], 'Your submission has been approved!');
      expect(json['type'], 'approval');
      expect(json['is_read'], true);
      expect(json['created_date'], createdDate.toIso8601String());
      expect(json['updated_date'], updatedDate.toIso8601String());
    });

    test('fromJson and toJson round-trip preserves data', () {
      final originalJson = {
        'id': 'notif-round',
        'user_id': 'user-round',
        'title': 'Round Trip Test',
        'message': 'Testing round trip serialization',
        'type': 'test',
        'is_read': true,
        'created_date': '2025-06-15T08:00:00.000Z',
        'updated_date': '2025-06-15T09:00:00.000Z',
      };

      final notification = NotificationModel.fromJson(originalJson);
      final outputJson = notification.toJson();

      expect(outputJson['id'], originalJson['id']);
      expect(outputJson['user_id'], originalJson['user_id']);
      expect(outputJson['title'], originalJson['title']);
      expect(outputJson['message'], originalJson['message']);
      expect(outputJson['type'], originalJson['type']);
      expect(outputJson['is_read'], originalJson['is_read']);
    });

    test('fromJson with empty string values', () {
      final json = {
        'id': '',
        'user_id': '',
        'title': '',
        'message': '',
        'type': '',
        'is_read': false,
        'created_date': '2025-01-01T00:00:00.000Z',
        'updated_date': '2025-01-01T00:00:00.000Z',
      };

      final notification = NotificationModel.fromJson(json);

      expect(notification.id, '');
      expect(notification.title, '');
    });
  });
}
