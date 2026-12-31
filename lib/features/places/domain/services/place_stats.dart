import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

part 'place_stats.freezed.dart';

/// How many places of one [kind] count as visited, out of how many.
///
/// `copyWith` is disabled: tallies come from [PlaceStats.of].
@Freezed(copyWith: false)
abstract class PlaceTally with _$PlaceTally {
  const new _();

  const factory _internal({
    required PlaceKind kind,
    required int visited,
    required int notCounted,
    required Option<int> total,
  }) = _PlaceTally;

  /// The share of [total] visited, from 0 to 1, when there is a total.
  Option<double> get share => total.map((all) => visited / all);
}

/// The tallies the stats screen shows, worked out from a [PlaceLog].
///
/// Countries count only the 193 UN members and the 2 observer states, so a
/// mark on a territory such as Greenland shows on the map but not in the
/// count of 195. US states count the 50 states, not DC.
abstract final class PlaceStats {
  /// The 195 countries the count is out of: UN members and observer states,
  /// by ISO 3166-1 alpha-2 code.
  static const Set<String> countryCodes = {
    'AD',
    'AE',
    'AF',
    'AG',
    'AL',
    'AM',
    'AO',
    'AR',
    'AT',
    'AU',
    'AZ',
    'BA',
    'BB',
    'BD',
    'BE',
    'BF',
    'BG',
    'BH',
    'BI',
    'BJ',
    'BN',
    'BO',
    'BR',
    'BS',
    'BT',
    'BW',
    'BY',
    'BZ',
    'CA',
    'CD',
    'CF',
    'CG',
    'CH',
    'CI',
    'CL',
    'CM',
    'CN',
    'CO',
    'CR',
    'CU',
    'CV',
    'CY',
    'CZ',
    'DE',
    'DJ',
    'DK',
    'DM',
    'DO',
    'DZ',
    'EC',
    'EE',
    'EG',
    'ER',
    'ES',
    'ET',
    'FI',
    'FJ',
    'FM',
    'FR',
    'GA',
    'GB',
    'GD',
    'GE',
    'GH',
    'GM',
    'GN',
    'GQ',
    'GR',
    'GT',
    'GW',
    'GY',
    'HN',
    'HR',
    'HT',
    'HU',
    'ID',
    'IE',
    'IL',
    'IN',
    'IQ',
    'IR',
    'IS',
    'IT',
    'JM',
    'JO',
    'JP',
    'KE',
    'KG',
    'KH',
    'KI',
    'KM',
    'KN',
    'KP',
    'KR',
    'KW',
    'KZ',
    'LA',
    'LB',
    'LC',
    'LI',
    'LK',
    'LR',
    'LS',
    'LT',
    'LU',
    'LV',
    'LY',
    'MA',
    'MC',
    'MD',
    'ME',
    'MG',
    'MH',
    'MK',
    'ML',
    'MM',
    'MN',
    'MR',
    'MT',
    'MU',
    'MV',
    'MW',
    'MX',
    'MY',
    'MZ',
    'NA',
    'NE',
    'NG',
    'NI',
    'NL',
    'NO',
    'NP',
    'NR',
    'NZ',
    'OM',
    'PA',
    'PE',
    'PG',
    'PH',
    'PK',
    'PL',
    'PS',
    'PT',
    'PW',
    'PY',
    'QA',
    'RO',
    'RS',
    'RU',
    'RW',
    'SA',
    'SB',
    'SC',
    'SD',
    'SE',
    'SG',
    'SI',
    'SK',
    'SL',
    'SM',
    'SN',
    'SO',
    'SR',
    'SS',
    'ST',
    'SV',
    'SY',
    'SZ',
    'TD',
    'TG',
    'TH',
    'TJ',
    'TL',
    'TM',
    'TN',
    'TO',
    'TR',
    'TT',
    'TV',
    'TZ',
    'UA',
    'UG',
    'US',
    'UY',
    'UZ',
    'VA',
    'VC',
    'VE',
    'VN',
    'VU',
    'WS',
    'YE',
    'ZA',
    'ZM',
    'ZW',
  };

  /// The FIPS code of the District of Columbia, which is not a state.
  static const String _districtOfColumbia = '11';

  /// How many US counties and county equivalents there are, as bundled.
  static const int usCountyCount = 3143;

  /// The tallies of [log]: countries, US states and US counties always,
  /// regions and cities once any are marked.
  static List<PlaceTally> of(PlaceLog log) => [
    _tally(log, PlaceKind.country, Some(countryCodes.length)),
    _tally(log, PlaceKind.usState, const Some(50)),
    _tally(log, PlaceKind.usCounty, const Some(usCountyCount)),
    for (final kind in [PlaceKind.region, PlaceKind.city])
      if (log.placesOf(kind).isNotEmpty) _tally(log, kind, const None()),
  ];

  static bool _isCounted(PlaceRef place) => switch (place) {
    CountryPlace(:final code) => countryCodes.contains(code.value),
    UsStatePlace(:final fips) => fips.value != _districtOfColumbia,
    UsCountyPlace() || RegionPlace() || CityPlace() => true,
  };

  static PlaceTally _tally(PlaceLog log, PlaceKind kind, Option<int> total) {
    final levels = [
      for (final MapEntry(key: place, value: level)
          in log.placesOf(kind).entries)
        if (_isCounted(place)) level,
    ];
    final visited = levels.where((level) => level.countsAsVisited).length;
    return PlaceTally._internal(
      kind: kind,
      visited: visited,
      notCounted: levels.length - visited,
      total: total,
    );
  }
}
