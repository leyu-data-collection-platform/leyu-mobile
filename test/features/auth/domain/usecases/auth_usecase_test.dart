import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/auth/domain/usecases/auth_usecase.dart';

import '../../../../support/test_fakes.dart';

void main() {
  group('AuthUseCase', () {
    test('requestOtp prefixes the phone number and returns true', () async {
      final repository = FakeAuthRepository();
      final useCase = AuthUseCase(repository, FakeLocalStorage());

      final result = await useCase.requestOtp('912345678');

      expect(result, isTrue);
      expect(repository.lastRequestOtpPhone, '+251912345678');
    });

    test('verifyOtp prefixes the phone number and returns true', () async {
      final repository = FakeAuthRepository();
      final useCase = AuthUseCase(repository, FakeLocalStorage());

      final result = await useCase.verifyOtp('912345678', '111111');

      expect(result, isTrue);
      expect(repository.lastVerifyOtpPhone, '+251912345678');
      expect(repository.lastVerifyOtpCode, '111111');
    });

    test('resetPassword prefixes the phone number and returns true', () async {
      final repository = FakeAuthRepository();
      final useCase = AuthUseCase(repository, FakeLocalStorage());

      final result = await useCase.resetPassword('912345678', '111111', 'new-pass');

      expect(result, isTrue);
      expect(repository.lastResetPasswordPhone, '+251912345678');
      expect(repository.lastResetPasswordOtp, '111111');
      expect(repository.lastResetPasswordValue, 'new-pass');
    });

    test('checkUserRoleAndRedirect only accepts Contributor', () {
      final useCase = AuthUseCase(FakeAuthRepository(), FakeLocalStorage());

      expect(useCase.checkUserRoleAndRedirect('Contributor'), isTrue);
      expect(useCase.checkUserRoleAndRedirect('Viewer'), isFalse);
      expect(useCase.checkUserRoleAndRedirect(null), isFalse);
    });
  });
}