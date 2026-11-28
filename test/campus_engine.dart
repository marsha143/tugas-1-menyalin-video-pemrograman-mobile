import 'dart:async';

// MODEL MATA KULIAH
class MataKuliah {
  String kode;
  String nama;
  String hari;
  int jamMulai;
  int sks;
  double? nilaiAkhir;

  // constructor
  MataKuliah({
    required this.kode,
    required this.nama,
    required this.hari,
    required this.jamMulai,
    required this.sks,
    this.nilaiAkhir,
  });
}

// MODEL TUGAS KULIAH
class TugasKuliah {
  final String id;
  final String judul;
  final String kodeMk;
  final int prioritas;
  final bool isSelesai;

  // constructor
  TugasKuliah({
    required this.id,
    required this.judul,
    required this.kodeMk,
    required this.prioritas,
    required this.isSelesai,
  });

  // copyWith
  TugasKuliah copyWith({
    String? id,
    String? judul,
    String? kodeMk,
    int? prioritas,
    bool? isSelesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      kodeMk: kodeMk ?? this.kodeMk,
      prioritas: prioritas ?? this.prioritas,
      isSelesai: isSelesai ?? this.isSelesai,
    );
  }
}

// ASYNCHRONOUS FUNCTION
Future<List<MataKuliah>> fetchKrsServer() async {
  await Future.delayed(Duration(seconds: 1));

  return [
    MataKuliah(
      kode: 'TI101',
      nama: 'Pemrograman Mobile',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 3.8,
    ),
    MataKuliah(
      kode: 'TI102',
      nama: 'Basis Data',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 3.5,
    ),
    MataKuliah(
      kode: 'TI103',
      nama: 'Pemrograman Web',
      hari: 'Selasa',
      jamMulai: 10,
      sks: 3,
      nilaiAkhir: null,
    ),
    MataKuliah(
      kode: 'TI104',
      nama: 'Jaringan Komputer',
      hari: 'Rabu',
      jamMulai: 13,
      sks: 2,
      nilaiAkhir: 3.7,
    ),
  ];
}

Future<List<TugasKuliah>> fetchTugasServer({bool gagal = false}) async {
  await Future.delayed(Duration(milliseconds: 1500));

  if (gagal == true) {
    throw Exception('Gagal mengambil data tugas dari server');
  }

  return [
    TugasKuliah(
      id: 'T001',
      judul: 'Membuat Aplikasi Dart',
      kodeMk: 'TI101',
      prioritas: 1,
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'T002',
      judul: 'Membuat Database',
      kodeMk: 'TI102',
      prioritas: 2,
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'T003',
      judul: 'Membuat Website',
      kodeMk: 'TI103',
      prioritas: 3,
      isSelesai: true,
    ),
  ];
}

// CAMPUS ENGINE
class CampusEngine {
  List<MataKuliah> _krs = [];
  List<TugasKuliah> _tugas = [];

  // inisialisasi data
  Future<void> inisialisasiData({bool gagalTugas = false}) async {
    try {
      var hasil = await Future.wait<dynamic>([
        fetchKrsServer(),
        fetchTugasServer(gagal: gagalTugas),
      ]);

      _krs = hasil[0] as List<MataKuliah>;
      _tugas = hasil[1] as List<TugasKuliah>;

      print('Data berhasil diambil dari server');
    } catch (error) {
      print('Terjadi error: $error');
    }
  }

  // cek jadwal bentrok
  List<String> cekJadwalBentrok() {
    List<String> bentrok = [];

    for (int i = 0; i < _krs.length; i++) {
      for (int j = i + 1; j < _krs.length; j++) {
        if (_krs[i].hari == _krs[j].hari &&
            _krs[i].jamMulai == _krs[j].jamMulai) {
          bentrok.add('${_krs[i].nama} bentrok dengan ${_krs[j].nama}');
        }
      }
    }

    return bentrok;
  }

  // hitung ipk
  double hitungIpk() {
    var matkulBernilai = _krs.where((m) => m.nilaiAkhir != null).toList();

    int totalSks = matkulBernilai.fold(0, (total, m) => total + m.sks);

    if (totalSks == 0) {
      return 0.0;
    }

    double totalNilai = matkulBernilai.fold(
      0.0,
      (total, m) => total + (m.sks * m.nilaiAkhir!),
    );

    return totalNilai / totalSks;
  }

  // tandai tugas selesai
  void tandaiTugasSelesai(String id) {
    _tugas = _tugas.map((tugas) {
      if (tugas.id == id) {
        return tugas.copyWith(isSelesai: true);
      }

      return tugas;
    }).toList();
  }

  // tugas belum selesai dan terurut
  List<TugasKuliah> tugasBelumSelesaiTerurut() {
    List<TugasKuliah> hasil = _tugas
        .where((tugas) => tugas.isSelesai == false)
        .toList();

    hasil.sort((a, b) => a.prioritas.compareTo(b.prioritas));

    return hasil;
  }
}

// MAIN PROGRAM
void main() async {
  CampusEngine campus = CampusEngine();

  await campus.inisialisasiData();

  print('\n--- CEK JADWAL BENTROK ---');
  print(campus.cekJadwalBentrok());

  print('\n--- HITUNG IPK ---');
  print(campus.hitungIpk());

  print('\n--- TUGAS BELUM SELESAI ---');
  var daftarTugas = campus.tugasBelumSelesaiTerurut();

  for (var tugas in daftarTugas) {
    print('${tugas.judul} - Prioritas ${tugas.prioritas}');
  }

  print('\n--- TANDAI TUGAS SELESAI ---');
  campus.tandaiTugasSelesai('T001');

  var tugasTerbaru = campus.tugasBelumSelesaiTerurut();

  for (var tugas in tugasTerbaru) {
    print('${tugas.judul} - Prioritas ${tugas.prioritas}');
  }
}
