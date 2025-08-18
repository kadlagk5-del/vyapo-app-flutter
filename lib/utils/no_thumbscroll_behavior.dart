import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/annotations/do_not_modify_without_approval.dart';

@DoNotModifyWithoutApproval(
  message: 'This code was reviewed by Senior Developer Vaibhav. Any changes require his explicit approval.'
)

class NoThumbScrollBehavior extends ScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      };
}
