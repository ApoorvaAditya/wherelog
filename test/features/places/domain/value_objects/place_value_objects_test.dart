import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/domain/value_objects/city_id.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  group('CountryCode', () {
    test('accepts two upper-case letters', () {
      expect(countryOf('FR').value, 'FR');
      expect(countryOf('FR').isUs, isFalse);
      expect(countryOf('US'), CountryCode.us);
      expect(CountryCode.us.isUs, isTrue);
    });

    for (final input in ['fr', 'F', 'FRA', 'F1', '']) {
      test('rejects "$input"', () {
        expect(
          CountryCode.create(input).getLeft().toNullable(),
          ValueFailure<String>.invalidFormat(failedValue: input),
        );
      });
    }
  });

  group('UsStateFips', () {
    test('accepts two digits', () => expect(stateOf('17').value, '17'));

    for (final input in ['00', '7', '170', 'IL', '']) {
      test('rejects "$input"', () {
        expect(UsStateFips.create(input).isLeft(), isTrue);
      });
    }
  });

  group('UsCountyFips', () {
    test('accepts five digits and knows its state', () {
      final county = countyOf('17031');
      expect(county.value, '17031');
      expect(county.state, stateOf('17'));
    });

    for (final input in ['1703', '170310', '17000', '00031', 'ABCDE']) {
      test('rejects "$input"', () {
        expect(
          UsCountyFips.create(input).getLeft().toNullable(),
          ValueFailure<String>.invalidFormat(failedValue: input),
        );
      });
    }
  });

  group('RegionCode', () {
    test('accepts an ISO 3166-2 code and knows its country', () {
      final region = regionOf('CA-ON');
      expect(region.value, 'CA-ON');
      expect(region.country, countryOf('CA'));
      expect(regionOf('GB-ENG').value, 'GB-ENG');
      expect(regionOf('FR-75').value, 'FR-75');
    });

    for (final input in ['US-IL', 'CA', 'CA-', 'ca-on', 'CA-ONTA', 'C1-ON']) {
      test('rejects "$input"', () {
        expect(
          RegionCode.create(input).getLeft().toNullable(),
          ValueFailure<String>.invalidFormat(failedValue: input),
        );
      });
    }
  });

  group('CityId', () {
    test('accepts a positive id', () => expect(cityIdOf(1).value, 1));

    test('rejects zero and below', () {
      expect(
        CityId.create(0).getLeft().toNullable(),
        const ValueFailure<int>.belowMinimum(failedValue: 0, min: 1),
      );
      expect(CityId.create(-4).isLeft(), isTrue);
    });
  });
}
