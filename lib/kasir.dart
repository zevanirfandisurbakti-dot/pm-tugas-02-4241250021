typedef Produk = ({String nama, String kategori, int harga});

typedef ItemPesanan = ({String kode, Produk produk, int jumlah});

typedef HasilParsing = ({List<ItemPesanan> pesanan, List<String> ditolak});

typedef HasilStruk = ({
  List<int> subtotal,
  int total,
  int diskon,
  int bayar,
  Set<String> kategori,
});

const Map<String, Produk> katalog = {
  'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
  'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
  'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
  'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
  'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
};

String rupiah(int nilai) {
  final angka = nilai.abs().toString();
  final hasil = StringBuffer();
  for (var i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) hasil.write('.');
    hasil.write(angka[i]);
  }
  return 'Rp${nilai < 0 ? '-' : ''}$hasil';
}

HasilParsing parsingPesanan(
  String input, {
  Map<String, Produk> daftarProduk = katalog,
}) {
  final pesanan = <ItemPesanan>[];
  final ditolak = <String>[];

  for (final mentah in input.split(',')) {
    final item = mentah.trim();
    if (item.isEmpty) continue;

    final bagian = item.toUpperCase().split('X');
    if (bagian.length != 2) {
      ditolak.add('$item (format harus KODExJUMLAH)');
      continue;
    }

    final kode = bagian[0].trim();
    final jumlah = int.tryParse(bagian[1].trim());
    if (jumlah == null || jumlah <= 0) {
      ditolak.add('$item (jumlah tidak valid)');
      continue;
    }

    final produk = daftarProduk[kode];
    if (produk == null) {
      ditolak.add('$item (kode produk tidak ada)');
      continue;
    }

    pesanan.add((kode: kode, produk: produk, jumlah: jumlah));
  }

  return (pesanan: pesanan, ditolak: ditolak);
}

HasilStruk hitungStruk(List<ItemPesanan> pesanan) {
  final subtotal =
      pesanan.map((item) => item.produk.harga * item.jumlah).toList();
  final total = subtotal.fold<int>(0, (jumlah, nilai) => jumlah + nilai);
  final diskon = total >= 100000 ? total ~/ 10 : 0;
  final kategori = pesanan.map((item) => item.produk.kategori).toSet();

  return (
    subtotal: subtotal,
    total: total,
    diskon: diskon,
    bayar: total - diskon,
    kategori: kategori,
  );
}
