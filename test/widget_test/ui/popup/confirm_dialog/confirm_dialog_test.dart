import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:nalsflutter/index.dart';

import '../../../../common/index.dart';

void main() {
  group(
    'ConfirmDialog',
    () {
      testGoldens(
        'default with short message',
        (tester) async {
          await tester.testWidget(
            filename: 'confirm_dialog/default with short message',
            widget: const ConfirmDialog(
              message: 'この操作を実行しますか？',
            ),
            fullHeightDeviceCases: [],
            includeTextScalingCase: false,
          );
        },
      );

      testGoldens(
        'with custom button labels',
        (tester) async {
          await tester.testWidget(
            filename: 'confirm_dialog/with custom button labels',
            widget: const ConfirmDialog(
              message: '削除しますか？',
              confirmButtonText: '削除する',
              cancelButtonText: 'キャンセル',
            ),
            fullHeightDeviceCases: [],
            includeTextScalingCase: false,
          );
        },
      );

      testGoldens(
        'long message',
        (tester) async {
          await tester.testWidget(
            filename: 'confirm_dialog/long message',
            widget: const ConfirmDialog(
              message: 'これは非常に長いメッセージです。確認ダイアログで複数行にわたって表示される場合のレイアウトを確認します。',
            ),
            fullHeightDeviceCases: [],
            includeTextScalingCase: false,
          );
        },
      );
    },
  );

  group(
    'deleteAccount',
    () {
      testGoldens(
        'default',
        (tester) async {
          await tester.testWidget(
            filename: 'confirm_dialog/default',
            widget: ConfirmDialog.deleteAccount(doOnConfirm: () {}),
            fullHeightDeviceCases: [],
            includeTextScalingCase: false,
          );
        },
      );
    },
  );

  group(
    'logOut',
    () {
      testGoldens(
        'default',
        (tester) async {
          await tester.testWidget(
            filename: 'confirm_dialog/default',
            widget: ConfirmDialog.logOut(doOnConfirm: () {}),
            fullHeightDeviceCases: [],
            includeTextScalingCase: false,
          );
        },
      );
    },
  );
}
