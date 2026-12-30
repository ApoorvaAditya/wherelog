import 'package:app_core/app_core.dart';
import 'package:app_share/app_share.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'share_print.freezed.dart';

/// What to share: the print as a PNG, and where the share sheet points.
@freezed
abstract class SharePrintParams with _$SharePrintParams {
  /// Shares [image], pointing the sheet at [anchor].
  const factory(ShareImage image, ShareAnchor anchor) = _SharePrintParams;
}

/// Opens the share sheet with the map print.
@injectable
class SharePrint
    implements UseCase<ShareFailure, ShareOutcome, SharePrintParams> {
  /// Shares through [_share].
  const new(this._share);

  final ShareService _share;

  @override
  Future<Either<ShareFailure, ShareOutcome>> call(SharePrintParams params) =>
      _share.shareImage(params.image, params.anchor);
}
