import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/home/domain/entities/task_status_enum.dart';
import 'package:leyu_mobile/features/home/domain/entities/task_type_enum.dart';
import 'package:leyu_mobile/features/home/domain/usecases/task_usecase.dart';

import '../../../../support/test_fakes.dart';

void main() {
  group('TaskUsecase', () {
    test('getMyTasks maps task models to entities', () async {
      final repository = FakeTaskRepository();
      final useCase = TaskUsecase(repository);

      final tasks = await useCase.getMyTasks(page: 2, pageSize: 5, filter: 'active');

      expect(tasks, hasLength(1));
      expect(repository.lastPage, 2);
      expect(repository.lastPageSize, 5);
      expect(repository.lastFilter, 'active');

      final task = tasks.first;
      expect(task.id, 'task-1');
      expect(task.name, 'Record sentences');
      expect(task.description, 'Record audio data');
      expect(task.type, TaskType.Text_to_Speech);
      expect(task.requireContributorTest, isTrue);
      expect(task.status, TaskStatus.UNDER_REVIEW);
      expect(task.doneCount, 4);
      expect(task.totalCount, 12);
      expect(task.estimatedEarning, 42.5);
      expect(task.earningPerTask, 1.5);
    });

    test('getTaskDetail maps a task detail model to an entity', () async {
      final repository = FakeTaskRepository();
      final useCase = TaskUsecase(repository);

      final detail = await useCase.getTaskDetail('task-123');

      expect(detail, isNotNull);
      expect(repository.lastDetailTaskId, 'task-123');
      expect(detail!.batch, 2);
      expect(detail.isTest, isTrue);
      expect(detail.task.id, 'task-1');
      expect(detail.microTasks, hasLength(1));
      expect(detail.microTasks.first.id, 'micro-1');
      expect(detail.taskInstruction?.title, 'Instruction');
    });

    test('submitTextTask forwards payload and returns true', () async {
      final repository = FakeTaskRepository();
      final useCase = TaskUsecase(repository);
      final payload = {'micro-1': 'submitted text'};

      final result = await useCase.submitTextTask('task-123', 3, true, payload);

      expect(result, isTrue);
      expect(repository.lastTextTaskId, 'task-123');
      expect(repository.lastTextBatch, 3);
      expect(repository.lastTextIsTest, isTrue);
      expect(repository.lastTextOutput, payload);
    });

    test('submitAudioTask forwards recordings and returns true', () async {
      final repository = FakeTaskRepository();
      final useCase = TaskUsecase(repository);
      final tempFile = File('${Directory.systemTemp.path}/leyu-test-audio.wav');
      await tempFile.writeAsString('audio');
      final recordings = {'micro-1': tempFile};

      final result = await useCase.submitAudioTask('task-123', 4, false, recordings);

      expect(result, isTrue);
      expect(repository.lastAudioTaskId, 'task-123');
      expect(repository.lastAudioBatch, 4);
      expect(repository.lastAudioIsTest, isFalse);
      expect(repository.lastAudioRecordings, recordings);
    });

    test('getBalance returns zero when repository throws', () async {
      final repository = FakeTaskRepository()..throwOnBalance = true;
      final useCase = TaskUsecase(repository);

      final balance = await useCase.getBalance();

      expect(balance, 0.0);
    });

    test('getSubmissionHistory returns a list and forwards the micro task id', () async {
      final repository = FakeTaskRepository();
      final useCase = TaskUsecase(repository);

      final history = await useCase.getSubmissionHistory('micro-77');

      expect(history, ['submission-1']);
      expect(repository.lastSubmissionHistoryMicroTaskId, 'micro-77');
    });
  });
}