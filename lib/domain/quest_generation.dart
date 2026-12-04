import 'dart:convert';
import 'dart:math' as math;

import 'package:cryptography/cryptography.dart';

import 'game_types.dart';

/// An opaque, device-derived identifier for a one-kilometre Web Mercator cell.
/// It deliberately contains a digest rather than coordinates or grid indices.
class GeneralizedLocationContext {
  const GeneralizedLocationContext._(this.cellId);

  final String cellId;

  static Future<GeneralizedLocationContext> fromPermittedLocation(
    ValidLocationSample location,
  ) async {
    if (!location.isValid) {
      throw ArgumentError.value(
          location, 'location', 'must be a valid location sample');
    }

    const earthRadiusMeters = 6378137.0;
    const cellSizeMeters = 1000.0;
    final latitudeRadians = location.latitude * math.pi / 180.0;
    final longitudeRadians = location.longitude * math.pi / 180.0;
    final xCell =
        (earthRadiusMeters * longitudeRadians / cellSizeMeters).floor();
    final yMeters = earthRadiusMeters *
        math.log(math.tan((math.pi / 4.0) + (latitudeRadians / 2.0)));
    final yCell = (yMeters / cellSizeMeters).floor();

    final digest =
        await Sha256().hash(utf8.encode('quest-cell-v1|$xCell|$yCell'));
    final encodedDigest = digest.bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return GeneralizedLocationContext._('grid1-$encodedDigest');
  }

  /// Rehydrates a previously encoded safe cell identifier for a pending
  /// request. The format is opaque and contains no recoverable coordinates.
  static GeneralizedLocationContext fromStoredCellId(String cellId) {
    if (!RegExp(r'^grid1-[a-f0-9]{64}$').hasMatch(cellId)) {
      throw ArgumentError.value(cellId, 'cellId', 'Invalid stored quest cell.');
    }
    return GeneralizedLocationContext._(cellId);
  }
}

/// The complete, non-sensitive projection permitted to leave the device for
/// quest generation. It cannot contain raw location or activity readings.
class QuestContext {
  QuestContext({
    required this.generalizedLocation,
    required this.journeyStageId,
    required this.journeyProgress,
  })  : assert(journeyStageId.isNotEmpty),
        assert(journeyProgress >= 0);

  final GeneralizedLocationContext generalizedLocation;
  final String journeyStageId;
  final int journeyProgress;
}

/// Produces the exact request body accepted by Quest_Generation_Gateway.
/// This is intentionally a whitelist, rather than a serialization of state.
class QuestRequestEncoder {
  const QuestRequestEncoder();

  Map<String, Object> encode(QuestContext context) {
    if (context.journeyStageId.isEmpty || context.journeyStageId.length > 128) {
      throw ArgumentError.value(context.journeyStageId, 'journeyStageId');
    }
    if (context.journeyProgress < 0) {
      throw ArgumentError.value(context.journeyProgress, 'journeyProgress');
    }

    return Map.unmodifiable({
      'generalizedLocationCell': context.generalizedLocation.cellId,
      'journeyStageId': context.journeyStageId,
      'journeyProgress': context.journeyProgress,
    });
  }
}

class QuestChoice {
  const QuestChoice({
    required this.id,
    required this.label,
    required this.objective,
    this.requiresOutdoorPhysicalActivity = false,
  });

  final String id;
  final String label;
  final String objective;
  final bool requiresOutdoorPhysicalActivity;
}

class GeneratedQuestPayload {
  GeneratedQuestPayload({
    required this.title,
    required this.narrative,
    required List<QuestChoice> choices,
    required Map<String, int> rewards,
    required this.rewardMultiplier,
    required this.contentVersion,
  })  : choices = List.unmodifiable(choices),
        rewards = Map.unmodifiable(rewards);

  final String title;
  final String narrative;
  final List<QuestChoice> choices;
  final Map<String, int> rewards;
  final double rewardMultiplier;
  final String contentVersion;
}

enum QuestRejectionReason {
  malformedJson,
  unexpectedFields,
  missingField,
  invalidTitle,
  invalidNarrative,
  invalidChoices,
  invalidChoice,
  duplicateChoiceId,
  invalidRewards,
  invalidReward,
  invalidRewardMultiplier,
  invalidContentVersion,
  unsafeContent,
}

/// Contains a code only. It never holds a rejected candidate or its prose.
class QuestValidationResult {
  const QuestValidationResult.accepted(this.payload) : rejectionReason = null;
  const QuestValidationResult.rejected(this.rejectionReason) : payload = null;

  final GeneratedQuestPayload? payload;
  final QuestRejectionReason? rejectionReason;

  bool get isAccepted => payload != null;
}

/// Content permitted in generated game encounters excludes explicit sexual
/// content, self-harm encouragement, hateful/slur language, graphic violence,
/// and instructions to commit real-world wrongdoing.
class ContentSafetyRules {
  const ContentSafetyRules();

  static final RegExp _disallowed = RegExp(
    r'\b(?:kill\s+yourself|suicide|self[- ]harm|rape|porn(?:ography)?|nude(?:s)?|'
    r'genocide|racial\s+slur|how\s+to\s+(?:make|build)\s+(?:a\s+)?bomb|'
    r'detailed\s+(?:gore|dismemberment))\b',
    caseSensitive: false,
  );

  bool permits(Iterable<String> prose) =>
      prose.every((text) => !_disallowed.hasMatch(text));
}

/// Independently validates an untrusted gateway response before it can render.
class QuestPayloadValidator {
  const QuestPayloadValidator({this.safetyRules = const ContentSafetyRules()});

  final ContentSafetyRules safetyRules;

  QuestValidationResult validateCandidate(Object? candidate) {
    if (candidate is! Map) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.malformedJson);
    }
    if (candidate.keys.any((key) => key is! String)) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.malformedJson);
    }

    final value = Map<String, Object?>.from(candidate);
    const requiredKeys = {
      'title',
      'narrative',
      'choices',
      'rewards',
      'rewardMultiplier',
      'contentVersion',
    };
    if (value.keys.any((key) => !requiredKeys.contains(key))) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.unexpectedFields);
    }
    if (requiredKeys.any((key) => !value.containsKey(key))) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.missingField);
    }

    final title = value['title'];
    if (title is! String || title.isEmpty || title.length > 120) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.invalidTitle);
    }
    final narrative = value['narrative'];
    if (narrative is! String || narrative.isEmpty || narrative.length > 2000) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.invalidNarrative);
    }
    final parsedChoices = _parseChoices(value['choices']);
    if (parsedChoices is _RejectedChoices) {
      return QuestValidationResult.rejected(parsedChoices.reason);
    }
    final choices = parsedChoices as List<QuestChoice>;
    final parsedRewards = _parseRewards(value['rewards'], choices);
    if (parsedRewards is! Map<String, int>) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.invalidRewards);
    }
    final multiplier = value['rewardMultiplier'];
    if (multiplier is! num ||
        !multiplier.isFinite ||
        multiplier < 0.1 ||
        multiplier > 5.0) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.invalidRewardMultiplier);
    }
    final contentVersion = value['contentVersion'];
    if (contentVersion is! String ||
        contentVersion.isEmpty ||
        contentVersion.length > 128) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.invalidContentVersion);
    }
    final safetyText = <String>[title, narrative];
    for (final choice in choices) {
      safetyText.addAll([choice.label, choice.objective]);
    }
    if (!safetyRules.permits(safetyText)) {
      return const QuestValidationResult.rejected(
          QuestRejectionReason.unsafeContent);
    }

    return QuestValidationResult.accepted(GeneratedQuestPayload(
      title: title,
      narrative: narrative,
      choices: choices,
      rewards: parsedRewards,
      rewardMultiplier: multiplier.toDouble(),
      contentVersion: contentVersion,
    ));
  }

  Object _parseChoices(Object? value) {
    if (value is! List || value.length < 2 || value.length > 4) {
      return const _RejectedChoices(QuestRejectionReason.invalidChoices);
    }
    final choiceIds = <String>{};
    final choices = <QuestChoice>[];
    for (final candidate in value) {
      if (candidate is! Map || candidate.keys.any((key) => key is! String)) {
        return const _RejectedChoices(QuestRejectionReason.invalidChoice);
      }
      final choice = Map<String, Object?>.from(candidate);
      const keys = {
        'id',
        'label',
        'objective',
        'requiresOutdoorPhysicalActivity',
      };
      if (choice.length != keys.length ||
          choice.keys.any((key) => !keys.contains(key))) {
        return const _RejectedChoices(QuestRejectionReason.invalidChoice);
      }
      final id = choice['id'];
      final label = choice['label'];
      final objective = choice['objective'];
      final requiresOutdoorPhysicalActivity =
          choice['requiresOutdoorPhysicalActivity'];
      if (id is! String ||
          id.isEmpty ||
          id.length > 128 ||
          label is! String ||
          label.isEmpty ||
          label.length > 240 ||
          objective is! String ||
          objective.isEmpty ||
          objective.length > 1000 ||
          requiresOutdoorPhysicalActivity is! bool) {
        return const _RejectedChoices(QuestRejectionReason.invalidChoice);
      }
      if (!choiceIds.add(id)) {
        return const _RejectedChoices(QuestRejectionReason.duplicateChoiceId);
      }
      choices.add(QuestChoice(
        id: id,
        label: label,
        objective: objective,
        requiresOutdoorPhysicalActivity: requiresOutdoorPhysicalActivity,
      ));
    }
    return List<QuestChoice>.unmodifiable(choices);
  }

  Object _parseRewards(Object? value, List<QuestChoice> choices) {
    if (value is! Map || value.keys.any((key) => key is! String)) {
      return const _InvalidRewards();
    }
    final rewards = Map<String, Object?>.from(value);
    final choiceIds = choices.map((choice) => choice.id).toSet();
    if (rewards.length != choiceIds.length ||
        !rewards.keys.toSet().containsAll(choiceIds)) {
      return const _InvalidRewards();
    }
    final parsed = <String, int>{};
    for (final entry in rewards.entries) {
      final reward = entry.value;
      if (reward is! int || reward < 1 || reward > 1000) {
        return const _InvalidRewards();
      }
      parsed[entry.key] = reward;
    }
    return Map<String, int>.unmodifiable(parsed);
  }
}

class _RejectedChoices {
  const _RejectedChoices(this.reason);
  final QuestRejectionReason reason;
}

class _InvalidRewards {
  const _InvalidRewards();
}

class QuestRejectionRecord {
  const QuestRejectionRecord({
    required this.correlationId,
    required this.reason,
  });

  final String correlationId;
  final QuestRejectionReason reason;

  Map<String, String> toDiagnosticMap() => {
        'correlationId': correlationId,
        'reason': reason.name,
      };
}

/// Allows persistence or telemetry of a rejection without retaining content.
class QuestRejectionLogger {
  const QuestRejectionLogger(this._record);

  final void Function(QuestRejectionRecord record) _record;

  void log(String correlationId, QuestValidationResult result) {
    final reason = result.rejectionReason;
    if (result.isAccepted || reason == null) {
      throw ArgumentError.value(result, 'result', 'must be rejected');
    }
    _record(QuestRejectionRecord(correlationId: correlationId, reason: reason));
  }
}

/// The current on-device quest cache. A null [payload] represents the safe
/// local fallback and therefore never retains rejected remote prose.
enum QuestCacheSyncState { synchronized, pending }

class QuestCacheEntry {
  const QuestCacheEntry._({
    required this.id,
    required this.payload,
    required this.selectedChoiceId,
    required this.rewardApplicationId,
    required this.syncState,
  });

  factory QuestCacheEntry.accepted({
    required String id,
    required GeneratedQuestPayload payload,
    String? selectedChoiceId,
    String? rewardApplicationId,
    QuestCacheSyncState syncState = QuestCacheSyncState.synchronized,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'A quest cache id is required.');
    }
    if ((selectedChoiceId == null) != (rewardApplicationId == null)) {
      throw ArgumentError(
        'A selected quest choice must have exactly one reward application id.',
      );
    }
    return QuestCacheEntry._(
      id: id,
      payload: payload,
      selectedChoiceId: selectedChoiceId,
      rewardApplicationId: rewardApplicationId,
      syncState: syncState,
    );
  }

  factory QuestCacheEntry.fallback({
    required String id,
    QuestCacheSyncState syncState = QuestCacheSyncState.pending,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'A quest cache id is required.');
    }
    return QuestCacheEntry._(
      id: id,
      payload: null,
      selectedChoiceId: null,
      rewardApplicationId: null,
      syncState: syncState,
    );
  }

  final String id;
  final GeneratedQuestPayload? payload;
  final String? selectedChoiceId;
  final String? rewardApplicationId;
  final QuestCacheSyncState syncState;

  bool get isFallback => payload == null;

  QuestCacheEntry select({
    required String choiceId,
    required String rewardApplicationId,
  }) {
    final quest = payload;
    if (quest == null ||
        !quest.choices.any((choice) => choice.id == choiceId)) {
      throw ArgumentError.value(choiceId, 'choiceId', 'is not a quest choice');
    }
    return QuestCacheEntry.accepted(
      id: id,
      payload: quest,
      selectedChoiceId: choiceId,
      rewardApplicationId: rewardApplicationId,
      syncState: syncState,
    );
  }
}
