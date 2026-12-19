import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/prayer/prayer_service.dart';

void main() {
  test('method by country', () {
    expect(methodForCountry('EG'), (CalculationMethod.egyptian, Madhab.shafi));
    expect(methodForCountry('SA'), (CalculationMethod.umm_al_qura, Madhab.shafi));
    expect(methodForCountry('PK'), (CalculationMethod.karachi, Madhab.hanafi));
    expect(methodForCountry('ID').$1, CalculationMethod.singapore);
    expect(methodForCountry('DE').$1, CalculationMethod.muslim_world_league);
    expect(methodForCountry(null).$1, CalculationMethod.muslim_world_league);
  });
}
