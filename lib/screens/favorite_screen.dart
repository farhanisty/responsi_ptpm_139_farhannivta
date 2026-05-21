import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi/controllers/spell_controller.dart';
import 'package:responsi/screens/components/spell_card.dart';
import 'package:responsi/services/auth_service.dart';
import 'package:responsi/services/notification_service.dart';

class FavoriteScreen extends GetView<SpellController> {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favorite Spell"
        ),
        actions: [
          IconButton(
            onPressed: () {
              AuthService.instance.logout();

              Get.offAllNamed("/login");
            }, 
            icon: Icon(Icons.logout)
          )
        ],
      ),
      body: Obx(() {
        return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: controller.favSpells.length,
          itemBuilder: (context, index) {
            return SpellCard(
              spell: controller.favSpells[index], 
              rightIcon: IconButton(
                onPressed: () async {
                  await controller.toggleFavoriteByIndex(controller.favSpells[index].index);

                  await NotificationService.instance.show(
                    title: 'Delete notification',
                    body: 'You deleted Portus from your fav list',
                  );
                }, 
                icon: Icon(Icons.delete, color: Colors.red,)
              )
            );
          }
        ),
        );
      })
    );
  }
  
}