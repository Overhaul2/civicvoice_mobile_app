import 'package:civic_voice/data/models/eng_model.dart';
import 'package:civic_voice/data/providers/eng.provider.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class EngController extends GetxController {
  final EngagementProviders _provider = Get.find<EngagementProviders>();
  final box = GetStorage();

  var engagements = <Engagement>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // CHARGER LE CACHE EN PREMIER (Indispensable pour le hors-ligne)
    loadLocalEngagements();

    // LANCER LA MISE À JOUR API
    fetchEngagements();
  }

  void loadLocalEngagements() {
    try {
      var cached = box.read('engagements_cache');
      if (cached != null && cached is List) {
        List<Engagement> list = cached
            .map((item) => Engagement.fromJson(item))
            .toList();
        engagements.assignAll(list);
      }
    } catch (e) {
      print("Erreur lecture cache engagements: $e");
    }
  }

  Future<void> fetchEngagements() async {
    try {
      isLoading(true);

      final response = await _provider.GetAllEngagement();

      if (response.status.isOk) {
        final responseBody = response.body;

        print("BODY API ======> $responseBody");

        List<dynamic> rawData = [];

        if (responseBody is Map<String, dynamic>) {
          if (responseBody['data'] != null &&
              responseBody['data']['items'] != null) {
            rawData = responseBody['data']['items'];
          }
        }

        // Conversion JSON -> Model
        List<Engagement> serverData = rawData
            .map((item) => Engagement.fromJson(item))
            .toList();

        engagements.assignAll(serverData);

        // Sauvegarde cache
        await box.write(
          'engagements_cache',
          serverData.map((e) => e.toJson()).toList(),
        );

        print("Engagements chargés: ${serverData.length}");
      } else {
        print("Erreur API : ${response.statusCode}");
      }
    } catch (e, stack) {
      print("Erreur réseau Engagements: $e");
      print(stack);
    } finally {
      isLoading(false);
    }
  }
}
