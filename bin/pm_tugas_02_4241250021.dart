import 'dart:io';

import 'package:pm_tugas_02_4241250021/kasir.dart';

void main() {
  print('KATALOG TOKO OLEH-OLEH MEDAN');
  print('${'Kode'.padRight(6)}${'Nama'.padRight(24)}${'Harga'.padLeft(12)}');
  print('-' * 42);
  for (final e in katalog.entries) {
    print(
      '${e.key.padRight(6)}'
      '${e.value.nama.padRight(24)}'
      '${rupiah(e.value.harga).padLeft(12)}',
    );
  }
  print('-' * 42);

  stdout.write('Pesanan (contoh: P01x2, P03x1): ');
  final String input = stdin.readLineSync() ?? '';

  final hasilParsing = parsingPesanan(input);
  final pesanan = hasilParsing.pesanan;
  final ditolak = hasilParsing.ditolak;

  if (pesanan.isEmpty) {
    print('\nTidak ada pesanan yang valid.');
    if (ditolak.isNotEmpty) {
      print('Item ditolak:');
      for (final d in ditolak) {
        print('  - $d');
      }
    }
    return;
  }

  final struk = hitungStruk(pesanan);

  print('');
  print('=' * 50);
  print('STRUK BELANJA');
  print('=' * 50);
  print(
    '${'Nama'.padRight(24)}${'Harga'.padLeft(10)}'
    '${'Qty'.padLeft(5)}${'Subtotal'.padLeft(11)}',
  );
  print('-' * 50);
  for (var i = 0; i < pesanan.length; i++) {
    final p = pesanan[i];
    print(
      '${p.produk.nama.padRight(24)}'
      '${rupiah(p.produk.harga).padLeft(10)}'
      '${p.jumlah.toString().padLeft(5)}'
      '${rupiah(struk.subtotal[i]).padLeft(11)}',
    );
  }
  print('-' * 50);
  print('${'Total'.padRight(30)}${rupiah(struk.total).padLeft(20)}');
  final String teksDiskon =
      struk.diskon == 0 ? rupiah(0) : '-${rupiah(struk.diskon)}';
  print('${'Diskon 10%'.padRight(30)}${teksDiskon.padLeft(20)}');
  print('${'Jumlah bayar'.padRight(30)}${rupiah(struk.bayar).padLeft(20)}');
  print('=' * 50);
  print('Kategori dibeli : ${struk.kategori.join(', ')}');

  if (ditolak.isNotEmpty) {
    print('Item ditolak    :');
    for (final d in ditolak) {
      print('  - $d');
    }
  }
}