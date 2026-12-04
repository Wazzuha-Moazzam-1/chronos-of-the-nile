import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

void main() {
  // Feature: chronos-of-the-nile, Property 31: User-visible remote failures do
  // not leak internals.
  // Validates: Requirements 10.4
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('feature-level remote failures exclude generated internal details',
      (tokenSeed, featureSeed) {
    final secret = 'credential-$tokenSeed-endpoint-$tokenSeed';
    final feature = RemoteFeature
        .values[featureSeed.remainder(RemoteFeature.values.length).abs()];
    final presentation = RemoteFailurePresentation.forFeature(feature);
    final visible =
        '${presentation.title} ${presentation.message}'.toLowerCase();

    expect(presentation.feature, feature);
    expect(visible, isNot(contains(secret.toLowerCase())));
    expect(visible, isNot(contains('credential')));
    expect(visible, isNot(contains('endpoint')));
    expect(visible, isNot(contains('exception')));
    expect(visible, isNot(contains('stack')));
  });
}
