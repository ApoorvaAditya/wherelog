import 'dart:typed_data';

import 'package:app_share/app_share.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/share_print.dart';

class _MockShareService extends Mock implements ShareService;

/// The PNG signature and one more byte.
final Uint8List samplePng = Uint8List.fromList([
  137, 80, 78, 71, 13, 10, 26, 10, 0, //
]);

ShareImage sampleImage() => ShareImage.create(
  samplePng,
  fileName: 'x.png',
).getOrElse((f) => fail('$f'));

ShareAnchor sampleAnchor() =>
    ShareAnchor.fromRect(const Rect.fromLTWH(0, 0, 10, 10)) ?? fail('anchor');

void main() {
  test('shares the image through the share sheet', () async {
    final service = _MockShareService();
    final image = sampleImage();
    final anchor = sampleAnchor();
    when(() => service.shareImage(image, anchor))
        .thenAnswer((_) async => right(ShareOutcome.shared));
    expect(
      await SharePrint(service)(SharePrintParams(image, anchor)),
      right<ShareFailure, ShareOutcome>(ShareOutcome.shared),
    );
  });
}
