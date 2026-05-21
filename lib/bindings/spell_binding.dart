import 'package:get/get.dart';
import 'package:responsi/controllers/spell_controller.dart';

class SpellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SpellController() );
  }
}