import 'package:pm_tugas_02_4241250021/kasir.dart';
import 'package:test/test.dart';

void main() {
  group('parsingPesanan', () {
    test('membaca beberapa pesanan dan mengabaikan huruf besar-kecil', () {
      final hasil = parsingPesanan('p01X2, P03x1,');

      expect(hasil.pesanan, hasLength(2));
      expect(hasil.pesanan.first.kode, 'P01');
      expect(hasil.pesanan.first.jumlah, 2);
      expect(hasil.ditolak, isEmpty);
    });

    test(
      'mencatat kode, format, dan jumlah tidak valid tanpa menghentikan',
      () {
        final hasil = parsingPesanan('P01x2, P99x1, P03xabc, P04x0, salah');

        expect(hasil.pesanan, hasLength(1));
        expect(hasil.pesanan.single.kode, 'P01');
        expect(hasil.ditolak, hasLength(4));
        expect(hasil.ditolak[0], contains('kode produk tidak ada'));
        expect(hasil.ditolak[1], contains('jumlah tidak valid'));
        expect(hasil.ditolak[2], contains('jumlah tidak valid'));
        expect(hasil.ditolak[3], contains('format harus'));
      },
    );
  });

  group('hitungStruk', () {
    test('menghitung subtotal, diskon 10 persen, dan kategori unik', () {
      final pesanan = parsingPesanan('P01x2, P03x1').pesanan;
      final struk = hitungStruk(pesanan);

      expect(struk.subtotal, [90000, 25000]);
      expect(struk.total, 115000);
      expect(struk.diskon, 11500);
      expect(struk.bayar, 103500);
      expect(struk.kategori, {'Kopi', 'Teh'});
    });

    test('memberi diskon tepat di ambang Rp100.000', () {
      final pesanan = parsingPesanan('P03x4').pesanan;

      expect(hitungStruk(pesanan).diskon, 10000);
    });

    test('tidak memberi diskon di bawah ambang', () {
      final pesanan = parsingPesanan('P03x3').pesanan;

      expect(hitungStruk(pesanan).diskon, 0);
    });
  });

  test('memformat rupiah dengan pemisah ribuan', () {
    expect(rupiah(103500), 'Rp103.500');
    expect(rupiah(-45000), 'Rp-45.000');
  });
}
