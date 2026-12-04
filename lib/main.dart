import 'dart:async';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'application/app_composition.dart';
import 'presentation/chronos_app.dart';
import 'presentation/presentation_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    await Firebase.initializeApp();
    if (defaultTargetPlatform == TargetPlatform.android) {
      await FirebaseAppCheck.instance.activate(
        androidProvider:
            kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity,
      );
    }
  }
  final composition = await AppComposition.create();
  runApp(ProviderScope(
    overrides: [presentationPortsProvider.overrideWithValue(composition.ports)],
    child: _CompositionLifetime(
      composition: composition,
      child: const ChronosApp(),
    ),
  ));
}

class _CompositionLifetime extends StatefulWidget {
  const _CompositionLifetime({required this.composition, required this.child});

  final AppComposition composition;
  final Widget child;

  @override
  State<_CompositionLifetime> createState() => _CompositionLifetimeState();
}

class _CompositionLifetimeState extends State<_CompositionLifetime> {
  @override
  void dispose() {
    unawaited(widget.composition.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
