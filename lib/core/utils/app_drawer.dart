import 'package:civic_voice/modules/home/controller/homme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppDrawer extends StatelessWidget {
  const MyAppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    // On récupère l'instance du controller
    final drawerController = Get.find<Homecontroller>();

    return Obx(
      () => NavigationDrawer(
        // On utilise l'index du controller pour l'état visuel
        selectedIndex: drawerController.selectedIndex.value,
        onDestinationSelected: (index) => drawerController.changePage(index),
        children: [
          DrawerHeader(
            child: Center(
              child: Text(
                'Civic Voice',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.home),
            label: Text("Acceuil"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: Text("Engagements"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: Text("Profile"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: Text("Paramètres"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: Text("À propos"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.support_agent),
            label: Text("Support"),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.share),
            label: Text("Partager l'application"),
          ),
          // const Divider(indent: 20, endIndent: 20),
          const NavigationDrawerDestination(
            icon: Icon(Icons.logout, color: Colors.red),
            label: Text("Se déconnecter", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
