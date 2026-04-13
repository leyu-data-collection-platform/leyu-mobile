import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/notification/data/models/notification_model.dart';
import 'package:leyu_mobile/features/notification/data/models/notification_response_model.dart';

void main() {
  group('NotificationResponseModel', () {
    test('fromJson creates model with notifications list', () {
      final json = {
        'data': {
          'result': [
            {
              'id': 'notif-001',
              'user_id': 'user-123',
              'title': 'Task Available',
              'message': 'New task for you',
              'type': 'task',
              'is_read': false,
              'created_date': '2025-11-18T10:30:00.000Z',
              'updated_date': '2025-11-18T10:30:00.000Z',
            },
            {
              'id': 'notif-002',
              'user_id': 'user-123',
              'title': 'Submission Approved',
              'message': 'Your work was approved',
              'type': 'approval',
              'is_read': true,
              'created_date': '2025-11-17T09:00:00.000Z',
              'updated_date': '2025-11-17T09:00:00.000Z',
            },
          ],
          'total': 25,
          'page': 1,
          'limit': 10,
          'totalPages': 3,
        },
      };

      final response = NotificationResponseModel.fromJson(json);

      expect(response.notifications.length, 2);
      expect(response.notifications[0].id, 'notif-001');
      expect(response.notifications[0].title, 'Task Available');
      expect(response.notifications[1].id, 'notif-002');
      expect(response.notifications[1].isRead, true);
      expect(response.total, 25);
      expect(response.page, 1);
      expect(response.limit, 10);
      expect(response.totalPages, 3);
    });

    test('fromJson handles empty result list', () {
      final json = {
        'data': {
          'result': <dynamic>[],
          'total': 0,
          'page': 1,
          'limit': 10,
          'totalPages': 0,
        },
      };

      final response = NotificationResponseModel.fromJson(json);

      expect(response.notifications, isEmpty);
      expect(response.total, 0);
      expect(response.page, 1);
      expect(response.totalPages, 0);
    });

    test('fromJson handles null result as empty list', () {
      final json = {
        'data': {
          'result': null,
          'total': 0,
          'page': 1,
          'limit': 10,
          'totalPages': 0,
        },
      };

      final response = NotificationResponseModel.fromJson(json);
      expect(response.notifications, isEmpty);
    });

    test('fromJson uses defaults for missing pagination values', () {
      final json = {
        'data': {
          'result': <dynamic>[],
        },
      };

      final response = NotificationResponseModel.fromJson(json);

      expect(response.total, 0);
      expect(response.page, 1);
      expect(response.limit, 10);
      expect(response.totalPages, 0);
    });

    test('fromJson parses notification items correctly', () {
      final json = {
        'data': {
          'result': [
            {
              'id': 'notif-special',
              'user_id': 'user-456',
              'title': 'Task Rejected',
              'message': 'Your recording was rejected due to background noise',
              'type': 'rejection',
              'is_read': false,
              'created_date': '2025-12-25T12:00:00.000Z',
              'updated_date': '2025-12-25T12:00:00.000Z',
            },
          ],
          'total': 1,
          'page': 1,
          'limit': 10,
          'totalPages': 1,
        },
      };

      final response = NotificationResponseModel.fromJson(json);

      expect(response.notifications.first, isA<NotificationModel>());
      expect(response.notifications.first.type, 'rejection');
      expect(response.notifications.first.message, contains('background noise'));
    });
  });
}
