import 'package:get/get.dart';
import 'package:flutter/material.dart';

class TransaksiController extends GetxController {
  late String nama;
  late double harga;
  late String gambar;
  late String deskripsi;

  final double ppn = 0.05;

  final jumlahController = TextEditingController(text: '1');

  var jumlah = 1.obs;
  var hasilDitampilkan = false.obs;

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;

    nama = arguments['nama'];
    harga = (arguments['harga'] as num).toDouble();
    gambar = arguments['gambar'];
    deskripsi = arguments['deskripsi'];
  }

  void ubahJumlah(String value) {
    jumlah.value = int.tryParse(value) ?? 0;
    hasilDitampilkan.value = false;
  }

  double get subtotal => harga * jumlah.value;

  double get totalPpn => subtotal * ppn;

  // Diskon berdasarkan subtotal
  double get diskonPersen {
    if (subtotal >= 500000 && subtotal <= 750000) {
      return 0.02;
    } else if (subtotal >= 760000 && subtotal <= 1000000) {
      return 0.03;
    } else if (subtotal > 1000000) {
      return 0.04;
    }

    return 0;
  }

  double get nominalDiskon => subtotal * diskonPersen;

  double get totalBayar => subtotal + totalPpn - nominalDiskon;

  void hitungTotal() {
    if (jumlah.value > 0) {
      hasilDitampilkan.value = true;
    }
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}
