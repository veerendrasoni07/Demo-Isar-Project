import 'package:demo_isar_app/provider/friend_controller_provider.dart';
import 'package:demo_isar_app/provider/group_controller_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appStartProvider = FutureProvider<void>((ref)async{
  final fController = ref.read(friendControllerProvider);
  final gController = ref.read(groupControllerProvider);
  await fController.syncAllFriends();
  await gController.syncAllGroups();
  return;
});