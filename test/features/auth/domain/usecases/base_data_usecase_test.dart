import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/domain/usecases/base_data_usecase.dart';

import '../../../../support/test_fakes.dart';

void main() {
  group('BaseDataUsecase', () {
    test('getLanguages maps language models to entities', () async {
      final repository = FakeBaseDataRepository();
      final useCase = BaseDataUsecase(repository);

      final languages = await useCase.getLanguages();

      expect(languages, hasLength(1));
      expect(languages.first.id, 'lang-1');
      expect(languages.first.code, 'am');
      expect(languages.first.name, 'Amharic');
    });

    test('getDialects maps dialect models to entities and forwards the language id', () async {
      final repository = FakeBaseDataRepository();
      final useCase = BaseDataUsecase(repository);

      final dialects = await useCase.getDialects('lang-2');

      expect(dialects, hasLength(1));
      expect(dialects.first.id, 'dialect-1');
      expect(dialects.first.name, 'Addis Ababa');
      expect(dialects.first.description, 'No description available');
      expect(repository.lastLanguageId, 'lang-2');
    });
  });
}