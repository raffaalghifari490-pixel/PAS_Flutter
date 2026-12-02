
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/transaksi_controller.dart';

class transaksiPembelianPage extends StatelessWidget {
  transaksiPembelianPage({super.key});

  final controller = Get.put(TransaksiController());

  String formatRupiah(num angka) {
    String hasil = angka.toStringAsFixed(0);

    hasil = hasil.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );

    return 'Rp $hasil';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Transaksi Pembelian'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [
            // CARD PRODUK
            Card(
              child: Padding(
                padding: EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      controller.gambar,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.image_not_supported, size: 100);
                      },
                    ),

                    SizedBox(height: 12),

                    Text(
                      controller.nama,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(formatRupiah(controller.harga)),

                    SizedBox(height: 5),

                    Text(controller.deskripsi),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),

            // CARD INPUT JUMLAH
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jumlah Pembelian',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    TextField(
                      controller: controller.jumlahController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Masukkan jumlah',
                      ),
                      onChanged: controller.ubahJumlah,
                    ),

                    SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          controller.hitungTotal();
                        },
                        child: Text('Bayar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // CARD HASIL PEMBAYARAN
            Obx(() {
              if (!controller.hasilDitampilkan.value) {
                return SizedBox();
              }

              return Card(
                child: Padding(
                  padding: EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rincian Pembayaran',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Divider(),

                      Text('Nama Produk: ${controller.nama}'),

                      SizedBox(height: 8),

                      Text('Jumlah: ${controller.jumlah.value}'),

                      SizedBox(height: 8),

                      Text(
                        'Subtotal: ${formatRupiah(controller.subtotal)}',
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Pajak (5%): ${formatRupiah(controller.totalPpn)}',
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Diskon (${(controller.diskonPersen * 100).toStringAsFixed(0)}%): ${formatRupiah(controller.nominalDiskon)}',
                      ),

                      Divider(),

                      Text(
                        'Total Bayar: ${formatRupiah(controller.totalBayar)}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
