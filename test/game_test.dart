import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kule_kurma/oyun_kule_kurma.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kuleConfig.title.length, 33);
    expect(kuleConfig.tagline.length, 33);
    for (final s in kuleConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kuleRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kuleId, optionalMechanics: kuleRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kuleRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
