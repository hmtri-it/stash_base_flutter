import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../index.dart';

final mainViewModelProvider =
    StateNotifierProvider.autoDispose<MainViewModel, CommonState<MainState>>(
  (ref) => MainViewModel(ref),
);

class MainViewModel extends BaseViewModel<MainState> {
  MainViewModel(this._ref) : super(const CommonState(data: MainState()));

  final Ref _ref;

  @visibleForTesting
  StreamSubscription<RemoteMessage>? onMessageOpenedAppSubscription;
  @visibleForTesting
  StreamSubscription<String>? onTokenRefreshSubscription;

  FutureOr<void> init() async {
    await initLocalPushNotification();
    await requestPermissions();
    listenOnDeviceTokenRefresh();
    listenOnMessageOpenedApp();
    await getInitialMessage();
  }

  Future<void> initLocalPushNotification() async {
    await _ref.localPushNotificationHelper.init((_) async {});
  }

  Future<void> requestPermissions() {
    return _ref.permissionHelper.requestNotificationPermission();
  }

  void listenOnDeviceTokenRefresh() {
    onTokenRefreshSubscription?.cancel();
    onTokenRefreshSubscription = _ref.firebaseMessagingService.onTokenRefresh.listen((event) async {
      if (event.isNotEmpty) {
        // post to server
      }
    });
  }

  void listenOnMessageOpenedApp() {
    onMessageOpenedAppSubscription?.cancel();
    onMessageOpenedAppSubscription =
        _ref.firebaseMessagingService.onMessageOpenedApp.listen((_) async {
      await _ref.localPushNotificationHelper.cancelAll();
    });
  }

  Future<void> getInitialMessage() async {
    await runCatching(
      action: () async {
        await _ref.firebaseMessagingService.initialMessage;
      },
      handleErrorWhen: (_) => false,
      handleLoading: false,
    );
  }

  @override
  void dispose() {
    onMessageOpenedAppSubscription?.cancel();
    onTokenRefreshSubscription?.cancel();
    onMessageOpenedAppSubscription = null;
    onTokenRefreshSubscription = null;
    super.dispose();
  }
}
