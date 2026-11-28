void main() {
  final String mahasiswa;
  mahasiswa = 'Baban';
  print(mahasiswa);

  late String jurusan;
  jurusan = 'Teknik Informatika';
  print(jurusan.length);

  // perulangan looping
  // for plus
  for (int no = 1; no <= 10; no++) {
    print(no);
  }

  // for minus
  for (int no = 5; no >= 1; no--) {
    print(no);
  }

  // while
  int no1 = 1;
  int no2 = 5;
  while (no1 <= no2) {
    print(no1);
    no1++;
  }

  // do while
  int no3 = 1;
  int no4 = 5;
  do {
    print(no3);
    no3++;
  } while (no3 <= no4);

  instansiasi();
}

// oop
// class
class Kendaraan {
  String? merk;
  String? nama;
  int? harga;

  // constructor
  Kendaraan({this.merk, this.nama, this.harga});

  // method
  maju(int kecepatan) {
    print(kecepatan.toString() + " KM/Jam");
  }
}

// inheritance / pewarisan
class Sedan extends Kendaraan {
  int? jumlahPintu;
  int? kecepatanMaksimal;

  Sedan({String? merk, this.jumlahPintu, this.kecepatanMaksimal}):super(merk: merk);
}

// instansiasi
void instansiasi() {
  var k1 = Kendaraan(merk: "BMW", nama: "civie", harga: 20);

  print(k1.maju(40));
  print(k1.merk);
  print(k1.nama);
  print(k1.harga);

  var k2 = Kendaraan(merk: "Mitsubishi", nama: "colt", harga: 40);

  var kecepatan = k2.maju(80);
  print(kecepatan);
  print(k2.merk);
  print(k2.nama);
  print(k2.harga);

  var s1 = Sedan(jumlahPintu: 4, kecepatanMaksimal: 120, merk: "Honda",
  );
  print('-------');
  print(s1.jumlahPintu);
  print(s1.kecepatanMaksimal);
  print(s1.merk);
}