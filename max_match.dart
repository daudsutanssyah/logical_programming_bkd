// memecah kalimat yang ditulis tanpa spasi menjadi kata-kata dengan algoritma max match
// 1. Kalimat Bahasa Indonesia tanpa spasi sulit dipisah batas katanya
// 2. Gunakan MaxMatch : pilih kata terpanjang dari kamus yang cocok dengan di awal kalimat, ulangi untuk sisanya

// ibu belajar membaca buku

void main() {
  List<String> kamus = [
    "ibu",
    "belajar",
    "membaca",
    "buku",
    "mem",
    "baca",
    "aku",
    "dia",
  ];

  String kalimat = "ibubelajarmembacabuku";

  List<String> hasil = maxMatch(kalimat, kamus);
  print("Input  : $kalimat");
  print("Output : ${hasil.join(' ')}");
}

List<String> maxMatch(String kalimat, List<String> kamus) {
  List<String> hasil = [];

  while (kalimat.isNotEmpty) {
    String kataCocok = "";

    for (String kata in kamus) {
      if (kalimat.startsWith(kata) && kata.length > kataCocok.length) {
        kataCocok = kata;
      }
    }

    if (kataCocok.isEmpty) {
      hasil.add(kalimat[0]);
      kalimat = kalimat.substring(1);
    } else {
      hasil.add(kataCocok);
      kalimat = kalimat.substring(kataCocok.length);
    }
  }

  return hasil;
}
