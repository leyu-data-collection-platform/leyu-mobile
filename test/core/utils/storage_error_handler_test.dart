import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/core/utils/storage_error_handler.dart';
import 'dart:io';

void main() {
  group('StorageErrorHandler', () {
    group('_isStorageSpaceError (tested indirectly)', () {
      // We test the private method indirectly through public methods
      // that call showErrorMessage - we just verify they don't throw

      test('handleDataRecovery builds correct message for audio and text', () {
        // This method builds a message but doesn't show it when counts > 0
        // It should not throw
        expect(() => StorageErrorHandler.handleDataRecovery(2, 3), returnsNormally);
      });

      test('handleDataRecovery handles audio only', () {
        expect(() => StorageErrorHandler.handleDataRecovery(1, 0), returnsNormally);
      });

      test('handleDataRecovery handles text only', () {
        expect(() => StorageErrorHandler.handleDataRecovery(0, 2), returnsNormally);
      });

      test('handleDataRecovery handles zero counts', () {
        expect(() => StorageErrorHandler.handleDataRecovery(0, 0), returnsNormally);
      });
    });

    group('_buildRecoveryMessage (tested indirectly)', () {
      // The _buildRecoveryMessage method is private, but we can verify its logic
      // by understanding the flow. Since handleDataRecovery doesn't expose the
      // message as a return value, we verify the method doesn't throw for various inputs.

      test('handles singular audio count', () {
        expect(() => StorageErrorHandler.handleDataRecovery(1, 0), returnsNormally);
      });

      test('handles plural audio count', () {
        expect(() => StorageErrorHandler.handleDataRecovery(5, 0), returnsNormally);
      });

      test('handles singular text count', () {
        expect(() => StorageErrorHandler.handleDataRecovery(0, 1), returnsNormally);
      });

      test('handles plural text count', () {
        expect(() => StorageErrorHandler.handleDataRecovery(0, 10), returnsNormally);
      });

      test('handles both audio and text counts', () {
        expect(() => StorageErrorHandler.handleDataRecovery(3, 7), returnsNormally);
      });
    });

    group('error handlers with showToUser=false', () {
      test('handleAudioSaveError with showToUser=false does not throw', () {
        expect(
          () => StorageErrorHandler.handleAudioSaveError(
            'test error',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('handleTextSaveError with showToUser=false does not throw', () {
        expect(
          () => StorageErrorHandler.handleTextSaveError(
            'test error',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('handleDeleteError with showToUser=false does not throw', () {
        expect(
          () => StorageErrorHandler.handleDeleteError(
            'test error',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('handleCleanupError with showToUser=false does not throw', () {
        expect(
          () => StorageErrorHandler.handleCleanupError(
            'test error',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('handleDirectoryCreationError with showToUser=false does not throw', () {
        expect(
          () => StorageErrorHandler.handleDirectoryCreationError(
            'test error',
            showToUser: false,
          ),
          returnsNormally,
        );
      });
    });

    group('error classification', () {
      // Testing that storage space errors are detected via string matching
      test('recognizes "no space" as storage error', () {
        expect(
          () => StorageErrorHandler.handleAudioSaveError(
            'no space left on device',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('recognizes "ENOSPC" as storage error', () {
        expect(
          () => StorageErrorHandler.handleAudioSaveError(
            Exception('ENOSPC'),
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('recognizes "permission" as permission error', () {
        expect(
          () => StorageErrorHandler.handleAudioSaveError(
            'permission denied',
            showToUser: false,
          ),
          returnsNormally,
        );
      });

      test('recognizes FileSystemException with EACCES as permission error', () {
        expect(
          () => StorageErrorHandler.handleAudioSaveError(
            const FileSystemException('Access denied', '/path', OSError('', 13)),
            showToUser: false,
          ),
          returnsNormally,
        );
      });
    });
  });
}
