import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:intl/intl.dart';

class FormNilaiMhsPage extends StatefulWidget {
  const FormNilaiMhsPage({super.key});

  @override
  State<FormNilaiMhsPage> createState() => _FormNilaiMhsPageState();
}

class _FormNilaiMhsPageState extends State<FormNilaiMhsPage> {
  TextEditingController nimController = TextEditingController();
  TextEditingController namaController = TextEditingController();
  TextEditingController nilaiHadirController = TextEditingController();
  TextEditingController nilaiTugasController = TextEditingController();
  TextEditingController nilaiUtsController = TextEditingController();
  TextEditingController nilaiUasController = TextEditingController();
  TextEditingController tglLahir = TextEditingController();
  TextEditingController jamDaftar = TextEditingController();

  //variable
  String hasil = "";

  //Key Form
  final _formKey = GlobalKey<FormState>();

  //variable Program studi
  List<String> listProgramStudi = [
    "Manajemen Informatika",
    "Teknik Komputer",
    "Teknologi Rekayasa Perangkat Lunak",
    "Animasi",
  ];

  Future selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 5),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        tglLahir.text = DateFormat("dd-MM-yyyy").format(pickedDate);
      });
    }
  }

  Future selectTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        jamDaftar.text = '${pickedTime.hour}:${pickedTime.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  String? valProgramStudi, valJekel;

  String? errorJekel, errorUjian;

  bool hadir = false;
  bool tugas = false;
  bool uts = false;
  bool uas = false;

  //variable nA = nilai Akhir, nH = nilai Huruf
  double nA = 0.0;
  String nH = "";

  //fungsi NilaiAkhir
  void nilaiAkhir(double kehadiran, double tugas, double uts, double uas) {
    nA = kehadiran * 0.1 + tugas * 0.2 + (uts + uas) / 2 * 0.7;

    if (nA >= 90) {
      nH = "A";
    } else if (nA >= 81) {
      nH = "A-";
    } else if (nA >= 76) {
      nH = "B+";
    } else if (nA >= 71) {
      nH = "B";
    } else if (nA >= 66) {
      nH = "B-";
    } else if (nA >= 61) {
      nH = "C+";
    } else if (nA >= 51) {
      nH = "C-";
    } else if (nA >= 46) {
      nH = "D";
    } else {
      nH = "E";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Form di Flutter", style: TextStyle(color: Colors.white)),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Form Input Nilai Mahasiswa",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                ),
                SizedBox(height: 20),
                Text("NIM"),
                TextFormField(
                  controller: nimController,
                  decoration: InputDecoration(
                    hintText: "2334545467",
                    prefixIcon: Icon(Icons.person, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  validator: (val) {
                    return val!.isEmpty ? "NIM Tidak Boleh kosong" : null;
                  },
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10),
                Text("Nama Lengkap"),
                TextFormField(
                  controller: namaController,
                  decoration: InputDecoration(hintText: "Roni Putra"),
                  validator: (val) {
                    return val!.isEmpty ? "Nama Tidak Boleh Kosong" : null;
                  },
                  keyboardType: TextInputType.text,
                ),

                SizedBox(height: 10),
                Text("Program Studi"),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(border: OutlineInputBorder()),
                  items: listProgramStudi
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      valProgramStudi = val;
                    });
                  },
                  validator: (val) {
                    return val == null ? "Silahkan Pilih Prodi" : null;
                  },
                ),

                SizedBox(height: 10),
                Text("Tanggal Lahir"),
                TextFormField(
                  onTap: () {
                    selectDate();
                  },
                  controller: tglLahir,
                  validator: (val) {
                    return val!.isEmpty ? "tidak boleh kosong" : null;
                  },
                  decoration: InputDecoration(
                    hintText: "dd-MM-yyyy",
                    prefixIcon: Icon(Icons.date_range, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10),
                Text("Jam Daftar"),
                TextFormField(
                  onTap: selectTime,
                  controller: jamDaftar,
                  validator: (val) {
                    return val!.isEmpty ? "tidak boleh kosong" : null;
                  },
                  decoration: InputDecoration(
                    hintText: "dd-MM-yyyy",
                    prefixIcon: Icon(Icons.date_range, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 10,),

                Text("Kegiatan Kuliah"),
                Row(
                  children: [
                    Flexible(
                      child: CheckboxListTile(
                        value: hadir,
                        onChanged: (val) {
                          setState(() {
                            hadir = val!;
                          });
                        },
                        title: Text("Hadir"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                    Flexible(
                      child: CheckboxListTile(
                        value: tugas,
                        onChanged: (val) {
                          setState(() {
                            tugas = val!;
                          });
                        },
                        title: Text("Tugas"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Flexible(
                      child: CheckboxListTile(
                        value: uts,
                        onChanged: (val) {
                          setState(() {
                            uts = val!;
                          });
                        },
                        title: Text("UTS"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                    Flexible(
                      child: CheckboxListTile(
                        value: uas,
                        onChanged: (val) {
                          setState(() {
                            uas = val!;
                          });
                        },
                        title: Text("UAS"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                  ],
                ),

                if (errorUjian != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text(
                      errorUjian!,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),

                Text("Nilai Kehadiran"),
                TextFormField(
                  controller: nilaiHadirController,
                  decoration: InputDecoration(hintText: "0"),
                  keyboardType: TextInputType.number,
                ),

                Text("Nilai Tugas"),
                TextFormField(
                  controller: nilaiTugasController,
                  decoration: InputDecoration(hintText: "0"),
                  keyboardType: TextInputType.number,
                ),

                Text("Nilai UTS"),
                TextFormField(
                  controller: nilaiUtsController,
                  decoration: InputDecoration(hintText: "0"),
                  keyboardType: TextInputType.number,
                ),

                Text("Nilai UAS"),
                TextFormField(
                  controller: nilaiUasController,
                  decoration: InputDecoration(hintText: "0"),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 10),
                Text("Jenis Kelamin"),
                RadioGroup<String>(
                  groupValue: valJekel,
                  onChanged: (val) {
                    setState(() {
                      valJekel = val;
                      errorJekel = null;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Flexible(
                        child: RadioListTile<String>(
                          value: "L",
                          title: Text("Laki-laki"),
                        ),
                      ),
                      Flexible(
                        child: RadioListTile<String>(
                          value: "P",
                          title: Text("Perempuan"),
                        ),
                      ),
                    ],
                  ),
                ),
                if (errorJekel != null)
                  Text(errorJekel!, style: TextStyle(color: Colors.red)),

                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    // 1. validasi form (TextFormField & Dropdown)
                    bool formValid = _formKey.currentState!.validate();

                    // 2. validasi jenis kelamin & kegiatan kuliah
                    bool jekelValid = valJekel != null;
                    bool kegiatanValid = hadir || tugas || uts || uas;

                    setState(() {
                      errorJekel = jekelValid
                          ? null
                          : "Jenis kelamin wajib dipilih";
                      errorUjian = kegiatanValid
                          ? null
                          : "Pilih minimal satu Kegiatan Kuliah";
                    });

                    // 3. berhenti jika ada yang tidak valid
                    if (!formValid || !jekelValid || !kegiatanValid) {
                      return;
                    }
                    setState(() {
                      double nHd = double.parse(nilaiHadirController.text);
                      double nTgs = double.parse(nilaiTugasController.text);
                      double nUts = double.parse(nilaiUtsController.text);
                      double nUas = double.parse(nilaiUasController.text);

                      nilaiAkhir(nHd, nTgs, nUts, nUas);

                      List<String> pilKegiatanKuliah = [
                        if (hadir) "Hadir/Aktif",
                        if (tugas) "Tugas/Latihan",
                        if (uts) "UTS",
                        if (uas) "UAS",
                      ];
                      hasil =
                          "NIM : ${nimController.text}\n"
                          "Nama : ${namaController.text}\n"
                          "Program Studi : $valProgramStudi\n"
                          "Jenis Kelamin : $valJekel\n"
                          "Kegiatan Kuliah : ${pilKegiatanKuliah.join(", ")}\n"
                          "Nilai Akhir : $nA\n"
                          "Nilai Huruf : $nH";
                    });
                  },
                  child: Text("SIMPAN"),
                ),
                SizedBox(height: 25),
                Text(hasil),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
