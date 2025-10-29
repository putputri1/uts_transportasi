// Program: Sistem Pemesanan Transportasi Terpadu

abstract class Transportasi {
  String id;
  String nama;
  double _tarifDasar; 
  int kapasitas;

  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);

  double get tarifDasar => _tarifDasar;

  double hitungTarif(int jumlahPenumpang);

  void tampilInfo() {
    print("ID Transportasi : $id");
    print("Nama             : $nama");
    print("Tarif Dasar      : Rp $_tarifDasar");
    print("Kapasitas        : $kapasitas");
  }
}

class Taksi extends Transportasi {
  double jarak; 
  Taksi(String id, String nama, double tarifDasar, int kapasitas, this.jarak)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    return tarifDasar * jarak;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis Transport  : Taksi");
    print("Jarak (km)       : $jarak\n");
  }
}

class Bus extends Transportasi {
  bool adaWifi;

  Bus(String id, String nama, double tarifDasar, int kapasitas, this.adaWifi)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    return (tarifDasar * jumlahPenumpang) + (adaWifi ? 5000 : 0);
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis Transport  : Bus");
    print("Ada Wifi         : ${adaWifi ? "Ya" : "Tidak"}\n");
  }
}

class Pesawat extends Transportasi {
  String kelas; 

  Pesawat(String id, String nama, double tarifDasar, int kapasitas, this.kelas)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    double faktor = (kelas == "Bisnis") ? 1.5 : 1.0;
    return tarifDasar * jumlahPenumpang * faktor;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis Transport  : Pesawat");
    print("Kelas Penerbangan: $kelas\n");
  }
}

class Pemesanan {
  String idPemesanan;
  String namaPelanggan;
  Transportasi transportasi;
  int jumlahPenumpang;
  double totalTarif;

  Pemesanan(this.idPemesanan, this.namaPelanggan, this.transportasi,
      this.jumlahPenumpang, this.totalTarif);

  void cetakStruk() {
    print("===================================");
    print("Kode Pemesanan   : $idPemesanan");
    print("Nama Pelanggan   : $namaPelanggan");
    print("Transportasi     : ${transportasi.nama}");
    print("Jumlah Penumpang : $jumlahPenumpang");
    print("Total Tarif      : Rp ${totalTarif.toStringAsFixed(2)}");
    print("===================================\n");
  }

  Map<String, dynamic> toMap() {
    return {
      'idPemesanan': idPemesanan,
      'namaPelanggan': namaPelanggan,
      'transportasi': transportasi.nama,
      'jumlahPenumpang': jumlahPenumpang,
      'totalTarif': totalTarif
    };
  }
}


Pemesanan? buatPemesanan(
    Transportasi t, String nama, int jumlahPenumpang, String idPesan) {

  if (jumlahPenumpang > t.kapasitas) {
    print(
        "❌ Gagal membuat pemesanan: Jumlah penumpang ($jumlahPenumpang) melebihi kapasitas ${t.kapasitas} untuk ${t.nama}.\n");
    return null;
  }

  double total = t.hitungTarif(jumlahPenumpang);
  return Pemesanan(idPesan, nama, t, jumlahPenumpang, total);
}

void tampilSemuaPemesanan(List<Pemesanan> daftar) {
  print("\n========= DAFTAR SEMUA PEMESANAN =========");
  for (var p in daftar) {
    p.cetakStruk();
  }
}

void tampilDatabaseSimulasi(List<Map<String, dynamic>> database) {
  print("\n========= SIMULASI DATABASE =========");
  for (var data in database) {
    print(data);
  }
}


void main() {

  Taksi taksi1 = Taksi("TX01", "Blue Bird", 8000, 4, 10.5);
  Bus bus1 = Bus("BS01", "TransJakarta", 3000, 40, true);
  Pesawat pesawat1 =
      Pesawat("PS01", "Batik Air", 1500000, 180, "Bisnis");

 
  taksi1.tampilInfo();
  bus1.tampilInfo();
  pesawat1.tampilInfo();

  
  List<Pemesanan> daftarPemesanan = [];
  List<Map<String, dynamic>> database = [];

  var p1 = buatPemesanan(taksi1, "Siti", 2, "PM001");
  var p2 = buatPemesanan(bus1, "Abel", 3, "PM002");
  var p3 = buatPemesanan(bus1, "Tirsa", 3, "PM003");
  var p4 = buatPemesanan(pesawat1, "Putri", 20, "PM004"); 
  var p5= buatPemesanan(pesawat1, "Haechan", 200, "PM005");// melebihi kapasitas

  
  if (p1 != null) {
    daftarPemesanan.add(p1);
    database.add(p1.toMap());
  }
  if (p2 != null) {
    daftarPemesanan.add(p2);
    database.add(p2.toMap());
  }
  if (p3 != null) {
    daftarPemesanan.add(p3);
    database.add(p3.toMap());
  }
if (p4 != null) {
    daftarPemesanan.add(p4);
    database.add(p4.toMap());
  }
  if (p5 != null) {
    daftarPemesanan.add(p5);
    database.add(p5.toMap());
  }
  
  tampilSemuaPemesanan(daftarPemesanan);

  tampilDatabaseSimulasi(database);
}