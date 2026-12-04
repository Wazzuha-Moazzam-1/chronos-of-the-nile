import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../application/map_tile_source.dart';
import '../application/mystery_case_controller.dart';
import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import '../platform/tracking_platform_port.dart';
import 'pixel_art.dart';
import 'presentation_controller.dart';

class ChronosApp extends StatelessWidget {
  const ChronosApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Chronos of the Nile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xff050611),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xffffc642),
            onPrimary: Color(0xff10100f),
            secondary: Color(0xff44e2c6),
            surface: Color(0xff0d0c1d),
            onSurface: Color(0xffeee7d5),
          ),
          textTheme: const TextTheme(
            headlineSmall: TextStyle(
                fontFamily: 'serif',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xffefc461)),
            titleLarge: TextStyle(
                fontFamily: 'serif',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xfff1c75d)),
            titleMedium: TextStyle(
                fontFamily: 'serif',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xfff3ce73)),
            bodyMedium:
                TextStyle(fontSize: 13, height: 1.35, color: Color(0xffd8d4cb)),
            bodySmall: TextStyle(color: Color(0xffa8a6b0)),
          ),
        ),
        home: const ChronosNavigationShell(),
      );
}

class MotionPolicy {
  const MotionPolicy();
  bool reducesMotion(BuildContext context) {
    final mediaQuery = MediaQuery.maybeOf(context);
    return mediaQuery?.disableAnimations == true ||
        mediaQuery?.accessibleNavigation == true;
  }

  Duration durationFor(BuildContext context) => reducesMotion(context)
      ? Duration.zero
      : const Duration(milliseconds: 250);
}

class ChronosNavigationShell extends ConsumerStatefulWidget {
  const ChronosNavigationShell({super.key});
  @override
  ConsumerState<ChronosNavigationShell> createState() =>
      _ChronosNavigationShellState();
}

class _ChronosNavigationShellState extends ConsumerState<ChronosNavigationShell>
    with WidgetsBindingObserver {
  int _selected = 0;
  bool _drawerOpen = false;
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  AvatarStyle _avatarStyle = AvatarStyle.defaults;

  static const _destinations = <(String, IconData)>[
    ('Exploration', Icons.explore_outlined),
    ('Journey', Icons.account_balance_outlined),
    ('Quest', Icons.auto_stories_outlined),
    ('Scarab ledger', Icons.monetization_on_outlined),
    ('Avatar', Icons.person_outline),
    ('Privacy', Icons.privacy_tip_outlined),
    ('Anubis judgment', Icons.gavel_outlined),
    ('Case files', Icons.folder_special_outlined),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appLifecycleState) {
    if (appLifecycleState == AppLifecycleState.resumed) {
      ref
          .read(presentationControllerProvider.notifier)
          .refreshBackgroundTrackingCapability();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(presentationControllerProvider);
    final controller = ref.read(presentationControllerProvider.notifier);
    return Scaffold(
      key: _scaffoldKey,
      onDrawerChanged: (value) => setState(() => _drawerOpen = value),
      drawer: _drawer(),
      body: SafeArea(
        child: DecoratedBox(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xff090a19), Color(0xff050611)])),
          child: Column(children: [
            _NileHeader(
              scarabs: state.snapshot.scarabBalance.value,
              drawerOpen: _drawerOpen,
              onOpenMenu: () => _scaffoldKey.currentState?.openDrawer(),
              onRefresh: controller.load,
            ),
            if (state.featureMessage case final message?)
              _FeatureMessage(message: message),
            Expanded(child: _screenFor(state, controller)),
            _BottomTabs(
                selected: _tabIndex,
                onSelected: (index) =>
                    setState(() => _selected = const [0, 2, 1, 4][index])),
          ]),
        ),
      ),
    );
  }

  Drawer _drawer() => Drawer(
        backgroundColor: const Color(0xff0d0c1d),
        child: SafeArea(
          child: Column(children: [
            const Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('THE NILE AWAITS',
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 19,
                            color: Color(0xfff1c75d))))),
            const Divider(),
            Expanded(
                child: ListView.builder(
              itemCount: _destinations.length,
              itemBuilder: (context, index) {
                final destination = _destinations[index];
                return Semantics(
                  label: destination.$1,
                  value: index == _selected ? 'Current screen' : 'Open screen',
                  selected: index == _selected,
                  button: true,
                  child: ListTile(
                    leading: Icon(destination.$2),
                    title: Text(destination.$1),
                    selected: index == _selected,
                    onTap: () {
                      setState(() => _selected = index);
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            )),
          ]),
        ),
      );

  int get _tabIndex => switch (_selected) { 2 => 1, 1 => 2, 4 => 3, _ => 0 };

  Widget _screenFor(
          PresentationState state, PresentationController controller) =>
      switch (_selected) {
        0 => ExplorationScreen(state: state, controller: controller),
        1 => JourneyScreen(state: state),
        2 => QuestScreen(state: state, controller: controller),
        3 => ScarabLedgerScreen(state: state, controller: controller),
        4 => AvatarScreen(
            avatarStyle: _avatarStyle,
            onStyleChanged: (style) => setState(() => _avatarStyle = style)),
        5 => PrivacyScreen(state: state, controller: controller),
        6 => AnubisJudgmentScreen(state: state),
        _ => CaseFileScreen(state: state, controller: controller),
      };
}

class _NileHeader extends StatelessWidget {
  const _NileHeader(
      {required this.scarabs,
      required this.drawerOpen,
      required this.onOpenMenu,
      required this.onRefresh});
  final num scarabs;
  final bool drawerOpen;
  final VoidCallback onOpenMenu;
  final VoidCallback onRefresh;
  @override
  Widget build(BuildContext context) => Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
            color: Color(0xff090917),
            border: Border(bottom: BorderSide(color: Color(0xff211c34)))),
        child: Row(children: [
          const Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('INITIATE OF THE NILE',
                    style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xfff1c75d))),
                SizedBox(height: 2),
                Text('Lv. 1 • Zoha M',
                    style: TextStyle(fontSize: 10, color: Color(0xffaaa4ae))),
              ])),
          _Pill(icon: Icons.monetization_on_outlined, value: '$scarabs'),
          const SizedBox(width: 7),
          const _Pill(icon: Icons.auto_awesome, value: '4', teal: true),
          AccessibleIconButton(
              label: 'Open navigation menu',
              stateDescription: drawerOpen
                  ? 'Navigation menu open'
                  : 'Navigation menu closed',
              icon: Icons.menu,
              onPressed: onOpenMenu),
        ]),
      );
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.value, this.teal = false});
  final IconData icon;
  final String value;
  final bool teal;
  @override
  Widget build(BuildContext context) => Container(
        height: 29,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
            color: teal ? const Color(0xff092e33) : const Color(0xff302411),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color:
                    teal ? const Color(0xff197b78) : const Color(0xff896a28))),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon,
              size: 14,
              color: teal ? const Color(0xff45e4ca) : const Color(0xffffcb43)),
          const SizedBox(width: 3),
          Text(value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))
        ]),
      );
}

class _BottomTabs extends StatelessWidget {
  const _BottomTabs({required this.selected, required this.onSelected});
  final int selected;
  final ValueChanged<int> onSelected;
  static const tabs = <(String, IconData)>[
    ('Map', Icons.explore_outlined),
    ('Quests', Icons.auto_awesome_outlined),
    ('Pantheon', Icons.account_balance_outlined),
    ('Avatar', Icons.person_outline)
  ];
  @override
  Widget build(BuildContext context) => Container(
        height: 72,
        decoration: const BoxDecoration(
            color: Color(0xff0a0a19),
            border: Border(top: BorderSide(color: Color(0xff211c34)))),
        child: Row(
            children: List.generate(tabs.length, (index) {
          final current = index == selected;
          return Expanded(
              child: Semantics(
            button: true,
            selected: current,
            label: tabs[index].$1,
            value: current ? 'Current tab' : 'Open tab',
            child: InkWell(
                onTap: () => onSelected(index),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 5),
                          decoration: BoxDecoration(
                              color: current
                                  ? const Color(0xff433318)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(16)),
                          child: Icon(tabs[index].$2,
                              size: 20,
                              color: current
                                  ? const Color(0xffffca43)
                                  : const Color(0xffc3bfb6))),
                      const SizedBox(height: 2),
                      Text(tabs[index].$1,
                          style: TextStyle(
                              fontSize: 10,
                              color: current
                                  ? const Color(0xffffca43)
                                  : const Color(0xffc3bfb6))),
                    ])),
          ));
        })),
      );
}

class _FeatureMessage extends StatelessWidget {
  const _FeatureMessage({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Semantics(
      liveRegion: true,
      label: 'Status message: $message',
      child: Container(
          width: double.infinity,
          color: const Color(0xff123534),
          padding: const EdgeInsets.all(10),
          child: Text(message, style: const TextStyle(fontSize: 12))));
}

class ExplorationScreen extends StatelessWidget {
  const ExplorationScreen(
      {super.key, required this.state, required this.controller});
  final PresentationState state;
  final PresentationController controller;
  @override
  Widget build(BuildContext context) {
    final active = state.snapshot.activeSession != null;
    final discovered =
        state.snapshot.trackingState?.discoveredTerritoryCells.length ?? 0;
    final mapDescription = '$discovered territory cells discovered. '
        '${state.snapshot.trackingState?.latestValidLocation == null ? 'Start exploration to show your location.' : 'Your current location is shown.'}';
    return _ScreenBody(
        title: 'SACRED MAP OF KEMET',
        subtitle:
            'Mapped $discovered mythic checkpoints around your GPS coordinates.',
        children: [
          _Panel(
              accent: const Color(0xff1ca99d),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.directions_walk,
                          color: Color(0xff46e4cd)),
                      const SizedBox(width: 8),
                      const Expanded(
                          child: Text('NILE MOVEMENT SERVICE',
                              style: TextStyle(fontWeight: FontWeight.w700))),
                      Text(active ? 'ACTIVE' : 'PAUSED',
                          style: TextStyle(
                              fontSize: 10,
                              color: active
                                  ? const Color(0xff46e4cd)
                                  : const Color(0xffaaa4ae)))
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      const Text('Distance: ',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const Text('0 m',
                          style: TextStyle(color: Color(0xffffc642))),
                      const Spacer(),
                      Text('Est. Steps: $discovered',
                          style: const TextStyle(color: Color(0xff46e4cd)))
                    ]),
                    const SizedBox(height: 12),
                    AccessibleActionButton(
                        label: active ? 'End exploration' : 'Start exploration',
                        stateDescription:
                            active ? 'Session active' : 'Session not active',
                        onPressed: active
                            ? controller.endSession
                            : controller.requestSessionStart,
                        leadingIcon: active ? Icons.stop : Icons.play_arrow,
                        teal: true),
                  ])),
          Semantics(
              label: 'Exploration map',
              value: mapDescription,
              image: true,
              child: _RealWorldMap(
                trackingState: state.snapshot.trackingState,
              )),
          const _MapLegend(),
          if (state.safetyReminderVisible)
            SafetyReminder(
                isStarting: state.isStartingSession,
                onCancel: controller.dismissSafetyReminder,
                onConfirm: controller.confirmSafetyAndStart),
          _SemanticState(
              label: 'Exploration session status',
              value: active ? 'Active' : 'Not active'),
          _SemanticState(label: 'Map state', value: mapDescription),
          const Text('Map text alternative'),
          Text(mapDescription),
          if (state.snapshot.consentRecord == null)
            const ConsentScreen()
          else ...[
            AccessibleActionButton(
                label: 'Request tracking permissions',
                stateDescription:
                    'Requests location permission after your saved consent decision',
                onPressed: controller.requestPermissions),
            BackgroundTrackingControl(
              capability: state.backgroundTrackingCapability,
              onEnable: controller.requestBackgroundTrackingPermission,
            ),
            if (active) ...[
              AccessibleActionButton(
                  label: 'Record steps',
                  stateDescription:
                      'Record a positive whole-number step count for this active session',
                  onPressed: () => _showStepDialog(context, controller)),
              AccessibleActionButton(
                  label: 'Sync Health Connect steps',
                  stateDescription:
                      'Player-started local sync of Health Connect steps for this active session only',
                  onPressed: controller.syncHealthSteps),
              AccessibleActionButton(
                  label: 'Record exercise',
                  stateDescription:
                      'Record a completed exercise duration for this active session',
                  onPressed: () => _showExerciseDialog(context, controller)),
            ],
          ],
          if (state.interruption case final interruption?)
            BackgroundInterruptionCard(
                interruption: interruption,
                onDismiss: controller.clearInterruption),
        ]);
  }
}

class ConsentScreen extends ConsumerWidget {
  const ConsentScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => _Panel(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Consent before tracking', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 7),
        const Text(
            'Sensitive data: precise location samples, player-recorded activities, and optional Health Connect step totals. Health Connect totals are used locally for player-started exploration progress, retained locally until deleted, and never sent to Firebase or Vertex.'),
        const Text(
            'Collection: only during a player-started exploration session.'),
        const Text('Retention: stored locally until you delete it.'),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          AccessibleActionButton(
              label: 'Keep data on this device',
              stateDescription: 'Saves a declined sharing preference',
              onPressed: () => ref
                  .read(presentationControllerProvider.notifier)
                  .chooseSharingDecision(SharingDecision.declined),
              compact: true),
          AccessibleActionButton(
              label: 'Allow sharing preference',
              stateDescription:
                  'Does not transmit data without a later confirmation',
              onPressed: () => ref
                  .read(presentationControllerProvider.notifier)
                  .chooseSharingDecision(SharingDecision.allowed),
              compact: true),
        ]),
      ]));
}

class SafetyReminder extends StatelessWidget {
  const SafetyReminder(
      {super.key,
      required this.isStarting,
      required this.onCancel,
      required this.onConfirm});
  final bool isStarting;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;
  @override
  Widget build(BuildContext context) => _Panel(
      accent: const Color(0xff806127),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Safety reminder', style: TextStyle(fontSize: 20)),
        const Text(
            'Prioritize your surroundings and comply with local laws before exploration begins.'),
        const SizedBox(height: 10),
        Wrap(spacing: 8, children: [
          AccessibleActionButton(
              label: 'Cancel start',
              stateDescription: 'Tracking will remain off',
              onPressed: isStarting ? null : onCancel,
              compact: true),
          AccessibleActionButton(
              label: 'I understand, start tracking',
              stateDescription: isStarting
                  ? 'Starting tracking'
                  : 'Safety reminder acknowledged',
              onPressed: isStarting ? null : onConfirm,
              compact: true)
        ])
      ]));
}

class BackgroundTrackingControl extends StatelessWidget {
  const BackgroundTrackingControl({
    super.key,
    required this.capability,
    required this.onEnable,
  });

  final TrackingCapability capability;
  final VoidCallback onEnable;

  @override
  Widget build(BuildContext context) {
    final available = capability.backgroundTrackingAvailable;
    final foregroundGranted = capability.locationPermissionGranted;
    final status = available
        ? 'Available. It can record location only during a player-started exploration session.'
        : foregroundGranted
            ? 'Off by default. Optional background tracking is unavailable until you allow it in Android.'
            : 'Unavailable until foreground location is allowed.';
    return _Panel(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Optional background tracking',
            style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        const Text(
            'This is separate from tracking consent and foreground location. It is active only while you start an exploration session.'),
        const SizedBox(height: 6),
        _SemanticState(label: 'Background tracking status', value: status),
        Text(status),
        if (!available)
          AccessibleActionButton(
            label: 'Enable optional background tracking',
            stateDescription: foregroundGranted
                ? 'Opens the Android background location opt-in'
                : 'Foreground location permission is required first',
            onPressed: foregroundGranted ? onEnable : null,
            compact: true,
          ),
      ]),
    );
  }
}

class BackgroundInterruptionCard extends StatelessWidget {
  const BackgroundInterruptionCard(
      {super.key, required this.interruption, required this.onDismiss});
  final BackgroundCapabilityInterruption interruption;
  final VoidCallback onDismiss;
  @override
  Widget build(BuildContext context) => _Panel(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Background tracking interruption'),
        const Text('Previously recorded progress is preserved.'),
        AccessibleActionButton(
            label: 'Dismiss interruption notice',
            stateDescription: 'Interruption notice visible',
            onPressed: onDismiss)
      ]));
}

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key, required this.state});
  final PresentationState state;
  @override
  Widget build(BuildContext context) {
    final journey = state.journey;
    final value = journey.isAvailable
        ? 'Stage ${journey.stageId}. Completed ${journey.completedProgress}. Remaining ${journey.remainingProgress}.'
        : 'Journey progress is unavailable.';
    return _ScreenBody(
        title: 'ASCENSION TO THE PANTHEON',
        subtitle: 'Current Rank: Initiate of the Nile (Lv. 1)',
        children: [
          const _PantheonHero(),
          const _Panel(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('Path to Pharaoh & Immortal Pantheon',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, color: Color(0xffe7bd5b))),
                SizedBox(height: 10),
                _Rank('Lv. 1: Initiate of the Nile', true),
                _Rank('Lv. 3: Scribe of the Nile', false),
                _Rank('Lv. 5: Medjay Guardian', false),
                _Rank('Lv. 7: High Priest of Kemet', false),
                _Rank('Lv. 9: Vizier of the Two Lands', false),
                _Rank('Lv. 15: Ascended to the Pantheon', false)
              ])),
          Text('GODLY FAVOR & DIVINE BUFFS',
              style: Theme.of(context).textTheme.headlineSmall),
          const _Panel(
            accent: Color(0xff806127),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Expanded(
                      child: Text('RA',
                          style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 22,
                              color: Color(0xfff0c559)))),
                  Text('10 Favor',
                      style: TextStyle(
                          color: Color(0xffe6b942),
                          fontWeight: FontWeight.w700)),
                ]),
                Text(
                    'Lord of the Solar Barque · Cardio, Running & Solar Endurance'),
                SizedBox(height: 9),
                LinearProgressIndicator(
                    value: .18,
                    minHeight: 6,
                    color: Color(0xffffc642),
                    backgroundColor: Color(0xff201c29)),
                SizedBox(height: 9),
                Text(
                    '🔒  Dawn Spark (50 Favor)\n     +10% XP for cardio quests'),
                SizedBox(height: 7),
                Text(
                    '🔒  Noon Radiance (150 Favor)\n     +20% Cardio XP & +15% Gold'),
              ],
            ),
          ),
          _SemanticState(label: 'Journey progress', value: value),
          const Text('Journey text alternative'),
          Text(value),
        ]);
  }
}

class _Rank extends StatelessWidget {
  const _Rank(this.text, this.unlocked);
  final String text;
  final bool unlocked;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        Icon(unlocked ? Icons.check_circle : Icons.lock_outline,
            size: 15,
            color:
                unlocked ? const Color(0xff46e4cd) : const Color(0xffaaa4ae)),
        const SizedBox(width: 8),
        Text(text,
            style: TextStyle(
                fontSize: 12,
                color: unlocked
                    ? const Color(0xffeee7d5)
                    : const Color(0xffbab5bc)))
      ]));
}

class QuestScreen extends StatelessWidget {
  const QuestScreen({super.key, required this.state, required this.controller});
  final PresentationState state;
  final PresentationController controller;
  @override
  Widget build(BuildContext context) {
    final quest = state.quest;
    return _ScreenBody(title: 'ACTIVE TRIALS & SIDE QUESTS', children: [
      _Panel(
          accent: const Color(0xff1ca99d),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [
              Icon(Icons.wb_sunny_outlined, color: Color(0xff46e4cd)),
              SizedBox(width: 8),
              Expanded(
                  child: Text('DAILY DEVOTIONAL · PATRON: ISIS',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xfff1c75d))))
            ]),
            const SizedBox(height: 8),
            const Text(
                'Channel a short personalized message and mindful exercise from Isis, tuned to your Balanced Path focus and completed quests.'),
            const SizedBox(height: 12),
            AccessibleActionButton(
                label: 'Request new quest',
                stateDescription:
                    'Requests a new story encounter using the current safe quest context',
                onPressed: controller.requestNewQuest,
                teal: true,
                leadingIcon: Icons.auto_awesome)
          ])),
      _TrialCard(
          patron: 'Anubis · Everyday Trial',
          stat: 'STRENGTH',
          title: quest.isFallback
              ? 'SCALES OF THE JACKAL'
              : quest.title.toUpperCase(),
          narrative: quest.isFallback
              ? 'Twelve measured trials before the Duat gates. Strength earned slowly never fades.'
              : quest.narrative,
          objective: quest.choices.isEmpty
              ? 'Temple Push-Ups or Wall Press: 12 reps'
              : quest.choices.first.objective,
          onBegin: quest.choices.isEmpty || quest.selectedChoiceId != null
              ? controller.requestNewQuest
              : () => controller.selectQuestChoice(quest.choices.first.id)),
      _TrialCard(
          patron: 'Isis · Everyday Trial',
          stat: 'MOBILITY',
          title: 'WINGS OF THE LOTUS',
          narrative:
              'Unfold your shoulders like lotus petals greeting the morning mist.',
          objective: 'Sun Reach & Hip Opener: 35 seconds',
          teal: true,
          onBegin: controller.requestNewQuest),
      _SemanticState(
          label: 'Quest outcome',
          value: quest.isFallback
              ? 'Fallback quest. ${quest.narrative}'
              : 'Quest available: ${quest.title}'),
      for (final choice in quest.choices.skip(1))
        AccessibleActionButton(
            label: 'Choose ${choice.label}',
            stateDescription:
                'Objective: ${choice.objective}. Reward: ${choice.reward} Scarabs.',
            onPressed: quest.selectedChoiceId == null
                ? () => controller.selectQuestChoice(choice.id)
                : null),
    ]);
  }
}

/// Renders accepted, player-safe case projections only. It never reads a
/// gateway, store, location sample, or raw case file.
class CaseFileScreen extends StatelessWidget {
  const CaseFileScreen({
    super.key,
    required this.state,
    required this.controller,
  });

  final PresentationState state;
  final PresentationController controller;

  @override
  Widget build(BuildContext context) {
    final caseState = state.mysteryCase;
    final offer = caseState.offer.caseSummary;
    final activeCase = caseState.activeCase;
    return _ScreenBody(title: 'ANUBIS CASE FILES', children: [
      _Panel(
        accent: const Color(0xff806127),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('CASE DESK',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: Color(0xfff1c75d))),
          const SizedBox(height: 6),
          const Text(
              'Request an accepted case file. An active investigation is never replaced.'),
          const SizedBox(height: 10),
          AccessibleActionButton(
            label: 'Request case file',
            stateDescription: activeCase == null
                ? 'Requests an accepted mystery case offer'
                : 'An active case remains open while a new offer is requested',
            onPressed: controller.requestMysteryCase,
            teal: true,
            leadingIcon: Icons.folder_open,
          ),
        ]),
      ),
      if (offer != null && activeCase == null)
        _CaseOfferCard(summary: offer, onStart: controller.startMysteryCase),
      if (offer == null && activeCase == null)
        const _Panel(
          child: Text(
              'No case file is ready. Request a case file to begin an Anubis investigation.'),
        ),
      if (activeCase != null)
        _ActiveCaseFile(
          activeCase: activeCase,
          abandonmentConfirmationVisible:
              state.mysteryCaseAbandonmentConfirmationVisible,
          onInvestigate: controller.investigateMysteryCaseStep,
          onChooseTheory: controller.selectMysteryCaseTheory,
          onRequestAbandonment: controller.requestMysteryCaseAbandonment,
          onDismissAbandonment: controller.dismissMysteryCaseAbandonment,
          onConfirmAbandonment: controller.confirmMysteryCaseAbandonment,
        ),
      _CaseArchive(
        archive: state.mysteryCaseArchive,
        onOpenArchive: controller.loadMysteryCaseArchive,
      ),
    ]);
  }
}

class _CaseOfferCard extends StatelessWidget {
  const _CaseOfferCard({required this.summary, required this.onStart});

  final MysteryCaseSummaryPresentation summary;
  final ValueChanged<String> onStart;

  @override
  Widget build(BuildContext context) => _Panel(
        accent: const Color(0xff1ca99d),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('OFFERED CASE FILE',
              style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 7),
          _CaseSummary(summary: summary),
          const SizedBox(height: 10),
          AccessibleActionButton(
            label: 'Start case ${summary.caseId}',
            stateDescription: 'Starts this offered case investigation',
            onPressed: () => onStart(summary.caseId),
            leadingIcon: Icons.play_arrow,
          ),
        ]),
      );
}

class _ActiveCaseFile extends StatelessWidget {
  const _ActiveCaseFile({
    required this.activeCase,
    required this.abandonmentConfirmationVisible,
    required this.onInvestigate,
    required this.onChooseTheory,
    required this.onRequestAbandonment,
    required this.onDismissAbandonment,
    required this.onConfirmAbandonment,
  });

  final ActiveMysteryCasePresentation activeCase;
  final bool abandonmentConfirmationVisible;
  final ValueChanged<String> onInvestigate;
  final ValueChanged<String> onChooseTheory;
  final VoidCallback onRequestAbandonment;
  final VoidCallback onDismissAbandonment;
  final VoidCallback onConfirmAbandonment;

  @override
  Widget build(BuildContext context) {
    final theoriesAvailable = activeCase.theoryChoices.isNotEmpty;
    return _Panel(
      accent: const Color(0xff5c4a9c),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('ACTIVE INVESTIGATION',
            style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 7),
        _CaseSummary(summary: activeCase.caseSummary),
        const SizedBox(height: 10),
        Text('Case XP: ${activeCase.caseProgressXp.value}',
            style: const TextStyle(
                fontWeight: FontWeight.w700, color: Color(0xffffc642))),
        const SizedBox(height: 12),
        const Text('ORDERED CLUES',
            style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 5),
        if (activeCase.clues.isEmpty)
          const Text('No clues are available for this investigation.')
        else
          for (final clue in activeCase.clues)
            _CaseClue(
              clue: clue,
              onInvestigate: onInvestigate,
            ),
        if (!theoriesAvailable) ...[
          const SizedBox(height: 10),
          const Text(
              'Recover every required evidence item before theory choices are revealed.'),
        ] else ...[
          const SizedBox(height: 12),
          const Text('THEORIES', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          for (final theory in activeCase.theoryChoices)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: AccessibleActionButton(
                label: 'Select theory ${theory.label}',
                stateDescription:
                    'All evidence is recorded. Select this theory to resolve the case.',
                onPressed: () => onChooseTheory(theory.id),
                compact: true,
              ),
            ),
        ],
        const SizedBox(height: 7),
        AccessibleActionButton(
          label: 'Abandon case ${activeCase.caseSummary.caseId}',
          stateDescription:
              'Requires confirmation. No resolution or completion reward will be granted.',
          onPressed: onRequestAbandonment,
          compact: true,
        ),
        if (abandonmentConfirmationVisible) ...[
          const SizedBox(height: 12),
          _CaseAbandonmentConfirmation(
            caseId: activeCase.caseSummary.caseId,
            onCancel: onDismissAbandonment,
            onConfirm: onConfirmAbandonment,
          ),
        ],
      ]),
    );
  }
}

class _CaseSummary extends StatelessWidget {
  const _CaseSummary({required this.summary});

  final MysteryCaseSummaryPresentation summary;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Case ${summary.caseId}',
              style: Theme.of(context).textTheme.titleMedium),
          Text('Source: ${_caseSourceLabel(summary.source)}'),
          Text('Duration: ${summary.durationMinutes} minutes'),
          Text(
              'Category: ${summary.category.value} · Difficulty: ${summary.difficulty.value}'),
        ],
      );
}

class _CaseClue extends StatelessWidget {
  const _CaseClue({required this.clue, required this.onInvestigate});

  final MysteryCaseCluePresentation clue;
  final ValueChanged<String> onInvestigate;

  @override
  Widget build(BuildContext context) {
    final status = switch (clue.availability) {
      CaseStepAvailability.unavailable =>
        'Unavailable. Continue safe exploration before investigating.',
      CaseStepAvailability.available => 'Available to investigate.',
      CaseStepAvailability.completed => 'Completed.',
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: const Color(0xff121123),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Clue ${clue.ordinal}: $status'),
          const SizedBox(height: 4),
          Text('Instruction: ${clue.instruction}'),
          if (clue.evidence case final evidence?) ...[
            const SizedBox(height: 4),
            Text('Evidence: ${evidence.fact}'),
          ],
          if (clue.availability == CaseStepAvailability.available) ...[
            const SizedBox(height: 8),
            AccessibleActionButton(
              label: 'Investigate clue ${clue.ordinal}',
              stateDescription: '$status ${clue.instruction}',
              onPressed: () => onInvestigate(clue.stepId),
              compact: true,
              leadingIcon: Icons.search,
            ),
          ],
        ]),
      ),
    );
  }
}

class _CaseAbandonmentConfirmation extends StatelessWidget {
  const _CaseAbandonmentConfirmation({
    required this.caseId,
    required this.onCancel,
    required this.onConfirm,
  });

  final String caseId;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xff2b1719),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xff9d5055)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Abandon case $caseId?',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text(
              'No final resolution or completion reward will be granted.'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            AccessibleActionButton(
              label: 'Keep case $caseId',
              stateDescription: 'Keeps the active investigation open',
              onPressed: onCancel,
              compact: true,
            ),
            AccessibleActionButton(
              label: 'Confirm abandon case $caseId',
              stateDescription:
                  'Closes this case with no resolution and no completion reward',
              onPressed: onConfirm,
              compact: true,
            ),
          ]),
        ]),
      );
}

class _CaseArchive extends StatelessWidget {
  const _CaseArchive({required this.archive, required this.onOpenArchive});

  final MysteryCaseArchivePresentation archive;
  final VoidCallback onOpenArchive;

  @override
  Widget build(BuildContext context) => _Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('RESOLVED CASE ARCHIVE',
              style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          AccessibleActionButton(
            label: 'Open case archive',
            stateDescription: 'Loads resolved case files from this device',
            onPressed: onOpenArchive,
            compact: true,
          ),
          const SizedBox(height: 10),
          if (archive.caseFiles.isEmpty)
            const Text('No resolved case files are recorded.')
          else
            for (final item in archive.caseFiles) _ArchivedCaseFile(item: item),
        ]),
      );
}

class _ArchivedCaseFile extends StatelessWidget {
  const _ArchivedCaseFile({required this.item});

  final MysteryCaseArchiveItemPresentation item;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xff121123),
            borderRadius: BorderRadius.circular(10),
          ),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _CaseSummary(summary: item.caseSummary),
            const SizedBox(height: 7),
            Text('Final resolution: ${item.finalResolution.text}'),
            const SizedBox(height: 7),
            Text('Case XP: ${item.caseProgressXp.value}',
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Color(0xffffc642))),
            const SizedBox(height: 4),
            if (item.recordedScarabRewards.isEmpty)
              const Text('Recorded Scarab rewards: none')
            else
              Text(
                  'Recorded Scarab rewards: ${item.recordedScarabRewards.join(', ')} Scarabs'),
          ]),
        ),
      );
}

String _caseSourceLabel(CaseSource source) => switch (source) {
      CaseSource.anubisLostSoulInvestigation =>
        'Anubis · Lost soul investigation',
      CaseSource.thothKnowledgeMystery => 'Thoth · Knowledge mystery',
      CaseSource.raOrderExplorationGame => 'Ra · Order exploration',
      CaseSource.setChaosMisdirectionCase => 'Set · Chaos misdirection',
    };

class _TrialCard extends StatelessWidget {
  const _TrialCard(
      {required this.patron,
      required this.stat,
      required this.title,
      required this.narrative,
      required this.objective,
      required this.onBegin,
      this.teal = false});
  final String patron;
  final String stat;
  final String title;
  final String narrative;
  final String objective;
  final VoidCallback onBegin;
  final bool teal;
  @override
  Widget build(BuildContext context) => _Panel(
      accent: teal ? const Color(0xff1ca99d) : const Color(0xff5c4a9c),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                  color:
                      teal ? const Color(0xff123534) : const Color(0xff29204b),
                  borderRadius: BorderRadius.circular(9)),
              child: Text(patron,
                  style: TextStyle(
                      fontSize: 10,
                      color: teal
                          ? const Color(0xff55ded1)
                          : const Color(0xffc2b0ff)))),
          const Spacer(),
          Text(stat,
              style: TextStyle(
                  fontSize: 10,
                  color:
                      teal ? const Color(0xff46e4cd) : const Color(0xffb7a0ff)))
        ]),
        const SizedBox(height: 11),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 5),
        Text('“$narrative”', style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 11),
        Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color(0xff121123),
                borderRadius: BorderRadius.circular(9)),
            child: Text(objective,
                style: TextStyle(
                    color: teal
                        ? const Color(0xff46e4cd)
                        : const Color(0xffa993fb)))),
        const SizedBox(height: 10),
        Row(children: [
          const Expanded(
              child: Text('+70 XP · +40G · +1 Scarab',
                  style: TextStyle(fontSize: 11, color: Color(0xffd2a644)))),
          AccessibleActionButton(
              label: 'Begin $title',
              stateDescription: 'Begin $title',
              onPressed: onBegin,
              compact: true,
              leadingIcon: Icons.play_arrow)
        ])
      ]));
}

class ScarabLedgerScreen extends StatelessWidget {
  const ScarabLedgerScreen(
      {super.key, required this.state, required this.controller});
  final PresentationState state;
  final PresentationController controller;
  static const catalog = [
    RewardCatalogItem(id: 'river-map', name: 'River map', price: 25),
    RewardCatalogItem(id: 'solar-charm', name: 'Solar charm', price: 50)
  ];
  @override
  Widget build(BuildContext context) =>
      _ScreenBody(title: 'Scarab ledger', children: [
        _Panel(
            child: Text(
                'Scarab balance: ${state.snapshot.scarabBalance.value} Scarabs. ${state.snapshot.transactions.length} transactions.')),
        const Text('Reward catalog'),
        for (final item in catalog)
          AccessibleActionButton(
              label: 'Buy ${item.name} for ${item.price} Scarabs',
              stateDescription: 'Requires confirmation before spending Scarabs',
              onPressed: () => _showPurchaseDialog(context, controller, item)),
        AccessibleActionButton(
            label: 'Offer a Scarab tithe',
            stateDescription: 'Requires confirmation before spending Scarabs',
            onPressed: () => _showTitheDialog(context, controller)),
      ]);
}

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen(
      {super.key, required this.state, required this.controller});
  final PresentationState state;
  final PresentationController controller;
  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  final Set<SensitiveDataRecordReference> selected = {};
  @override
  Widget build(BuildContext context) {
    final records = widget.state.sensitiveRecords;
    selected.removeWhere(
        (item) => !records.any((record) => record.reference == item));
    return _ScreenBody(title: 'Privacy controls', children: [
      _SemanticState(
          label: 'Sensitive data storage',
          value: widget.state.isLocalOnly
              ? 'Local-only. Sensitive data remains on this device.'
              : 'Sharing preference saved.'),
      AccessibleActionButton(
          label: 'Keep data local',
          stateDescription: 'Local-only preference',
          onPressed: () => widget.controller
              .chooseSharingDecision(SharingDecision.declined)),
      AccessibleActionButton(
          label: 'Load stored sensitive data',
          stateDescription:
              'Lists local records so you can select exact records',
          onPressed: widget.controller.loadSensitiveRecords),
      for (final record in records)
        CheckboxListTile(
            value: selected.contains(record.reference),
            onChanged: (checked) => setState(() {
                  if (checked ?? false) {
                    selected.add(record.reference);
                  } else {
                    selected.remove(record.reference);
                  }
                }),
            title: Text(_recordLabel(record.reference)),
            subtitle: Text('Local record ${record.reference.id}')),
      if (records.isNotEmpty)
        AccessibleActionButton(
            label: 'Share selected data',
            stateDescription:
                '${selected.length} exact local records selected. Confirmation is required.',
            onPressed: selected.isEmpty
                ? null
                : () => _showShareDialog(context, widget.controller, selected)),
      if (records.isNotEmpty)
        AccessibleActionButton(
            label: 'Delete selected data',
            stateDescription:
                '${selected.length} exact local records selected. Confirmation is required.',
            onPressed: selected.isEmpty
                ? null
                : () =>
                    _showDeleteDialog(context, widget.controller, selected)),
    ]);
  }
}

String _recordLabel(SensitiveDataRecordReference reference) =>
    switch (reference.category) {
      SensitiveDataCategory.preciseLocationSamples => 'Precise location sample',
      SensitiveDataCategory.activityReadings => 'Activity reading',
      SensitiveDataCategory.directIdentityData => 'Direct identity data'
    };

class AnubisJudgmentScreen extends StatelessWidget {
  const AnubisJudgmentScreen({super.key, required this.state});
  final PresentationState state;
  @override
  Widget build(BuildContext context) {
    final judgment = state.judgment.latestJudgment;
    final value = judgment == null
        ? 'No Anubis judgment has been issued. ${state.judgment.heartWeightCount} heart weights are pending.'
        : 'Anubis judgment issued for ${judgment.triggerDates.map((date) => date.toLocal().toString().split(' ').first).join(', ')}.';
    final card = _Panel(
        key: ValueKey(judgment?.id ?? 'no-judgment'),
        child: Column(children: [
          const PixelCharacter(
              kind: PixelCharacterKind.anubis,
              size: 96,
              label: 'Anubis weighs the heart'),
          const Text('THE WEIGHING OF THE HEART'),
          _SemanticState(label: 'Anubis judgment state', value: value)
        ]));
    const motion = MotionPolicy();
    return _ScreenBody(title: 'Anubis judgment', children: [
      motion.reducesMotion(context)
          ? card
          : AnimatedSwitcher(
              duration: motion.durationFor(context), child: card),
      const Text('Anubis judgment text alternative'),
      Text(value)
    ]);
  }
}

class AvatarScreen extends StatefulWidget {
  const AvatarScreen({
    super.key,
    required this.avatarStyle,
    required this.onStyleChanged,
  });

  final AvatarStyle avatarStyle;
  final ValueChanged<AvatarStyle> onStyleChanged;

  @override
  State<AvatarScreen> createState() => _AvatarScreenState();
}

class _AvatarScreenState extends State<AvatarScreen> {
  AvatarView _view = AvatarView.front;

  String get _angle => switch (_view) {
        AvatarView.front => '0 degrees',
        AvatarView.threeQuarter => '25 degrees',
        AvatarView.side => '90 degrees',
        AvatarView.back => '180 degrees',
      };

  void _selectView(AvatarView view) => setState(() => _view = view);

  void _cycleView(int direction) {
    const views = AvatarView.values;
    final index = (_view.index + direction) % views.length;
    _selectView(views[index < 0 ? index + views.length : index]);
  }

  @override
  Widget build(BuildContext context) => _ScreenBody(
        title: 'ZOHA M',
        subtitle: 'Sworn to Isis / Tyet Knot',
        children: [
          _Panel(
            accent: const Color(0xff9f8745),
            child: Column(
              children: [
                GestureDetector(
                  onHorizontalDragEnd: (details) {
                    final velocity = details.primaryVelocity ?? 0;
                    if (velocity.abs() >= 120) {
                      _cycleView(velocity < 0 ? 1 : -1);
                    }
                  },
                  child: Container(
                    height: 235,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff060a14),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xff665638)),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 12,
                          top: 12,
                          child: Text(
                            'View: ${_view.label} / $_angle',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xffe6c25c),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 2,
                          top: 2,
                          child: IconButton(
                            tooltip: 'Reset avatar view to front',
                            onPressed: () => _selectView(AvatarView.front),
                            icon: const Icon(Icons.refresh,
                                color: Color(0xff46e4cd)),
                          ),
                        ),
                        Center(
                          child: PixelCharacter(
                            kind: PixelCharacterKind.avatar,
                            avatarStyle: widget.avatarStyle,
                            avatarView: _view,
                            size: 172,
                            label:
                                'Your customized explorer avatar, ${_view.label} view',
                          ),
                        ),
                        const Positioned(
                          bottom: 12,
                          left: 0,
                          right: 0,
                          child: Text(
                            'Swipe horizontally or choose a view below',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xffaaa4ae),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final view in AvatarView.values)
                      Expanded(
                        child: _ViewTab(
                          view.label,
                          selected: _view == view,
                          onSelected: () => _selectView(view),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            'Equipment & Accessories',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Text(
            'Tap a slot to customize or toggle off',
            style: TextStyle(fontSize: 11, color: Color(0xffaaa4ae)),
          ),
          _AvatarOptions<AvatarRobe>(
            title: 'Robe',
            value: widget.avatarStyle.robe,
            labels: const {
              AvatarRobe.lapis: 'Lapis',
              AvatarRobe.linen: 'Linen',
              AvatarRobe.papyrus: 'Papyrus',
            },
            onSelected: (value) => widget.onStyleChanged(
              widget.avatarStyle.copyWith(robe: value),
            ),
          ),
          _AvatarOptions<AvatarHeaddress>(
            title: 'Headdress',
            value: widget.avatarStyle.headdress,
            labels: const {
              AvatarHeaddress.nemesh: 'Linen Nemes',
              AvatarHeaddress.circlet: 'Golden Circlet',
              AvatarHeaddress.bare: 'No Headdress',
            },
            onSelected: (value) => widget.onStyleChanged(
              widget.avatarStyle.copyWith(headdress: value),
            ),
          ),
          _AvatarOptions<AvatarSkin>(
            title: 'Complexion',
            value: widget.avatarStyle.skin,
            labels: const {
              AvatarSkin.warm: 'Warm',
              AvatarSkin.sunlit: 'Sunlit',
              AvatarSkin.deep: 'Deep',
            },
            onSelected: (value) => widget.onStyleChanged(
              widget.avatarStyle.copyWith(skin: value),
            ),
          ),
        ],
      );
}

class _ViewTab extends StatelessWidget {
  const _ViewTab(
    this.label, {
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        label: '$label avatar view',
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onSelected,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xff433318)
                    : const Color(0xff121123),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected
                      ? const Color(0xffb58b32)
                      : const Color(0xff302945),
                ),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: selected
                      ? const Color(0xfff0c75b)
                      : const Color(0xffb5b0b9),
                ),
              ),
            ),
          ),
        ),
      );
}

class _AvatarOptions<T> extends StatelessWidget {
  const _AvatarOptions(
      {required this.title,
      required this.value,
      required this.labels,
      required this.onSelected});
  final String title;
  final T value;
  final Map<T, String> labels;
  final ValueChanged<T> onSelected;
  @override
  Widget build(BuildContext context) => _Panel(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
            spacing: 8,
            runSpacing: 8,
            children: labels.entries
                .map((entry) => _Choice(
                    label: entry.value,
                    group: title,
                    selected: entry.key == value,
                    onSelected: () => onSelected(entry.key)))
                .toList())
      ]));
}

class _Choice extends StatelessWidget {
  const _Choice(
      {required this.label,
      required this.group,
      required this.selected,
      required this.onSelected});
  final String label;
  final String group;
  final bool selected;
  final VoidCallback onSelected;
  @override
  Widget build(BuildContext context) => Semantics(
      container: true,
      button: true,
      selected: selected,
      label: '$group: $label',
      value: selected ? 'Selected' : 'Not selected',
      excludeSemantics: true,
      child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: ChoiceChip(
              label: Text(label),
              selected: selected,
              onSelected: (_) => onSelected())));
}

class _ScreenBody extends StatelessWidget {
  const _ScreenBody(
      {required this.title, required this.children, this.subtitle});
  final String title;
  final String? subtitle;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.fromLTRB(16, 17, 16, 20), children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        if (subtitle != null) ...[
          const SizedBox(height: 3),
          Text(subtitle!,
              style: const TextStyle(fontSize: 12, color: Color(0xffaaa4ae)))
        ],
        const SizedBox(height: 14),
        ...children.expand((child) => [child, const SizedBox(height: 12)])
      ]);
}

class _Panel extends StatelessWidget {
  const _Panel(
      {super.key, required this.child, this.accent = const Color(0xff403555)});
  final Widget child;
  final Color accent;
  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
          color: const Color(0xff0d0c1d),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: accent)),
      child: child);
}

class _SemanticState extends StatelessWidget {
  const _SemanticState({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Semantics(
      container: true,
      label: label,
      value: value,
      readOnly: true,
      child: Text('$label: $value'));
}

class _MapLegend extends StatelessWidget {
  const _MapLegend();

  @override
  Widget build(BuildContext context) => const Wrap(
        spacing: 12,
        runSpacing: 6,
        children: [
          _MapLegendItem(
            color: Color(0xff46e4cd),
            label: 'Your location',
          ),
          _MapLegendItem(
            color: Color(0x553e8ee8),
            label: 'Discovered territory',
          ),
        ],
      );
}

class _MapLegendItem extends StatelessWidget {
  const _MapLegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 11,
            height: 11,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 11)),
        ],
      );
}

class _RealWorldMap extends StatefulWidget {
  const _RealWorldMap({required this.trackingState});

  final TrackingStateSnapshot? trackingState;

  @override
  State<_RealWorldMap> createState() => _RealWorldMapState();
}

class _RealWorldMapState extends State<_RealWorldMap> {
  static const _fallbackPosition = LatLng(26.8206, 30.8025);
  final _mapController = MapController();
  bool _showTerritories = true;

  LatLng get _playerPosition {
    final location = widget.trackingState?.latestValidLocation;
    if (location == null) return _fallbackPosition;
    return LatLng(location.latitude, location.longitude);
  }

  @override
  void didUpdateWidget(covariant _RealWorldMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.trackingState?.latestValidLocation;
    final current = widget.trackingState?.latestValidLocation;
    if (current == null ||
        (previous?.latitude == current.latitude &&
            previous?.longitude == current.longitude)) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _mapController.move(_playerPosition, 16);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentLocation = widget.trackingState?.latestValidLocation;
    final territoryCenters = widget.trackingState?.discoveredTerritoryCells
            .map(_territoryCenter)
            .whereType<LatLng>()
            .toList() ??
        const <LatLng>[];
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 245,
        child: Stack(
          children: [
            if (_isWidgetTest)
              const ColoredBox(color: Color(0xff162944))
            else
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _playerPosition,
                  initialZoom: currentLocation == null ? 5 : 16,
                  minZoom: 3,
                  maxZoom: 19,
                ),
                children: [
                  TileLayer(
                    urlTemplate: productionMapTileSource.urlTemplate,
                    userAgentPackageName:
                        productionMapTileSource.userAgentPackageName,
                    tileDisplay: const TileDisplay.instantaneous(),
                  ),
                  if (_showTerritories)
                    CircleLayer(
                      circles: [
                        for (final center in territoryCenters)
                          CircleMarker(
                            point: center,
                            radius: 500,
                            useRadiusInMeter: true,
                            color: const Color(0x553e8ee8),
                            borderColor: const Color(0xff46e4cd),
                            borderStrokeWidth: 1.5,
                          ),
                      ],
                    ),
                  if (currentLocation != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: _playerPosition,
                          width: 42,
                          height: 42,
                          child: const Icon(
                            Icons.person_pin_circle,
                            color: Color(0xff46e4cd),
                            size: 42,
                            semanticLabel: 'Your current location',
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            Positioned(
              top: 8,
              right: 8,
              child: Material(
                color: const Color(0xdd0d0c1d),
                borderRadius: BorderRadius.circular(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Zoom in',
                      onPressed: () => _mapController.move(
                        _mapController.camera.center,
                        _mapController.camera.zoom + 1,
                      ),
                      icon: const Icon(Icons.add),
                    ),
                    IconButton(
                      tooltip: 'Zoom out',
                      onPressed: () => _mapController.move(
                        _mapController.camera.center,
                        _mapController.camera.zoom - 1,
                      ),
                      icon: const Icon(Icons.remove),
                    ),
                    IconButton(
                      tooltip: currentLocation == null
                          ? 'No current location yet'
                          : 'Center on my location',
                      onPressed: currentLocation == null
                          ? null
                          : () => _mapController.move(_playerPosition, 16),
                      icon: const Icon(Icons.my_location),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 8,
              bottom: 8,
              child: Material(
                color: const Color(0xdd0d0c1d),
                borderRadius: BorderRadius.circular(10),
                child: FilterChip(
                  label: const Text('Territories'),
                  selected: _showTerritories,
                  onSelected: (value) =>
                      setState(() => _showTerritories = value),
                ),
              ),
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Color(0xcc0d0c1d),
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                  child: Text(
                    productionMapTileSource.attribution,
                    style: TextStyle(fontSize: 9),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

LatLng? _territoryCenter(String cellId) {
  final parts = cellId.split(':');
  if (parts.length != 3 || parts.first != 'territory') return null;
  final x = int.tryParse(parts[1]);
  final y = int.tryParse(parts[2]);
  if (x == null || y == null) return null;
  const earthRadiusMeters = 6378137.0;
  const pi = 3.141592653589793;
  final longitude = ((x + .5) * 1000 / earthRadiusMeters) * 180 / pi;
  final latitudeRadians =
      2 * (pi / 4 - math.atan(math.exp(-(y + .5) * 1000 / earthRadiusMeters)));
  final latitude = latitudeRadians * 180 / pi;
  if (latitude.abs() > 85.05112878 || longitude.abs() > 180) return null;
  return LatLng(latitude, longitude);
}

bool get _isWidgetTest {
  var running = false;
  assert(() {
    running = WidgetsBinding.instance.runtimeType
        .toString()
        .contains('TestWidgetsFlutterBinding');
    return true;
  }());
  return running;
}

class _PantheonHero extends StatelessWidget {
  const _PantheonHero();
  @override
  Widget build(BuildContext context) => ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
          height: 135,
          child: CustomPaint(
              painter: _PantheonPainter(),
              child: const Align(
                  alignment: Alignment(-.72, .65),
                  child: Text('ASCENSION TO THE PANTHEON',
                      style: TextStyle(
                          fontFamily: 'serif',
                          color: Color(0xfff2c65c),
                          fontSize: 16,
                          fontWeight: FontWeight.w700))))));
}

class _PantheonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = const LinearGradient(
                  colors: [Color(0xff071328), Color(0xff35271f)])
              .createShader(Offset.zero & size));
    final column = Paint()..color = const Color(0xff62523e);
    for (final x in [10.0, 48.0, size.width - 66, size.width - 28]) {
      canvas.drawRect(Rect.fromLTWH(x, 18, 17, 115), column);
      canvas.drawRect(Rect.fromLTWH(x - 4, 14, 25, 9),
          Paint()..color = const Color(0xffb19056));
    }
  }

  @override
  bool shouldRepaint(covariant _PantheonPainter oldDelegate) => false;
}

class AccessibleActionButton extends StatelessWidget {
  const AccessibleActionButton(
      {super.key,
      required this.label,
      required this.stateDescription,
      required this.onPressed,
      this.leadingIcon,
      this.teal = false,
      this.compact = false});
  final String label;
  final String stateDescription;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final bool teal;
  final bool compact;
  @override
  Widget build(BuildContext context) => Semantics(
      container: true,
      button: true,
      enabled: onPressed != null,
      label: label,
      value: stateDescription,
      excludeSemantics: true,
      child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: FilledButton.icon(
              style: FilledButton.styleFrom(
                  minimumSize: const Size(44, 44),
                  backgroundColor:
                      teal ? const Color(0xff43ddbf) : const Color(0xffffc642),
                  foregroundColor: const Color(0xff10100f),
                  padding: compact
                      ? const EdgeInsets.symmetric(horizontal: 13)
                      : null),
              onPressed: onPressed,
              icon: leadingIcon == null
                  ? const SizedBox.shrink()
                  : Icon(leadingIcon, size: 18),
              label: Text(label, textAlign: TextAlign.center))));
}

class AccessibleIconButton extends StatelessWidget {
  const AccessibleIconButton(
      {super.key,
      required this.label,
      required this.stateDescription,
      required this.icon,
      required this.onPressed});
  final String label;
  final String stateDescription;
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => Semantics(
      container: true,
      button: true,
      label: label,
      value: stateDescription,
      excludeSemantics: true,
      child: SizedBox(
          width: 44,
          height: 44,
          child: IconButton(
              tooltip: label, icon: Icon(icon), onPressed: onPressed)));
}

class AccessibleDialogActionButton extends StatelessWidget {
  const AccessibleDialogActionButton(
      {super.key,
      required this.label,
      required this.stateDescription,
      required this.onPressed,
      this.isPrimary = true});
  final String label;
  final String stateDescription;
  final VoidCallback onPressed;
  final bool isPrimary;
  @override
  Widget build(BuildContext context) => Semantics(
      container: true,
      button: true,
      label: label,
      value: stateDescription,
      excludeSemantics: true,
      child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: isPrimary
              ? FilledButton(onPressed: onPressed, child: Text(label))
              : TextButton(onPressed: onPressed, child: Text(label))));
}

Future<void> _showStepDialog(
    BuildContext context, PresentationController controller) async {
  final steps = TextEditingController();
  await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
              title: const Text('Record steps'),
              content: TextField(
                  controller: steps,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: 'Positive whole-number steps')),
              actions: [
                AccessibleDialogActionButton(
                    label: 'Cancel',
                    stateDescription: 'Close step recording without saving',
                    onPressed: () => Navigator.pop(dialogContext)),
                AccessibleDialogActionButton(
                    label: 'Record',
                    stateDescription: 'Save the entered step count',
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      controller
                          .recordSteps(int.tryParse(steps.text.trim()) ?? 0);
                    })
              ]));
  steps.dispose();
}

Future<void> _showExerciseDialog(
    BuildContext context, PresentationController controller) async {
  final minutes = TextEditingController();
  final route = DialogRoute<int>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Record exercise'),
      content: TextField(
        controller: minutes,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'Completed minutes'),
      ),
      actions: [
        AccessibleDialogActionButton(
          label: 'Cancel',
          stateDescription: 'Close exercise recording without saving',
          onPressed: () => Navigator.pop(dialogContext),
        ),
        AccessibleDialogActionButton(
          label: 'Record',
          stateDescription: 'Save the entered completed exercise minutes',
          onPressed: () => Navigator.pop(
            dialogContext,
            int.tryParse(minutes.text.trim()),
          ),
        ),
      ],
    ),
  );
  final value = await Navigator.of(context, rootNavigator: true).push(route);
  await route.completed;
  minutes.dispose();
  if (value != null && context.mounted) {
    await controller.recordExercise(Duration(minutes: value));
  }
}

Future<void> _showPurchaseDialog(BuildContext context,
        PresentationController controller, RewardCatalogItem item) =>
    showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
                title: const Text('Confirm purchase'),
                content: Text('Buy ${item.name} for ${item.price} Scarabs?'),
                actions: [
                  AccessibleDialogActionButton(
                      label: 'Cancel',
                      stateDescription:
                          'Close purchase confirmation without spending Scarabs',
                      onPressed: () => Navigator.pop(dialogContext)),
                  AccessibleDialogActionButton(
                      label: 'Confirm purchase',
                      stateDescription:
                          'Confirm spending ${item.price} Scarabs',
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        controller.purchase(item);
                      })
                ]));
Future<void> _showTitheDialog(
    BuildContext context, PresentationController controller) async {
  final amount = TextEditingController();
  await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
              title: const Text('Confirm Scarab tithe'),
              content: TextField(
                  controller: amount,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Whole Scarab amount')),
              actions: [
                AccessibleDialogActionButton(
                    label: 'Cancel',
                    stateDescription:
                        'Close tithe confirmation without spending Scarabs',
                    onPressed: () => Navigator.pop(dialogContext)),
                AccessibleDialogActionButton(
                    label: 'Confirm tithe',
                    stateDescription: 'Confirm the entered Scarab tithe',
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      final value = int.tryParse(amount.text.trim());
                      if (value != null) controller.tithe(value);
                    })
              ]));
  amount.dispose();
}

Future<void> _showShareDialog(
    BuildContext context,
    PresentationController controller,
    Set<SensitiveDataRecordReference> selected) async {
  final recipient = TextEditingController();
  final purpose = TextEditingController();
  final categories = selected.map((item) => item.category).toSet();
  await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
              title: const Text('Confirm data sharing'),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Share ${selected.length} selected records.'),
                TextField(
                    controller: recipient,
                    decoration: const InputDecoration(labelText: 'Recipient')),
                TextField(
                    controller: purpose,
                    decoration: const InputDecoration(labelText: 'Purpose'))
              ]),
              actions: [
                AccessibleDialogActionButton(
                    label: 'Cancel',
                    stateDescription:
                        'Close sharing confirmation without transmitting data',
                    onPressed: () => Navigator.pop(dialogContext)),
                AccessibleDialogActionButton(
                    label: 'Confirm share',
                    stateDescription:
                        'Transmit only the selected data categories',
                    onPressed: () {
                      final confirmation = controller.prepareShare(
                          categories: categories,
                          recipient: recipient.text.trim(),
                          purpose: purpose.text.trim());
                      Navigator.pop(dialogContext);
                      controller.confirmShare(confirmation);
                    })
              ]));
  recipient.dispose();
  purpose.dispose();
}

Future<void> _showDeleteDialog(
        BuildContext context,
        PresentationController controller,
        Set<SensitiveDataRecordReference> selected) =>
    showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
                title: const Text('Confirm selected-data deletion'),
                content: Text(
                    'Delete exactly ${selected.length} selected local record(s)?'),
                actions: [
                  AccessibleDialogActionButton(
                      label: 'Cancel',
                      stateDescription:
                          'Close deletion confirmation and keep all records',
                      onPressed: () => Navigator.pop(dialogContext)),
                  AccessibleDialogActionButton(
                      label: 'Delete selected data',
                      stateDescription:
                          'Delete only the selected local records',
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        controller.deleteSelectedData(selected);
                      })
                ]));
