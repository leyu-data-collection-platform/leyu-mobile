import 'dart:io';

import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:leyu_mobile/core/cache/local_storage.dart';
import 'package:leyu_mobile/core/errors/failure.dart';
import 'package:leyu_mobile/features/auth/data/models/dialect.dart';
import 'package:leyu_mobile/features/auth/data/models/language.dart';
import 'package:leyu_mobile/features/auth/data/models/login_response.dart';
import 'package:leyu_mobile/features/auth/data/models/new_user.dart';
import 'package:leyu_mobile/features/auth/data/models/verification_response.dart'
    as verification_models;
import 'package:leyu_mobile/features/auth/data/models/user.dart' as auth_user;
import 'package:leyu_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:leyu_mobile/features/auth/domain/repositories/base_data_repository.dart';
import 'package:leyu_mobile/features/home/data/models/micro_task.dart';
import 'package:leyu_mobile/features/home/data/models/task.dart' as home_task;
import 'package:leyu_mobile/features/home/data/models/task_detail.dart';
import 'package:leyu_mobile/features/home/domain/repositories/task_repository.dart';
import 'package:leyu_mobile/features/notification/data/models/notification_model.dart';
import 'package:leyu_mobile/features/notification/data/models/notification_response_model.dart';
import 'package:leyu_mobile/features/notification/domain/repositories/notification_repository.dart';
import 'package:leyu_mobile/features/profile/data/repositories/profile_repository.dart';

auth_user.User makeAuthUser({
  String id = 'user-1',
  String phoneNumber = '+251900000000',
  String? roleName = 'Contributor',
}) {
  return auth_user.User(
    id: id,
    phoneNumber: phoneNumber,
    role: roleName == null ? null : auth_user.Role(name: roleName),
  );
}

verification_models.User makeVerificationUser({
  String id = 'user-1',
  String phoneNumber = '+251900000000',
}) {
  return verification_models.User(
    phoneNumber: phoneNumber,
    isActive: true,
    roleId: 'role-1',
    id: id,
    createdDate: '2026-04-11T00:00:00.000Z',
    updatedDate: '2026-04-11T00:00:00.000Z',
  );
}

verification_models.VerificationResponse makeVerificationResponse({
  String accessToken = 'access-token',
  String userId = 'user-1',
}) {
  return verification_models.VerificationResponse(
    user: makeVerificationUser(id: userId),
    accessToken: accessToken,
  );
}

LoginResponse makeLoginResponse({
  String accessToken = 'access-token',
  String refreshToken = 'refresh-token',
  auth_user.User? user,
}) {
  return LoginResponse(
    user: user ?? makeAuthUser(),
    accessToken: accessToken,
    refreshToken: refreshToken,
  );
}

NewUser makeNewUser() {
  return NewUser(
    firstName: 'Aster',
    middleName: 'K',
    lastName: 'Tadesse',
    birthDate: '1998-01-01',
    gender: 'Female',
    languageId: 'lang-1',
    dialectId: 'dialect-1',
    email: 'aster@example.com',
    password: 'secret123',
  );
}

Language makeLanguage({
  String id = 'lang-1',
  String code = 'am',
  String name = 'Amharic',
}) {
  return Language(id: id, code: code, name: name);
}

Dialect makeDialect({
  String id = 'dialect-1',
  String name = 'Addis Ababa',
}) {
  return Dialect(id: id, name: name);
}

home_task.Task makeTask({
  String id = 'task-1',
  String name = 'Record sentences',
}) {
  return home_task.Task(
    id: id,
    name: name,
    description: 'Record audio data',
    type: 'text-audio',
    requireContributorTest: true,
    dueDate: DateTime.utc(2026, 4, 11),
    averageTime: 15,
    doneCount: 4,
    totalCount: 12,
    rejectedCount: 1,
    approvedCount: 3,
    pendingCount: 2,
    status: 'UNDER_REVIEW',
    estimatedEarning: 42.5,
    earningPerTask: 1.5,
  );
}

MicroTask makeMicroTask({
  String id = 'micro-1',
  String? acceptanceStatus = 'APPROVED',
}) {
  return MicroTask(
    id: id,
    instruction: 'Read the sentence clearly',
    filePath: '/tmp/audio.wav',
    text: 'Sample text',
    currentRetry: 1,
    allowedRetry: 3,
    acceptanceStatus: acceptanceStatus,
    canRetry: true,
  );
}

TaskDetail makeTaskDetail({
  String id = 'task-1',
}) {
  return TaskDetail(
    isTest: true,
    batch: 2,
    task: makeTask(id: id),
    microTasks: [makeMicroTask()],
    taskInstruction: TaskInstruction(
      title: 'Instruction',
      content: 'Follow the instructions carefully.',
    ),
    minSeconds: 2,
    maxSeconds: 8,
    minCharacters: 3,
    maxCharacters: 20,
  );
}

NotificationModel makeNotificationModel({
  String id = 'notif-1',
  DateTime? createdDate,
}) {
  final now = createdDate ?? DateTime.utc(2026, 4, 11, 8, 30);
  return NotificationModel(
    id: id,
    userId: 'user-1',
    title: 'Task update',
    message: 'Your submission was approved.',
    type: 'approval',
    isRead: false,
    createdDate: now,
    updatedDate: now,
  );
}

NotificationResponseModel makeNotificationResponse({
  List<NotificationModel>? notifications,
}) {
  return NotificationResponseModel(
    notifications: notifications ?? [makeNotificationModel()],
    total: notifications?.length ?? 1,
    page: 1,
    limit: 10,
    totalPages: 1,
  );
}

class FakeLocalStorage implements LocalStorage {
  @override
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  String? savedAccessToken;
  String? savedRefreshToken;
  auth_user.User? storedUser;

  @override
  Future<void> clearStorage() async {
    savedAccessToken = null;
    savedRefreshToken = null;
    storedUser = null;
  }

  @override
  Future<String?> getAccessToken() async {
    return savedAccessToken;
  }

  @override
  Future<String?> getRefreshToken() async {
    return savedRefreshToken;
  }

  @override
  Future<auth_user.User?> getUserDetail() async {
    return storedUser;
  }

  @override
  Future<void> saveAccessToken({required String accessToken}) async {
    savedAccessToken = accessToken;
  }

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    savedAccessToken = accessToken;
    savedRefreshToken = refreshToken;
  }

  @override
  Future<void> saveUser(auth_user.User user) async {
    storedUser = user;
  }

  @override
  Future<void> saveUserDetail({
    required String id,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String role,
  }) async {}

  @override
  Future<void> updateUserName({
    required String firstName,
    required String middleName,
    required String lastName,
  }) async {}
}

class FakeAuthRepository implements AuthRepository {
  dartz.Either<Failure, String> registerResult =
      const dartz.Right<Failure, String>('verification-id');
  dartz.Either<Failure, verification_models.VerificationResponse>
      activateAccountResult = dartz.Right<Failure, verification_models.VerificationResponse>(
    makeVerificationResponse(),
  );
  dartz.Either<Failure, void> registerProfileResult = const dartz.Right<Failure, void>(null);
  dartz.Either<Failure, LoginResponse> loginResult =
      dartz.Right<Failure, LoginResponse>(makeLoginResponse());
  dartz.Either<Failure, Map<String, dynamic>> refreshTokenResult =
      const dartz.Right<Failure, Map<String, dynamic>>({
    'accessToken': 'refreshed-access-token',
    'refreshToken': 'refreshed-refresh-token',
  });
  dartz.Either<Failure, void> requestOtpResult = const dartz.Right<Failure, void>(null);
  dartz.Either<Failure, void> verifyOtpResult = const dartz.Right<Failure, void>(null);
  dartz.Either<Failure, void> resetPasswordResult = const dartz.Right<Failure, void>(null);

  String? lastRegisterPhone;
  String? lastActivateVerificationId;
  String? lastActivatePhone;
  String? lastActivateOtp;
  NewUser? lastRegisteredProfile;
  String? lastLoginPhone;
  String? lastLoginPassword;
  String? lastRefreshToken;
  String? lastRequestOtpPhone;
  String? lastVerifyOtpPhone;
  String? lastVerifyOtpCode;
  String? lastResetPasswordPhone;
  String? lastResetPasswordOtp;
  String? lastResetPasswordValue;

  @override
  Future<dartz.Either<Failure, String>> register(String phone) async {
    lastRegisterPhone = phone;
    return registerResult;
  }

  @override
  Future<dartz.Either<Failure, verification_models.VerificationResponse>>
      activateAccount(String verificationId, String phone, String otp) async {
    lastActivateVerificationId = verificationId;
    lastActivatePhone = phone;
    lastActivateOtp = otp;
    return activateAccountResult;
  }

  @override
  Future<dartz.Either<Failure, void>> registerProfile(NewUser newUser) async {
    lastRegisteredProfile = newUser;
    return registerProfileResult;
  }

  @override
  Future<dartz.Either<Failure, LoginResponse>> login(
      String phoneNumber, String password) async {
    lastLoginPhone = phoneNumber;
    lastLoginPassword = password;
    return loginResult;
  }

  @override
  Future<dartz.Either<Failure, Map<String, dynamic>>> refreshAccessToken(
      String refreshToken) async {
    lastRefreshToken = refreshToken;
    return refreshTokenResult;
  }

  @override
  Future<dartz.Either<Failure, void>> requestOtp(String phone) async {
    lastRequestOtpPhone = phone;
    return requestOtpResult;
  }

  @override
  Future<dartz.Either<Failure, void>> resetPassword(
      String phone, String otp, String newPassword) async {
    lastResetPasswordPhone = phone;
    lastResetPasswordOtp = otp;
    lastResetPasswordValue = newPassword;
    return resetPasswordResult;
  }

  @override
  Future<dartz.Either<Failure, void>> verifyOtp(String phone, String otp) async {
    lastVerifyOtpPhone = phone;
    lastVerifyOtpCode = otp;
    return verifyOtpResult;
  }
}

class FakeBaseDataRepository implements BaseDataRepository {
  dartz.Either<Failure, List<Language>> languagesResult =
    dartz.Right<Failure, List<Language>>([makeLanguage()]);
  dartz.Either<Failure, List<Dialect>> dialectsResult =
    dartz.Right<Failure, List<Dialect>>([makeDialect()]);

  String? lastLanguageId;

  @override
  Future<dartz.Either<Failure, List<Language>>> getLanguages() async {
    return languagesResult;
  }

  @override
  Future<dartz.Either<Failure, List<Dialect>>> getDialects(String languageId) async {
    lastLanguageId = languageId;
    return dialectsResult;
  }
}

class FakeTaskRepository implements TaskRepository {
  dartz.Either<Failure, List<home_task.Task>> tasksResult =
    dartz.Right<Failure, List<home_task.Task>>([makeTask()]);
  dartz.Either<Failure, TaskDetail> taskDetailResult =
    dartz.Right<Failure, TaskDetail>(makeTaskDetail());
  dartz.Either<Failure, void> submitAudioResult = const dartz.Right<Failure, void>(null);
  dartz.Either<Failure, void> submitTextResult = const dartz.Right<Failure, void>(null);
  double balanceResult = 120.5;
  bool throwOnBalance = false;
  dartz.Either<Failure, List<dynamic>> submissionHistoryResult =
    const dartz.Right<Failure, List<dynamic>>(['submission-1']);

  int? lastPage;
  int? lastPageSize;
  String? lastFilter;
  String? lastDetailTaskId;
  String? lastAudioTaskId;
  int? lastAudioBatch;
  bool? lastAudioIsTest;
  Map<String, File>? lastAudioRecordings;
  String? lastTextTaskId;
  int? lastTextBatch;
  bool? lastTextIsTest;
  Map<String, String>? lastTextOutput;
  String? lastSubmissionHistoryMicroTaskId;

  @override
  Future<dartz.Either<Failure, List<home_task.Task>>> getMyTasks(
      {int? page, int? pageSize, String? filter}) async {
    lastPage = page;
    lastPageSize = pageSize;
    lastFilter = filter;
    return tasksResult;
  }

  @override
  Future<dartz.Either<Failure, TaskDetail>> getTaskDetail(String taskId) async {
    lastDetailTaskId = taskId;
    return taskDetailResult;
  }

  @override
  Future<dartz.Either<Failure, void>> submitAudioTask(String taskId, int batch,
      bool isTest, Map<String, File> recordings) async {
    lastAudioTaskId = taskId;
    lastAudioBatch = batch;
    lastAudioIsTest = isTest;
    lastAudioRecordings = recordings;
    return submitAudioResult;
  }

  @override
  Future<dartz.Either<Failure, void>> submitTextTask(String taskId, int batch,
      bool isTest, Map<String, String> textOutput) async {
    lastTextTaskId = taskId;
    lastTextBatch = batch;
    lastTextIsTest = isTest;
    lastTextOutput = textOutput;
    return submitTextResult;
  }

  @override
  Future<double> getBalance() async {
    if (throwOnBalance) {
      throw Exception('balance error');
    }
    return balanceResult;
  }

  @override
  Future<dartz.Either<Failure, List<dynamic>>> getSubmissionHistory(
      String microTaskId) async {
    lastSubmissionHistoryMicroTaskId = microTaskId;
    return submissionHistoryResult;
  }
}

class FakeNotificationRepository implements NotificationRepository {
  dartz.Either<Failure, NotificationResponseModel> notificationsResult =
      dartz.Right<Failure, NotificationResponseModel>(makeNotificationResponse());
  dartz.Either<Failure, int> unreadCountResult = const dartz.Right<Failure, int>(3);
  dartz.Either<Failure, void> markAsReadResult = const dartz.Right<Failure, void>(null);
  dartz.Either<Failure, void> markAllAsReadResult = const dartz.Right<Failure, void>(null);

  String? lastNotificationId;
  int? lastPage;
  int? lastLimit;

  @override
  Future<dartz.Either<Failure, NotificationResponseModel>> getNotifications({
    required int page,
    required int limit,
  }) async {
    lastPage = page;
    lastLimit = limit;
    return notificationsResult;
  }

  @override
  Future<dartz.Either<Failure, int>> getUnreadCount() async {
    return unreadCountResult;
  }

  @override
  Future<dartz.Either<Failure, void>> markAsRead(String notificationId) async {
    lastNotificationId = notificationId;
    return markAsReadResult;
  }

  @override
  Future<dartz.Either<Failure, void>> markAllAsRead() async {
    return markAllAsReadResult;
  }
}

class FakeProfileRepository implements ProfileRepository {
  dartz.Either<Failure, auth_user.User> profileResult =
    dartz.Right<Failure, auth_user.User>(makeAuthUser());
  dartz.Either<Failure, bool> updateResult = const dartz.Right<Failure, bool>(true);
  dartz.Either<Failure, String?> uploadResult =
    const dartz.Right<Failure, String?>("https://example.com/profile.jpg");
  dartz.Either<Failure, bool> changePasswordResult = const dartz.Right<Failure, bool>(true);

  Map<String, dynamic>? lastProfileData;
  String? lastImagePath;
  String? lastCurrentPassword;
  String? lastNewPassword;

  @override
  Future<dartz.Either<Failure, auth_user.User>> getUserProfile() async {
    return profileResult;
  }

  @override
  Future<dartz.Either<Failure, bool>> updateUserProfile(
      Map<String, dynamic> profileData) async {
    lastProfileData = profileData;
    return updateResult;
  }

  @override
  Future<dartz.Either<Failure, String?>> uploadProfilePicture(String imagePath) async {
    lastImagePath = imagePath;
    return uploadResult;
  }

  @override
  Future<dartz.Either<Failure, bool>> changePassword(
      String currentPassword, String newPassword) async {
    lastCurrentPassword = currentPassword;
    lastNewPassword = newPassword;
    return changePasswordResult;
  }
}