import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/app.dart';
import 'app/di/dependency_injection.dart';
import 'core/core.dart';
import 'core/services/bootstrap_error_overlay.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(
    _bootstrap,
    (error, stack) => showBootstrapError(error, stack),
  );
}

Future<void> _bootstrap() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await dotenv.load(fileName: kIsWeb ? 'assets/env_web.txt' : '.env');
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.anonKey,
      authOptions: const FlutterAuthClientOptions(
        detectSessionInUri: true,
      ),
    );
    await initializeDateFormatting('es_CO', null);
    await initializeDateFormatting('en_US', null);
    await initializeDateFormatting('es_CL', null);
    await initializeDateFormatting('de_DE', null);

    final prefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferencesService>(
      () => SharedPreferencesService(prefs),
    );
    setupDependencies();

    runApp(const PaletteProviderScope(child: AuraApp()));
  } catch (error, stack) {
    showBootstrapError(error, stack);
  }
}
