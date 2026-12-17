import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/lang.dart';
import 'l10n/app_audio.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const VetApp());

class VetApp extends StatelessWidget {
  const VetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppLang.code,
      builder: (context, lang, _) {
        return MaterialApp(
          title: 'Vet',
          debugShowCheckedModeBanner: false,
          // أول لمسة شاشة: تشغيل التلاوة إذا كان المتصفح حجب التشغيل التلقائي
          builder: (context, child) => Listener(
            behavior: HitTestBehavior.translucent,
            onPointerDown: (_) => AppAudio.ensurePlaying(),
            child: child,
          ),
          locale: Locale(lang),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            useMaterial3: true,
            colorScheme:
                ColorScheme.fromSeed(seedColor: const Color(0xFF00695C)),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF00695C),
              foregroundColor: Colors.white,
              centerTitle: true,
              elevation: 0,
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
