import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/task_detail.dart';

void main() {
  group('TaskDetail', () {
    test('fromJson creates TaskDetail with all fields', () {
      final json = {
        'id': 'task-001',
        'name': 'Test Task',
        'description': 'A test task',
        'task_type': 'audio_recording',
        'is_test': true,
        'has_passed': 'APPROVED',
        'batch': 3,
        'contributorMicroTask': [
          {
            'id': 'mt-001',
            'instruction': 'Read this sentence',
            'type': 'audio',
          },
          {
            'id': 'mt-002',
            'instruction': 'Read another sentence',
            'type': 'audio',
          },
        ],
        'taskInstruction': {
          'title': 'How to record',
          'content': 'Speak clearly into the microphone',
          'image_instruction_url': 'https://example.com/guide.png',
        },
        'minimum_seconds': 3,
        'maximum_seconds': 15,
        'minimum_characters_length': 10,
        'maximum_characters_length': 500,
      };

      final detail = TaskDetail.fromJson(json);

      expect(detail.isTest, true);
      expect(detail.testStatus, TestStatus.Passed);
      expect(detail.batch, 3);
      expect(detail.task.id, 'task-001');
      expect(detail.task.name, 'Test Task');
      expect(detail.microTasks.length, 2);
      expect(detail.microTasks[0].id, 'mt-001');
      expect(detail.taskInstruction, isNotNull);
      expect(detail.taskInstruction!.title, 'How to record');
      expect(detail.minSeconds, 3);
      expect(detail.maxSeconds, 15);
      expect(detail.minCharacters, 10);
      expect(detail.maxCharacters, 500);
    });

    test('fromJson handles defaults for missing fields', () {
      final json = <String, dynamic>{
        'id': 'task-002',
        'name': 'Minimal Task',
      };

      final detail = TaskDetail.fromJson(json);

      expect(detail.isTest, false);
      expect(detail.testStatus, TestStatus.Passed);
      expect(detail.batch, 0);
      expect(detail.microTasks, isEmpty);
      expect(detail.taskInstruction, isNull);
      expect(detail.minSeconds, isNull);
      expect(detail.maxSeconds, isNull);
      expect(detail.minCharacters, isNull);
      expect(detail.maxCharacters, isNull);
    });

    test('fromJson with null contributorMicroTask returns empty list', () {
      final json = {
        'id': 'task-003',
        'contributorMicroTask': null,
      };

      final detail = TaskDetail.fromJson(json);
      expect(detail.microTasks, isEmpty);
    });
  });

  group('getTestStatus', () {
    test('returns Not_Taken for PENDING', () {
      expect(getTestStatus('PENDING'), TestStatus.Not_Taken);
    });

    test('returns Under_Review for UNDER_REVIEW', () {
      expect(getTestStatus('UNDER_REVIEW'), TestStatus.Under_Review);
    });

    test('returns Passed for APPROVED', () {
      expect(getTestStatus('APPROVED'), TestStatus.Passed);
    });

    test('returns Failed for REJECTED', () {
      expect(getTestStatus('REJECTED'), TestStatus.Failed);
    });

    test('returns Passed for unknown status (default)', () {
      expect(getTestStatus('UNKNOWN'), TestStatus.Passed);
      expect(getTestStatus(''), TestStatus.Passed);
      expect(getTestStatus('random'), TestStatus.Passed);
    });
  });

  group('TestStatus enum', () {
    test('has all expected values', () {
      expect(TestStatus.values.length, 4);
      expect(TestStatus.values, contains(TestStatus.Not_Taken));
      expect(TestStatus.values, contains(TestStatus.Under_Review));
      expect(TestStatus.values, contains(TestStatus.Passed));
      expect(TestStatus.values, contains(TestStatus.Failed));
    });
  });

  group('TaskInstruction', () {
    test('fromJson creates TaskInstruction with all fields', () {
      final json = {
        'title': 'Recording Guide',
        'content': 'Step 1: Open the app. Step 2: Record.',
        'image_instruction_url': 'https://example.com/guide.png',
        'video_instruction_url': 'https://example.com/guide.mp4',
        'audio_instruction_url': 'https://example.com/guide.mp3',
      };

      final instruction = TaskInstruction.fromJson(json);

      expect(instruction.title, 'Recording Guide');
      expect(instruction.content, 'Step 1: Open the app. Step 2: Record.');
      expect(instruction.imageInstructionUrl, 'https://example.com/guide.png');
      expect(instruction.videoInstructionUrl, 'https://example.com/guide.mp4');
      expect(instruction.audioInstructionUrl, 'https://example.com/guide.mp3');
    });

    test('fromJson uses empty string defaults for title and content', () {
      final json = <String, dynamic>{};

      final instruction = TaskInstruction.fromJson(json);

      expect(instruction.title, '');
      expect(instruction.content, '');
      expect(instruction.imageInstructionUrl, isNull);
      expect(instruction.videoInstructionUrl, isNull);
      expect(instruction.audioInstructionUrl, isNull);
    });

    test('fromJson handles null title and content gracefully', () {
      final json = {
        'title': null,
        'content': null,
      };

      final instruction = TaskInstruction.fromJson(json);

      expect(instruction.title, '');
      expect(instruction.content, '');
    });
  });
}
