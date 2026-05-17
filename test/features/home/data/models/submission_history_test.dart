import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/data/models/submission_history.dart';

void main() {
  group('SubmissionHistory', () {
    test('fromJson creates SubmissionHistory with all fields', () {
      final json = {
        'id': 'sub-001',
        'code': 'SUB-2025-001',
        'text_data_set': 'ሰላም',
        'status': 'APPROVED',
        'is_test': false,
        'is_flagged': false,
        'audio_duration': 5.5,
        'file_path': '/recordings/audio_001.mp3',
        'type': 'audio_recording',
        'created_date': '2025-11-18T10:30:00.000Z',
        'annotation': 'Good quality recording',
        'micro_task_id': 'mt-001',
        'rejectionReasons': [
          {
            'id': 'rr-001',
            'reason': 'Background noise',
            'comment': 'Too much ambient noise',
            'created_date': '2025-11-19T08:00:00.000Z',
          }
        ],
      };

      final submission = SubmissionHistory.fromJson(json);

      expect(submission.id, 'sub-001');
      expect(submission.code, 'SUB-2025-001');
      expect(submission.textDataSet, 'ሰላም');
      expect(submission.status, 'APPROVED');
      expect(submission.isTest, false);
      expect(submission.isFlagged, false);
      expect(submission.audioDuration, 5.5);
      expect(submission.filePath, '/recordings/audio_001.mp3');
      expect(submission.type, 'audio_recording');
      expect(submission.createdDate, '2025-11-18T10:30:00.000Z');
      expect(submission.annotation, 'Good quality recording');
      expect(submission.microTaskId, 'mt-001');
      expect(submission.rejectionReasons.length, 1);
    });

    test('fromJson handles null optional fields', () {
      final json = {
        'id': 'sub-002',
        'code': 'SUB-2025-002',
        'text_data_set': null,
        'status': 'PENDING',
        'is_test': true,
        'is_flagged': false,
        'audio_duration': null,
        'file_path': null,
        'type': 'text_annotation',
        'created_date': '2025-11-18T10:30:00.000Z',
        'annotation': null,
        'micro_task_id': 'mt-002',
        'rejectionReasons': null,
      };

      final submission = SubmissionHistory.fromJson(json);

      expect(submission.textDataSet, isNull);
      expect(submission.audioDuration, isNull);
      expect(submission.filePath, isNull);
      expect(submission.annotation, isNull);
      expect(submission.rejectionReasons, isEmpty);
    });

    test('fromJson converts integer audio_duration to double', () {
      final json = {
        'id': 'sub-003',
        'code': 'SUB-003',
        'status': 'APPROVED',
        'is_test': false,
        'is_flagged': false,
        'audio_duration': 10,
        'type': 'audio',
        'created_date': '2025-01-01T00:00:00.000Z',
        'micro_task_id': 'mt-003',
      };

      final submission = SubmissionHistory.fromJson(json);

      expect(submission.audioDuration, 10.0);
      expect(submission.audioDuration, isA<double>());
    });

    test('fromJson handles empty rejection reasons list', () {
      final json = {
        'id': 'sub-004',
        'code': 'SUB-004',
        'status': 'APPROVED',
        'is_test': false,
        'is_flagged': false,
        'type': 'audio',
        'created_date': '2025-01-01T00:00:00.000Z',
        'micro_task_id': 'mt-004',
        'rejectionReasons': <dynamic>[],
      };

      final submission = SubmissionHistory.fromJson(json);
      expect(submission.rejectionReasons, isEmpty);
    });

    test('fromJson parses multiple rejection reasons', () {
      final json = {
        'id': 'sub-005',
        'code': 'SUB-005',
        'status': 'REJECTED',
        'is_test': false,
        'is_flagged': true,
        'type': 'audio',
        'created_date': '2025-01-01T00:00:00.000Z',
        'micro_task_id': 'mt-005',
        'rejectionReasons': [
          {
            'id': 'rr-001',
            'reason': 'Background noise',
            'comment': 'Too noisy',
            'created_date': '2025-01-02T00:00:00.000Z',
          },
          {
            'id': 'rr-002',
            'reason': 'Incorrect pronunciation',
            'comment': 'Word mispronounced',
            'created_date': '2025-01-02T01:00:00.000Z',
          },
        ],
      };

      final submission = SubmissionHistory.fromJson(json);

      expect(submission.rejectionReasons.length, 2);
      expect(submission.rejectionReasons[0].reason, 'Background noise');
      expect(submission.rejectionReasons[1].reason, 'Incorrect pronunciation');
    });
  });

  group('RejectionReason', () {
    test('fromJson creates RejectionReason correctly', () {
      final json = {
        'id': 'rr-001',
        'reason': 'Audio quality issue',
        'comment': 'Recording has too much distortion',
        'created_date': '2025-11-19T08:00:00.000Z',
      };

      final reason = RejectionReason.fromJson(json);

      expect(reason.id, 'rr-001');
      expect(reason.reason, 'Audio quality issue');
      expect(reason.comment, 'Recording has too much distortion');
      expect(reason.createdDate, '2025-11-19T08:00:00.000Z');
    });
  });
}
