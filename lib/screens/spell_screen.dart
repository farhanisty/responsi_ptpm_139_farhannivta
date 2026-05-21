import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi/controllers/spell_controller.dart';
import 'package:responsi/screens/components/spell_card.dart';
import 'package:responsi/services/auth_service.dart';

class SpellScreen extends GetView<SpellController> {
  SpellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Harry Potter Speels Galery"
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
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed("character");
          }, 
          child: Text("Characters")),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/favorite");
        },
        child: Icon(Icons.favorite, color: Colors.red,),
      ),
      body: Obx(() {
        if(!controller.isLoading) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              itemCount: controller.spells.length,
              itemBuilder: (context, index) {
                return SpellCard(
                  spell: controller.spells[index],
                  rightIcon: IconButton(onPressed: () async {
                    await controller.toggleFavoriteByIndex(index);

                    if(controller.spells[index].isFavorite) {
                      Get.snackbar(
                        "Add!", 
                        "${controller.spells[index].spell} successfully added",
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        snackPosition: SnackPosition.TOP,
                        duration: Duration(seconds: 3)
                      );
                    } else {
                        Get.snackbar(
                        "Remove!", 
                        "${controller.spells[index].spell} successfully remove",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                        snackPosition: SnackPosition.TOP,
                        duration: Duration(seconds: 3)
                      );
                    }
                    
                  }, icon: Icon(Icons.favorite, color: (controller.spells[index].isFavorite) ? Colors.red : Colors.black,)),
                );
              }
            ),
          );
        }

        return Center(
          child: CircularProgressIndicator(),
        );
      }) 
    );
  }
}