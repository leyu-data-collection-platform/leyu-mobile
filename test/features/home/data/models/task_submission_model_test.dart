import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/task_submission_model.dart';

void main() {
  group('TaskSubmissionModel', () {
    final now = DateTime(2025, 11, 18, 10, 30, 0);

    test('toMap serializes all fields correctly', () {
      final model = TaskSubmissionModel(
        taskId: 'task-001',
        batch: 3,
        isTest: false,
        audioFilePaths: {'mt-001': '/path/to/audio1.m4a', 'mt-002': '/path/to/audio2.m4a'},
        textOutputs: {'mt-003': 'ሰላም', 'mt-004': 'ደህና'},
        createdAt: now,
        updatedAt: now,
      );

      final map = model.toMap();

      expect(map['taskId'], 'task-001');
      expect(map['batch'], 3);
      expect(map['isTest'], false);
      expect(map['audioFilePaths'], {'mt-001': '/path/to/audio1.m4a', 'mt-002': '/path/to/audio2.m4a'});
      expect(map['textOutputs'], {'mt-003': 'ሰላም', 'mt-004': 'ደህና'});
      expect(map['createdAt'], now.toIso8601String());
      expect(map['updatedAt'], now.toIso8601String());
    });

    test('fromMap deserializes correctly', () {
      final map = {
        'taskId': 'task-002',
        'batch': 1,
        'isTest': true,
        'audioFilePaths': {'mt-001': '/path/audio.m4a'},
        'textOutputs': {'mt-002': 'annotation text'},
        'createdAt': '2025-11-18T10:30:00.000',
        'updatedAt': '2025-11-18T11:00:00.000',
      };

      final model = TaskSubmissionModel.fromMap(map);

      expect(model.taskId, 'task-002');
      expect(model.batch, 1);
      expect(model.isTest, true);
      expect(model.audioFilePaths['mt-001'], '/path/audio.m4a');
      expect(model.textOutputs['mt-002'], 'annotation text');
      expect(model.createdAt.year, 2025);
      expect(model.createdAt.month, 11);
      expect(model.updatedAt.hour, 11);
    });

    test('toMap and fromMap round-trip preserves data', () {
      final original = TaskSubmissionModel(
        taskId: 'task-round-trip',
        batch: 5,
        isTest: false,
        audioFilePaths: {'mt-a': '/audio/a.m4a'},
        textOutputs: {'mt-b': 'ጽሑፍ'},
        createdAt: DateTime(2025, 6, 15, 8, 0, 0),
        updatedAt: DateTime(2025, 6, 15, 9, 30, 0),
      );

      final map = original.toMap();
      final restored = TaskSubmissionModel.fromMap(map);

      expect(restored.taskId, original.taskId);
      expect(restored.batch, original.batch);
      expect(restored.isTest, original.isTest);
      expect(restored.audioFilePaths, original.audioFilePaths);
      expect(restored.textOutputs, original.textOutputs);
      expect(restored.createdAt, original.createdAt);
      expect(restored.updatedAt, original.updatedAt);
    });

    test('copyWith creates new instance with updated fields', () {
      final original = TaskSubmissionModel(
        taskId: 'task-001',
        batch: 1,
        isTest: false,
        audioFilePaths: {},
        textOutputs: {},
        createdAt: now,
        updatedAt: now,
      );

      final newAudioPaths = {'mt-001': '/new/audio.m4a'};
      final newUpdatedAt = DateTime(2025, 12, 1);

      final updated = original.copyWith(
        audioFilePaths: newAudioPaths,
        updatedAt: newUpdatedAt,
      );

      // Changed fields
      expect(updated.audioFilePaths, newAudioPaths);
      expect(updated.updatedAt, newUpdatedAt);

      // Unchanged fields
      expect(updated.taskId, 'task-001');
      expect(updated.batch, 1);
      expect(updated.isTest, false);
      expect(updated.textOutputs, isEmpty);
      expect(updated.createdAt, now);
    });

    test('copyWith with no arguments returns equivalent copy', () {
      final original = TaskSubmissionModel(
        taskId: 'task-001',
        batch: 2,
        isTest: true,
        audioFilePaths: {'mt': '/path.m4a'},
        textOutputs: {'mt': 'text'},
        createdAt: now,
        updatedAt: now,
      );

      final copy = original.copyWith();

      expect(copy.taskId, original.taskId);
      expect(copy.batch, original.batch);
      expect(copy.isTest, original.isTest);
      expect(copy.audioFilePaths, original.audioFilePaths);
      expect(copy.textOutputs, original.textOutputs);
      expect(copy.createdAt, original.createdAt);
      expect(copy.updatedAt, original.updatedAt);
    });

    test('handles empty audio and text maps', () {
      final model = TaskSubmissionModel(
        taskId: 'task-empty',
        batch: 0,
        isTest: false,
        audioFilePaths: {},
        textOutputs: {},
        createdAt: now,
        updatedAt: now,
      );

      final map = model.toMap();
      expect(map['audioFilePaths'], isEmpty);
      expect(map['textOutputs'], isEmpty);

      final restored = TaskSubmissionModel.fromMap(map);
      expect(restored.audioFilePaths, isEmpty);
      expect(restored.textOutputs, isEmpty);
    });
  });
}
