
import 'package:demo_isar_app/isar/model/group_isar.dart';
import 'package:demo_isar_app/isar/model/user_isar.dart';
import 'package:rxdart/rxdart.dart';
import 'package:demo_isar_app/model/chatmeta.dart';
import 'package:demo_isar_app/provider/friend_stream_provider.dart';
import 'package:demo_isar_app/provider/group_stream_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final combinedChatStream = StreamProvider<List<ChatMeta>>((ref){
  final friendStream = ref.watch(friendStreamProvider.stream);
  final groupStream = ref.watch(groupStreamProvider.stream);
  // final friends = friendStream.value ?? [];
  // final groups = groupStream.value ?? [];
  // return [
  //   ...friends.map((f)=>ChatMeta(id: f.userId, isGroup: false)),
  //   ...groups.map((g)=>ChatMeta(id: g.groupId, isGroup: true))
  // ];
  return Rx.combineLatest2(
      friendStream,
      groupStream,
          (List<UserIsar> friends, List<GroupIsar> groups)
      {
        return [
          ...friends.map((f)=>ChatMeta(id: f.userId, isGroup: false)),
          ...groups.map((g)=>ChatMeta(id: g.groupId, isGroup: true))
        ];
      }
  );
});
