import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/core/errors/failure.dart';
import 'package:leyu_mobile/features/notification/domain/entities/notification_entity.dart';
import 'package:leyu_mobile/features/notification/domain/usecases/notification_usecase.dart';

import '../../../../support/test_fakes.dart';

void main() {
  group('NotificationUsecase', () {
    test('getNotifications returns the response and forwards pagination values', () async {
      final repository = FakeNotificationRepository();
      final useCase = NotificationUsecase(repository);

      final response = await useCase.getNotifications(page: 2, limit: 15);

      expect(response, isNotNull);
      expect(repository.lastPage, 2);
      expect(repository.lastLimit, 15);
      expect(response!.notifications, hasLength(1));
      expect(response.notifications.first.id, 'notif-1');
    });

    test('getUnreadCount returns the unread count and falls back to zero on failure', () async {
      final successRepository = FakeNotificationRepository();
      final successUseCase = NotificationUsecase(successRepository);

      final unreadCount = await successUseCase.getUnreadCount();

      expect(unreadCount, 3);

      final failureRepository = FakeNotificationRepository()
        ..unreadCountResult = const Left<Failure, int>(ServerFailure('count failed'));
      final failureUseCase = NotificationUsecase(failureRepository);

      final fallbackCount = await failureUseCase.getUnreadCount();

      expect(fallbackCount, 0);
    });

    test('markAsRead returns true and forwards the notification id', () async {
      final repository = FakeNotificationRepository();
      final useCase = NotificationUsecase(repository);

      final result = await useCase.markAsRead('notif-9');

      expect(result, isTrue);
      expect(repository.lastNotificationId, 'notif-9');
    });

    test('convertToEntities maps notification models to entities', () {
      final repository = FakeNotificationRepository();
      final useCase = NotificationUsecase(repository);
      final response = makeNotificationResponse();

      final entities = useCase.convertToEntities(response);

      expect(entities, hasLength(1));
      expect(entities.first, isA<NotificationEntity>());
      expect(entities.first.title, 'Task update');
      expect(entities.first.message, 'Your submission was approved.');
    });
  });
}