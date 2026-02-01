import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../index.dart';

final loginViewModelProvider =
    StateNotifierProvider.autoDispose<LoginViewModel, CommonState<LoginState>>(
  (ref) => LoginViewModel(ref),
);

class LoginViewModel extends BaseViewModel<LoginState> {
  LoginViewModel(this._ref) : super(const CommonState(data: LoginState()));

  final Ref _ref;

  void setEmail(String email) {
    data = data.copyWith(
      email: email,
      onPageError: '',
    );
  }

  void setPassword(String password) {
    data = data.copyWith(
      password: password,
      onPageError: '',
    );
  }

  FutureOr<void> login() async {
    await runCatching(
      action: () async {
        final email = data.email.trim();
        final response = await _ref.appApiService.login(
          email: email,
          password: data.password,
        );

        final deviceToken = await _ref.sharedViewModel.deviceToken;
        Log.d('deviceToken: $deviceToken'.hardcoded);

        await Future.wait([
          _ref.appPreferences.saveAccessToken(response.accessToken),
          _ref.appPreferences.saveRefreshToken(response.refreshToken),
          _ref.appPreferences.saveIsLoggedIn(true),
        ]);

        await _ref.nav.replaceAll([MainRoute()]);
      },
      handleErrorWhen: (_) => false,
      doOnError: (e) async {
        data = data.copyWith(onPageError: e.message);
      },
    );
  }
}
