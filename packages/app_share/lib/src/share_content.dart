import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_content.freezed.dart';

/// Text to share: trimmed, 1 to [maxLength] characters, with an optional
/// subject (used by email-like targets), at most 200 characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShareText with _$ShareText {
  const new _();

  const factory _internal(String text, Option<String> subject) = _ShareText;

  /// Longest text that share targets handle reliably.
  static const int maxLength = 10000;

  /// Longest subject.
  static const int maxSubjectLength = 200;

  /// Validates [text] and, when given, [subject].
  static Either<ValueFailure<String>, ShareText> create(
    String text, {
    Option<String> subject = const None(),
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: text));
    }
    if (trimmed.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: text, max: '$maxLength'),
      );
    }
    final cleanSubject = subject.map((s) => s.trim());
    final badSubject = cleanSubject.filter(
      (s) => s.isEmpty || s.length > maxSubjectLength,
    );
    return badSubject.match(
      () => right(ShareText._internal(trimmed, cleanSubject)),
      (s) => left(ValueFailure.invalidFormat(failedValue: s)),
    );
  }
}

/// A web link to share (always `http` or `https`).
@freezed
abstract class ShareLink with _$ShareLink {
  /// Shares [url].
  const factory(HttpUrl url) = _ShareLink;
}

/// A PNG image to share, with its file name and optional text.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShareImage with _$ShareImage {
  const new _();

  const factory _internal(Uint8List png, String fileName, Option<String> text) =
      _ShareImage;

  static const List<int> _signature = [137, 80, 78, 71, 13, 10, 26, 10];

  static final RegExp _fileName = RegExp(r'^[A-Za-z0-9][A-Za-z0-9_-]*\.png$');

  /// Validates [png] (it must start with the PNG signature), [fileName]
  /// (letters, digits, `-` and `_`, ending in `.png`) and, when given,
  /// [text] (trimmed, not blank, at most [ShareText.maxLength]).
  static Either<ValueFailure<String>, ShareImage> create(
    Uint8List png, {
    required String fileName,
    Option<String> text = const None(),
  }) {
    final isPng =
        png.length > _signature.length &&
        [for (var i = 0; i < _signature.length; i++) png[i] == _signature[i]]
            .every((same) => same);
    if (!isPng) {
      return left(ValueFailure.invalidFormat(failedValue: '${png.length}'));
    }
    if (!_fileName.hasMatch(fileName)) {
      return left(ValueFailure.invalidFormat(failedValue: fileName));
    }
    final cleanText = text.map((t) => t.trim());
    final badText = cleanText.filter(
      (t) => t.isEmpty || t.length > ShareText.maxLength,
    );
    return badText.match(
      () => right(ShareImage._internal(png, fileName, cleanText)),
      (t) => left(ValueFailure.invalidFormat(failedValue: t)),
    );
  }
}
