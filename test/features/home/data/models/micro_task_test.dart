import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/micro_task.dart';

void main() {
  group('MicroTask', () {
    test('fromJson creates MicroTask with all fields', () {
      final json = {
        'id': 'mt-001',
        'instruction': 'Read the following sentence clearly',
        'file_path': '/audio/sentence_001.mp3',
        'text': 'ሰላም ለሁላችሁም',
        'type': 'audio_recording',
        'current_retry': 1,
        'allowed_retry': 3,
        'acceptance_status': 'PENDING',
        'can_retry': true,
        'dataSet': {
          'id': 'ds-001',
          'text_data_set': 'Sample text dataset',
          'file_path': '/datasets/ds-001.json',
        },
      };

      final microTask = MicroTask.fromJson(json);

      expect(microTask.id, 'mt-001');
      expect(microTask.instruction, 'Read the following sentence clearly');
      expect(microTask.filePath, '/audio/sentence_001.mp3');
      expect(microTask.text, 'ሰላም ለሁላችሁም');
      expect(microTask.type, 'audio_recording');
      expect(microTask.currentRetry, 1);
      expect(microTask.allowedRetry, 3);
      expect(microTask.acceptanceStatus, 'PENDING');
      expect(microTask.canRetry, true);
      expect(microTask.dataset, isNotNull);
      expect(microTask.dataset!.id, 'ds-001');
    });

    test('fromJson handles null optional fields', () {
      final json = {
        'id': 'mt-002',
        'instruction': null,
        'file_path': null,
        'text': null,
        'type': null,
        'current_retry': null,
        'allowed_retry': null,
        'acceptance_status': null,
        'can_retry': null,
        'dataSet': null,
      };

      final microTask = MicroTask.fromJson(json);

      expect(microTask.id, 'mt-002');
      expect(microTask.instruction, isNull);
      expect(microTask.filePath, isNull);
      expect(microTask.text, isNull);
      expect(microTask.type, isNull);
      expect(microTask.currentRetry, isNull);
      expect(microTask.allowedRetry, isNull);
      expect(microTask.acceptanceStatus, isNull);
      expect(microTask.canRetry, isNull);
      expect(microTask.dataset, isNull);
    });

    test('fromJson with only required id field', () {
      final json = <String, dynamic>{'id': 'mt-minimal'};

      final microTask = MicroTask.fromJson(json);

      expect(microTask.id, 'mt-minimal');
      expect(microTask.dataset, isNull);
    });

    test('fromJson parses dataSet with text content', () {
      final json = {
        'id': 'mt-text',
        'type': 'text_annotation',
        'dataSet': {
          'id': 'ds-text-001',
          'text_data_set': 'ይህ አንድ ዓረፍተ ነገር ነው',
        },
      };

      final microTask = MicroTask.fromJson(json);

      expect(microTask.dataset, isNotNull);
      expect(microTask.dataset!.textDataset, 'ይህ አንድ ዓረፍተ ነገር ነው');
    });
  });
}
