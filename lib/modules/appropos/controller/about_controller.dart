
import 'package:get/get.dart';

class AboutController extends GetxController{


  final String version = "1.0.0";
  final String appName = "Civic Voice Mali";

  // Fonction pour ouvrir un lien
  Future<void> launchURL(String url) async {
    // final Uri uri = Uri.parse(url);
    // if (!await launchUrl(uri)) {
    //   Get.snackbar("Erreur", "Impossible d'ouvrir le lien");
    // }
  }
}