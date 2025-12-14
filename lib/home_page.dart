import 'package:demo_isar_app/provider/combined_chat_provider.dart';
import 'package:demo_isar_app/provider/friend_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final friendStream = ref.watch(combinedChatStream);
    return  Scaffold(
      body: friendStream.when(
          data: (friends){
            return ListView.builder(
              itemCount: friends.length,
                shrinkWrap: true,
                itemBuilder: (context,index){
                final friend = friends[index];
                  return ListTile(
                    title: Text(friend.id),
                    subtitle: Text(friend.isGroup.toString()),
                    leading: CircleAvatar(
                      child: Center(
                        child: Text(friend.isGroup.toString()[0]),
                      ),
                    ),
                  );
                }
            );
          },
          error: (error, stackTrace)=> Text(error.toString()) ,
          loading: ()=> const Center(child: CircularProgressIndicator(),),
      )
    );
  }
}
