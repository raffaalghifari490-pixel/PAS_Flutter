import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/list_team_controller.dart';

class featPages extends StatelessWidget {
  const featPages({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ListTeamController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Klub Premier League'),
        centerTitle: true,
      ),
      body: Obx(() {
        // Indikator loading selama pengambilan data berlangsung
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final teams = controller.teamModel.value?.teams ?? [];

        if (teams.isEmpty) {
          return const Center(
            child: Text('Data klub tidak ditemukan'),
          );
        }

        // Tampilan ListView.builder murni
        return ListView.builder(
          itemCount: teams.length,
          itemBuilder: (context, index) {
            final team = teams[index];
            return ListTile(
              leading: Image.network(
                team.strBadge ?? '', // Logo Klub (strBadge)
                width: 45,
                height: 45,
                errorBuilder: (_, __, ___) => const Icon(Icons.shield, size: 40),
              ),
              title: Text(
                team.strTeam ?? '-', // Nama Klub (strTeam)
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                team.strStadium ?? '-', // Nama Stadion (strStadium)
              ),
            );
          },
        );
      }),
    );
  }
}