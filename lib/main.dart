import 'package:firebase_core/firebase_core.dart';
import 'package:flutire/Provider/auth_state_provider.dart';
import 'package:flutire/Screen/register.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (authState.isLoading) {
          showDialog(
            context: context,
            barrierDismissible: true,
            barrierColor: Colors.black.withOpacity(0.7),
            builder: (context) => const Center(
              child: SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  strokeWidth: 6,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
              ),
            ),
          );
        } else {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        }
      },
    );

    return const MaterialApp(
      //  localizationsDelegates: [
      //    ...AppLocalizations.localizationsDelegates,
      //    //   GlobalMaterialLocalizations.delegate,
      //    //   GlobalWidgetsLocalizations.delegate,
      //    //   GlobalCupertinoLocalizations.delegate,
      //  ],
      //  supportedLocales: [
      //    Locale('en', ''), // English, no country code
      //    Locale('he', ''), // Hebrew, no country code
      //    Locale.fromSubtags(languageCode: 'zh')
      //  ],
      debugShowCheckedModeBanner: false,
      home: RegisterScreen(),
    );
  }
}
