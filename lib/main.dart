import 'package:demo_isar_app/home_page.dart';
import 'package:demo_isar_app/isar/model/group_isar.dart';
import 'package:demo_isar_app/isar/model/user_isar.dart';
import 'package:demo_isar_app/provider/app_start_provider.dart';
import 'package:demo_isar_app/provider/isar_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
      [
        UserIsarSchema,
        GroupIsarSchema
      ],
      directory: dir.path,
  );
  runApp(
      ProviderScope(
        overrides: [
          isarProvider.overrideWithValue(isar)
        ],
      child: const MyApp()
    )
  );
}
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final appStartUpProvider = ref.watch(appStartProvider);
    return MaterialApp(
      home:appStartUpProvider.when(
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (e, st) {
          debugPrint(e.toString());
          debugPrintStack(stackTrace: st);

          return Scaffold(
            body: Center(
              child: Text(
                e.toString(),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
        data: (_) => const HomePage(),
      ),
    );
  }
}
