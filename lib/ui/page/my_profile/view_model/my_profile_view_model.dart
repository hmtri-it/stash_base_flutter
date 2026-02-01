import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../index.dart';

final myProfileViewModelProvider =
    StateNotifierProvider.autoDispose<MyProfileViewModel, CommonState<MyProfileState>>(
  (ref) => MyProfileViewModel(ref),
);

class MyProfileViewModel extends BaseViewModel<MyProfileState> {
  MyProfileViewModel(this._ref)
      : super(
          const CommonState(data: MyProfileState()),
        );

  final Ref _ref;

  Future<void> getMe() {
    return runCatching(
      action: () async {
        final userData = await _ref.appApiService.getMe();
        data = data.copyWith(userData: userData);
      },
    );
  }

  Future<void> logout() {
    return runCatching(
      action: () async {
        await _ref.appApiService.logout();
      },
      doOnCompleted: () async => await _ref.sharedViewModel.forceLogout(),
      handleErrorWhen: (_) => false,
    );
  }

  Future<void> deleteAccount() async {
    return runCatching(
      action: () async {
        await _ref.appApiService.deleteAccount();
      },
      doOnCompleted: () async => await _ref.sharedViewModel.forceLogout(),
      handleErrorWhen: (_) => false,
    );
  }
}
