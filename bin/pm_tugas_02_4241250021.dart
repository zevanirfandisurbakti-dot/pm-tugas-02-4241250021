import 'dart:io';

import 'package:pm_tugas_02_4241250021/kasir.dart';

void main() {
  print('KATALOG TOKO');
  print('=' * 50);
  print('${'Kode'.padRight(8)}${'Nama'.padRight(36)}Harga');
  print('-' * 50);
  for (final e in katalog.entries) {
    print(
      '${e.key.padRight(8)}'
      '${e.value.nama.padRight(36)}'
      '${e.value.harga}',
    );
  }
  print('=' * 50);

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
  for (var i = 0; i < pesanan.length; i++) {
    final p = pesanan[i];
    print(
      '${'${p.produk.nama} x${p.jumlah}'.padRight(42)}'
      '${rupiah(struk.subtotal[i]).padLeft(8)}',
    );
  }
  print('-' * 50);
  print('${'Total'.padRight(40)}${rupiah(struk.total).padLeft(10)}');
  final String teksDiskon =
      struk.diskon == 0 ? rupiah(0) : '-${rupiah(struk.diskon)}';
  print('${'Diskon 10%'.padRight(40)}${teksDiskon.padLeft(10)}');
  print('${'Jumlah bayar'.padRight(40)}${rupiah(struk.bayar).padLeft(10)}');
  print('=' * 50);
  print('Kategori dibeli: ${struk.kategori.join(', ')}');

  if (ditolak.isNotEmpty) {
    print('Item ditolak : ${ditolak.join('; ')}');
  }
}