
import 'package:get/get.dart';
import 'package:pas_flutter/model/produk_model.dart';

class ListProdukController extends GetxController {
  RxList<ProdukModel> listProduk = [
    ProdukModel(
      nama: "Nasi Goreng Spesial",
      harga: 25000,
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmEW68PvW4szQbq1xi59Rjjeo6ff8BO3rlGzBf0nkDcQ&s=10",
    ),

    ProdukModel(
      nama: "Ayam Bakar Madu",
      harga: 30000,
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar: "https://buckets.sasa.co.id/v1/AUTH_Assets/Assets/p/website/medias/page_medias/Screen_Shot_2023-01-09_at_17_40_36_(1)_(1)_(1)_(1)_(1)_(1)_(1)_(1).png",
    ),

    ProdukModel(
      nama: "Sate Ayam Madura",
      harga: 28000,
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsasTwMB-scCCXN3FPR0gQh5P9QW00bohgwfnEi8al3A&s=10",
    ),

    ProdukModel(
      nama: "Mie Ayam Bakso",
      harga: 20000,
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKkLkULu1spUBR-C_Izpm9MNDoZD_eT4uIEiw1t8usDoSsHzqjRUPi_S7Y&s=10",
    ),

    ProdukModel(
      nama: "Es Teh Manis Jumbo",
      harga: 8000,
      deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFpPl09vH6lB0SSllef4v_1tMnRmoGFeflxkZO3C49Jg&s=10",
    ),
  ].obs;

  // Menyimpan daftar produk awal


  // Menyimpan daftar produk awal
  late final List<ProdukModel> produkAwal;

  @override
  void onInit() {
    super.onInit();

    // Menyalin 10 produk sebelum ada yang dihapus
    produkAwal = List<ProdukModel>.from(listProduk);
  }

  // Mengembalikan daftar produk seperti semula
  Future<void> refreshProduk() async {
    await Future.delayed(const Duration(seconds: 2));

    listProduk.assignAll(produkAwal);
  }
}