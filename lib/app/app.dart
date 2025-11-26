import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/app/providers.dart';
import 'package:to_do_application/features/auth/view/login_page.dart';
import 'package:to_do_application/features/todo/view/task_page.dart';

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.grey.shade100,
        systemNavigationBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    final firebaseInit = ref.watch(firebaseInitProvider);
    final dbInit = ref.watch(databaseInitProvider);

    return MaterialApp(
      builder: (context, child) {
        final mediaQueryData = MediaQuery.of(context);
        final scale = mediaQueryData.textScaler.clamp(
          minScaleFactor: .8,
          maxScaleFactor: 0.9,
        );
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: scale),
          child: child!,
        );
      },
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      title: 'To-Do App',
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: firebaseInit.when(
          data: (value) {
            return dbInit.when(
              data: (_) {
                final user = ref.read(currentUserProvider);
                return user != null ? const TaskPage() : const LoginPage();
              },
              error:
                  (err, _) => Scaffold(
                    body: Center(child: Text("DB Init Error: $err")),
                  ),
              loading:
                  () => Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  ),
            );
          },
          error:
              (err, stack) => Scaffold(
                body: Center(child: Text("Firebase Init Error: $err")),
              ),
          loading:
              () => Scaffold(body: Center(child: CircularProgressIndicator())),
        ),
      ),
    );
  }
}
