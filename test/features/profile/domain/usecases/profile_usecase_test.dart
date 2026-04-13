import 'package:flutter_test/flutter_test.dart';
import 'package:leyu_mobile/features/profile/domain/usecases/profile_usecase.dart';

import '../../../../support/test_fakes.dart';

void main() {
  group('ProfileUseCase', () {
    test('getUserProfile returns the profile on success', () async {
      final repository = FakeProfileRepository();
      final useCase = ProfileUseCase(repository);

      final profile = await useCase.getUserProfile();

      expect(profile, isNotNull);
      expect(profile!.id, 'user-1');
      expect(profile.phoneNumber, '+251900000000');
    });

    test('updateUserProfile forwards the payload and returns the repository result', () async {
      final repository = FakeProfileRepository();
      final useCase = ProfileUseCase(repository);
      final payload = {'first_name': 'Abel', 'city': 'Addis Ababa'};

      final result = await useCase.updateUserProfile(payload);

      expect(result, isTrue);
      expect(repository.lastProfileData, payload);
    });

    test('uploadProfilePicture forwards the image path and returns the url', () async {
      final repository = FakeProfileRepository();
      final useCase = ProfileUseCase(repository);

      final result = await useCase.uploadProfilePicture('/tmp/avatar.png');

      expect(result, 'https://example.com/profile.jpg');
      expect(repository.lastImagePath, '/tmp/avatar.png');
    });

    test('changePassword forwards the passwords and returns the repository result', () async {
      final repository = FakeProfileRepository();
      final useCase = ProfileUseCase(repository);

      final result = await useCase.changePassword('old-pass', 'new-pass');

      expect(result, isTrue);
      expect(repository.lastCurrentPassword, 'old-pass');
      expect(repository.lastNewPassword, 'new-pass');
    });
  });
}