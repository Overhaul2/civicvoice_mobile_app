import 'package:get/get_connect/connect.dart';
import 'package:get_storage/get_storage.dart';

class BaseProvider extends GetConnect {
  final box = GetStorage();

  @override
  void onInit() {
    // Configuration de base
    httpClient.baseUrl = "http://10.183.168.30:5000/api";
    
    // httpClient.baseUrl = "http://192.168.100.111:5000/api";

    httpClient.timeout = const Duration(seconds: 10);

    // INTERCEPTEUR UNIQUE
    httpClient.addRequestModifier<dynamic>((request) {
      // Liste des routes publiques (sans token)
      final publicRoutes = ['/auth/login', '/auth/register'];

      // Vérifier si la requête actuelle est une route publique
      bool isPublic = publicRoutes.any((path) => request.url.path.contains(path));

      // Si ce n'est pas une route publique, on tente d'ajouter le token
      if (!isPublic) {
        final token = box.read('token');
        if (token != null) {
          request.headers['Authorization'] = 'Bearer $token';
          // print("AUTH: Token injecté pour ${request.url.path}");
        }
      }

      return request;
    });

    super.onInit();
  }
}