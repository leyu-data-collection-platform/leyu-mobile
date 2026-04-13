import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/task.dart';

void main() {
  group('Task', () {
    test('fromJson creates Task with all fields', () {
      final json = {
        'id': 'task-001',
        'name': 'Record Amharic Sentences',
        'description': 'Record audio for Amharic dataset',
        'task_type': 'audio_recording',
        'require_contributor_test': true,
        'dead_line': '2025-12-31T23:59:59.000Z',
        'average_time': 120,
        'done_count': 50,
        'total_count': 200,
        'rejected_count': 5,
        'approved_count': 40,
        'pending_count': 5,
        'status': 'active',
        'taskRequirement': {
          'min_seconds': 3,
          'max_seconds': 10,
        },
        'estimated_earning': 500.50,
        'earning_per_task': 2.5,
      };

      final task = Task.fromJson(json);

      expect(task.id, 'task-001');
      expect(task.name, 'Record Amharic Sentences');
      expect(task.description, 'Record audio for Amharic dataset');
      expect(task.type, 'audio_recording');
      expect(task.requireContributorTest, true);
      expect(task.dueDate, isNotNull);
      expect(task.dueDate!.year, 2025);
      expect(task.dueDate!.month, 12);
      expect(task.averageTime, 120);
      expect(task.doneCount, 50);
      expect(task.totalCount, 200);
      expect(task.rejectedCount, 5);
      expect(task.approvedCount, 40);
      expect(task.pendingCount, 5);
      expect(task.status, 'active');
      expect(task.minSeconds, 3);
      expect(task.maxSeconds, 10);
      expect(task.estimatedEarning, 500.50);
      expect(task.earningPerTask, 2.5);
    });

    test('fromJson handles null optional fields', () {
      final json = <String, dynamic>{
        'id': 'task-002',
        'name': 'Basic Task',
      };

      final task = Task.fromJson(json);

      expect(task.id, 'task-002');
      expect(task.name, 'Basic Task');
      expect(task.description, isNull);
      expect(task.type, isNull);
      expect(task.requireContributorTest, isNull);
      expect(task.dueDate, isNull);
      expect(task.averageTime, isNull);
      expect(task.doneCount, isNull);
      expect(task.totalCount, isNull);
      expect(task.rejectedCount, isNull);
      expect(task.approvedCount, isNull);
      expect(task.pendingCount, isNull);
      expect(task.status, isNull);
      expect(task.minSeconds, isNull);
      expect(task.maxSeconds, isNull);
      expect(task.estimatedEarning, isNull);
      expect(task.earningPerTask, isNull);
    });

    test('fromJson handles taskRequirement being null', () {
      final json = {
        'id': 'task-003',
        'name': 'No Requirements',
        'taskRequirement': null,
      };

      final task = Task.fromJson(json);

      expect(task.minSeconds, isNull);
      expect(task.maxSeconds, isNull);
    });

    test('fromJson handles missing taskRequirement key', () {
      final json = {
        'id': 'task-004',
        'name': 'Missing Requirements',
      };

      final task = Task.fromJson(json);

      expect(task.minSeconds, isNull);
      expect(task.maxSeconds, isNull);
    });

    test('fromJson parses dead_line date correctly', () {
      final json = {
        'id': 'task-005',
        'dead_line': '2026-06-15T10:30:00.000Z',
      };

      final task = Task.fromJson(json);

      expect(task.dueDate, isNotNull);
      expect(task.dueDate!.year, 2026);
      expect(task.dueDate!.month, 6);
      expect(task.dueDate!.day, 15);
    });

    test('fromJson handles invalid date string gracefully', () {
      final json = {
        'id': 'task-006',
        'dead_line': 'not-a-date',
      };

      final task = Task.fromJson(json);
      // DateTime.tryParse returns null for invalid dates
      expect(task.dueDate, isNull);
    });

    test('fromJson converts integer earning values to double', () {
      final json = {
        'id': 'task-007',
        'estimated_earning': 100,
        'earning_per_task': 5,
      };

      final task = Task.fromJson(json);

      expect(task.estimatedEarning, 100.0);
      expect(task.estimatedEarning, isA<double>());
      expect(task.earningPerTask, 5.0);
      expect(task.earningPerTask, isA<double>());
    });
  });
}
