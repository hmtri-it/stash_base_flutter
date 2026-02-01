import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:nalsflutter/index.dart';

import '../../../../common/index.dart';

void main() {
  group(
    'CommonImage.iconData',
    () {
      testGoldens('icon_data', (tester) async {
        await tester.testWidget(
          filename: 'common_image/icon_data',
          widget: UnconstrainedBox(
            child: CommonImage.iconData(
              iconData: Icons.add,
              size: 48,
            ),
          ),
          includeTextScalingCase: false,
        );
      });
    },
  );

  group(
    'CommonImage.asset',
    () {
      testGoldens('asset', (tester) async {
        await tester.testWidget(
          filename: 'common_image/asset',
          widget: UnconstrainedBox(
            child: CommonImage.asset(
              path: image.imageAppIcon,
              width: 234,
              height: 506,
            ),
          ),
          includeTextScalingCase: false,
        );
      });
    },
  );

  group(
    'CommonImage.network',
    () {
      testGoldens('network', (tester) async {
        await tester.testWidget(
          filename: 'common_image/network',
          widget: UnconstrainedBox(child: CommonImage.network(url: testImageUrl)),
        );
      });
    },
  );

  group(
    'CommonImage.svg',
    () {
      testGoldens('svg', (tester) async {
        await tester.testWidget(
          filename: 'common_image/svg',
          widget: UnconstrainedBox(child: CommonImage.svg(path: image.iconBack)),
        );
      });
    },
  );
}
