import 'package:civic_voice/data/models/eng_model.dart';
import 'package:get/get.dart';

class EngController extends GetxController {
  var engagements = <Engagement>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchEngagements();
  }

  void fetchEngagements() {
    // Simulation des données en attendant ton API Express.js
    var data = [
      Engagement(
        id: "1",
        title: "Forage Solaire à Sébénikoro",
        description:
            "Installation des panneaux et de la pompe terminée. Raccordement en cours.",
        progress: 0.75,
        status: EngagementStatus.EN_COURS,
        updatedAt: DateTime.now(),
      ),
      Engagement(
        id: "2",
        title: "Réfection École de Sénou",
        description:
            "Le projet est validé, les fonds sont en cours de déblocage.",
        progress: 0.10,
        status: EngagementStatus.EN_ATTENTE,
        updatedAt: DateTime.now(),
      ),
    ];
    engagements.assignAll(data);
  }
}
