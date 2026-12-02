
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/menu_darwer_controller.dart';

class MenuDrawer extends StatelessWidget {
  MenuDrawer({super.key});

  final menucontoller = Get.put(MenuDrawerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Drawer'), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu Navigasi',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: Text('home'),
              onTap: () {
                menucontoller.changePage(0);
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.featured_play_list),
              title: Text('feat'),
              onTap: () {
                menucontoller.changePage(1);
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                menucontoller.changePage(2);
                Get.back();
              },
            ),
          ],
        ),
      ),
      body: Obx(
        () => IndexedStack(
          index: menucontoller.selectedIndex.value,
          children: menucontoller.listpages,
        ),
      ),
    );
  }
}
