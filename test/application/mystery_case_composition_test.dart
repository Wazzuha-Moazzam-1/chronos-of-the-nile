import 'package:chronos_of_the_nile/application/app_composition.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:test/test.dart';

void main() {
  test('builds a case context from safe state and bounded local aggregates',
      () async {
    final closedCases = List.generate(
      11,
      (index) => ClosedCaseMetadata(
        source: CaseSource.anubisLostSoulInvestigation,
        category: CaseCategory('category-$index'),
        difficulty: CaseDifficulty(1),
        closureKind: CaseClosureKind.resolved,
        closedAt: DateTime.utc(2026, 1, index + 1),
      ),
    );
    final snapshot = GameSnapshot(
      closedCaseMetadata: closedCases,
      trackingState: TrackingStateSnapshot(
        sessionId: 'session-1',
        territoryProgress: 'Memphis',
        journeyStageId: 'nile-1',
        journeyProgress: 42,
        dailyStepTotalDate: DateTime.utc(2026, 1, 11),
        dailyStepTotal: 100,
        latestValidLocation: ValidLocationSample(
          timestamp: DateTime.utc(2026, 1, 11),
          latitude: 30.0444,
          longitude: 31.2357,
          accuracyMeters: 5,
          speedKph: 3,
        ),
      ),
    );

    final context = await buildMysteryCaseGenerationContext(
      snapshot: snapshot,
    );

    expect(context, isNotNull);
    expect(context!.questContext.generalizedLocation.cellId,
        matches(RegExp(r'^grid1-[a-f0-9]{64}$')));
    expect(context.questContext.journeyStageId, 'nile-1');
    expect(context.questContext.journeyProgress, 42);
    expect(context.personalization.difficulty.value, 1);
    expect(
        context.personalization
            .sourceCounts[CaseSource.anubisLostSoulInvestigation],
        10);
    expect(context.personalization.categoryCounts, hasLength(10));
    expect(
        context.personalization.categoryCounts, isNot(contains('category-0')));
    expect(context.personalization.resolvedCount, 11);
    expect(context.personalization.abandonedCount, 0);
  });

  test('does not build a case context without a permitted location', () async {
    final context = await buildMysteryCaseGenerationContext(
      snapshot: GameSnapshot(
        trackingState: TrackingStateSnapshot(
          sessionId: 'session-1',
          territoryProgress: 'Memphis',
          journeyStageId: 'nile-1',
          journeyProgress: 42,
          dailyStepTotalDate: DateTime.utc(2026, 1, 11),
          dailyStepTotal: 100,
        ),
      ),
    );

    expect(context, isNull);
  });
}
