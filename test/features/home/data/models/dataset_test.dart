import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/dataset.dart';

void main() {
  group('Dataset', () {
    test('fromJson creates Dataset with all fields', () {
      final json = {
        'id': 'ds-001',
        'text_data_set': 'ሰላም ለሁላችሁም',
        'file_path': '/datasets/audio_001.mp3',
        'rejectionReasons': ['Audio too quiet', 'Background noise'],
        'comment': 'Please re-record in a quieter environment',
      };

      final dataset = Dataset.fromJson(json);

      expect(dataset.id, 'ds-001');
      expect(dataset.textDataset, 'ሰላም ለሁላችሁም');
      expect(dataset.filePath, '/datasets/audio_001.mp3');
      expect(dataset.rejectionReasons, isNotNull);
      expect(dataset.rejectionReasons!.length, 2);
      expect(dataset.rejectionReasons![0], 'Audio too quiet');
      expect(dataset.rejectionReasons![1], 'Background noise');
      expect(dataset.comment, 'Please re-record in a quieter environment');
    });

    test('fromJson handles null optional fields', () {
      final json = {
        'id': 'ds-002',
        'text_data_set': null,
        'file_path': null,
        'rejectionReasons': null,
        'comment': null,
      };

      final dataset = Dataset.fromJson(json);

      expect(dataset.id, 'ds-002');
      expect(dataset.textDataset, isNull);
      expect(dataset.filePath, isNull);
      expect(dataset.rejectionReasons, isNull);
      expect(dataset.comment, isNull);
    });

    test('fromJson with minimal fields', () {
      final json = <String, dynamic>{'id': 'ds-minimal'};

      final dataset = Dataset.fromJson(json);

      expect(dataset.id, 'ds-minimal');
      expect(dataset.textDataset, isNull);
      expect(dataset.filePath, isNull);
      expect(dataset.rejectionReasons, isNull);
      expect(dataset.comment, isNull);
    });

    test('fromJson handles empty rejection reasons list', () {
      final json = {
        'id': 'ds-003',
        'rejectionReasons': <dynamic>[],
      };

      final dataset = Dataset.fromJson(json);

      expect(dataset.rejectionReasons, isNotNull);
      expect(dataset.rejectionReasons, isEmpty);
    });

    test('fromJson handles text-only dataset', () {
      final json = {
        'id': 'ds-text-001',
        'text_data_set': 'ይህ የጽሑፍ ዳታ ነው',
      };

      final dataset = Dataset.fromJson(json);

      expect(dataset.id, 'ds-text-001');
      expect(dataset.textDataset, 'ይህ የጽሑፍ ዳታ ነው');
      expect(dataset.filePath, isNull);
    });

    test('fromJson handles file-only dataset', () {
      final json = {
        'id': 'ds-file-001',
        'file_path': '/datasets/recording.wav',
      };

      final dataset = Dataset.fromJson(json);

      expect(dataset.id, 'ds-file-001');
      expect(dataset.textDataset, isNull);
      expect(dataset.filePath, '/datasets/recording.wav');
    });
  });
}
