import 'package:belajar_flutter_mi2c/pindah/nota_beli.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
class FormSmartphone extends StatefulWidget {
  const FormSmartphone({super.key});

  @override
  State<FormSmartphone> createState() => _FormSmartphoneState();
}

class _FormSmartphoneState extends State<FormSmartphone> {
  TextEditingController nama = TextEditingController();
  TextEditingController nohp = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController tglBeli = TextEditingController();
  TextEditingController jmlBeli = TextEditingController();

  static const listJenis = ["Tipe A", "Tipe B", "Tipe C", "Tipe D"];
  String? _pilJenis, _pilMetode, _errorMetode, _errorDok;
  bool _pilKK = false;
  bool _pilKTP = false;
  bool _pilBuTab = false;
  bool _pilKartu = false;

  final _formKey = GlobalKey<FormState>();
  String _hasil = "";

  //fungsi menampilkan kalender
  Future pilTglBeli() async{
    DateTime? pilDate = await showDatePicker(context: context, firstDate: DateTime(DateTime.now().year-25), lastDate: DateTime.now());
    if(pilDate!=null){
      setState(() {
        tglBeli.text = DateFormat("dd/MM/yyyy").format(pilDate);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Form SmartPhone")),
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Pembelian Smarthphone",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
                Text("Nama Pembeli"),
                TextFormField(
                  controller: nama,
                  decoration: InputDecoration(
                    hintText: "Zahra Cyurisma Hanena",
                    prefixIcon: Icon(Icons.person, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (val) {
                    return val!.isEmpty ? "Nama Pembeli tidak boleh Kosong" : null;
                  },
                ),
                SizedBox(height: 10),
                Text("No HP"),
                TextFormField(
                  controller: nohp,
                  decoration: InputDecoration(
                    hintText: "082364965870",
                    prefixIcon: Icon(Icons.phone, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (val) {
                    return val!.isEmpty ? "No HP tidak boleh Kosong" : null;
                  },
                ),
                SizedBox(height: 10),
                Text("Alamat"),
                TextFormField(
                  controller: alamat,
                  decoration: InputDecoration(
                    hintText: "Kapalo Koto Jl moh.hatta",
                    prefixIcon: Icon(Icons.location_city, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (val) {
                    return val!.isEmpty ? "Alamat tidak boleh Kosong" : null;
                  },
                ),
                SizedBox(height: 10,),
                Text("Tanggal Beli"),
                TextFormField(
                  onTap: pilTglBeli,
                  controller: tglBeli,
                  decoration: InputDecoration(
                      hintText: "dd/mm/yyyy",
                      prefixIcon: Icon(Icons.calendar_today, color: Colors.blue,),
                      fillColor: Colors.grey.shade300,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      )
                  ),
                  validator: (val){
                    return val!.isEmpty ? "Silahkan Pilih Tanggal Beli" : null;
                  },
                ),
                SizedBox(height: 10),
                Text("Metode Pembayaran"),
                RadioGroup(
                  groupValue: _pilMetode,
                  onChanged: (val) {
                    setState(() {
                      _pilMetode = val;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Flexible(
                        child: RadioListTile(
                          value: "Tunai",
                          title: Text("Tunai"),
                        ),
                      ),
                      Flexible(
                        child: RadioListTile(
                          value: "Transfer",
                          title: Text("Transfer"),
                        ),
                      ),
                      Flexible(
                        child: RadioListTile(
                          value: "Kredit",
                          title: Text("Kredit"),
                        ),
                      ),
                    ],
                  ),
                ),
                if (_errorMetode != null)
                  Text(_errorMetode!, style: TextStyle(color: Colors.red)),
                SizedBox(height: 10),
                Text("Jumlah Beli"),
                TextFormField(
                  controller: jmlBeli,
                  decoration: InputDecoration(
                    hintText: "1",
                    prefixIcon: Icon(Icons.payment, color: Colors.red),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (val) {
                    return val!.isEmpty ? "Jumlah Beli tidak boleh Kosong" : null;
                  },
                ),
                SizedBox(height: 10),
                Text("Jenis Smartphone"),
                DropdownButtonFormField(
                  decoration: InputDecoration(
                    hintText: "Pilih",
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: listJenis
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      _pilJenis = val;
                      _errorMetode = null;
                    });
                  },
                  validator: (val) {
                    return val == null ? "Silahkan Pilih Jenis SmartPhone" : null;
                  },
                ),
                SizedBox(height: 10),
                Text("Dokumen Pembeli"),
                Row(
                  children: [
                    Flexible(
                      child: CheckboxListTile(
                        value: _pilKK,
                        onChanged: (val) {
                          setState(() {
                            _pilKK = val!;
                          });
                        },
                        title: Text("KK"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                    Flexible(
                      child: CheckboxListTile(
                        value: _pilKTP,
                        onChanged: (val) {
                          setState(() {
                            _pilKTP = val!;
                          });
                        },
                        title: Text("KTP"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Flexible(
                      child: CheckboxListTile(
                        value: _pilBuTab,
                        onChanged: (val) {
                          setState(() {
                            _pilBuTab = val!;
                          });
                        },
                        title: Text("Buku Tabungan"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                    Flexible(
                      child: CheckboxListTile(
                        value: _pilKartu,
                        onChanged: (val) {
                          setState(() {
                            _pilKartu = val!;
                          });
                        },
                        title: Text("Kartu Garansi"),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                  ],
                ),
                if (_errorDok !=null)
                  Text(_errorDok!, style: TextStyle(color: Colors.red),),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    //kondisi input sudah di isi
                    bool _validasiForm = _formKey.currentState!.validate();

                    //validasi radio group untuk jenis kelamin
                    bool _validasiRadio = _pilMetode != null;

                    //validasi check box untuk hobi
                    bool _validasiCheckBoox =
                        _pilKK || _pilKTP || _pilBuTab || _pilKartu;

                    setState(() {
                      _errorMetode = _validasiRadio
                          ? null
                          : "Metode Pembayaran Harus di Pilih";

                      _errorDok = _validasiCheckBoox
                          ? null
                          : "Silahkan Pilih Salah satu Dokumen Pembeli";
                    });

                    //kondisi jika ada input atau dropdow, radio, Checkbox kosong
                    if (!_validasiForm ||
                        !_validasiRadio ||
                        !_validasiCheckBoox) {
                      return;
                    }

                    // setState(() {
                    //   String _nama = nama.text.toString();
                    //   String _nohp = nohp.text.toString();
                    //   String _alamat = alamat.text.toString();
                    //   String _tglBeli = tglBeli.text.toString();
                    //   String _jmlBeli = jmlBeli.text.toString();
                    //   List<String> _pilDokumen = [
                    //     if (_pilKK) "KK",
                    //     if (_pilKTP) "KTP",
                    //     if (_pilBuTab) "Buku Tabungan",
                    //     if (_pilKartu) "Kartu Garansi",
                    //   ];
                    //
                    //   _hasil =
                    //   "Nama Pembeli : $_nama\n"
                    //       "No HP : $_nohp\n"
                    //       "Alamat : $_alamat\n"
                    //       "Tanggal Beli : $_tglBeli\n"
                    //       "Metode Pembayaran : $_pilMetode\n"
                    //       "Jumlah Beli: $_jmlBeli\n"
                    //       "Jenis Smartphone : $_pilJenis\n"
                    //       "Dokumen Pembeli : ${_pilDokumen.join(", ")}";
                    // });
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>NotaBeli()));
                  },
                  child: Text("SIMPAN"),
                ),
                SizedBox(height: 10),
                Text(_hasil),
              ],
            ),
          ),
        ),
      ),
    );
  }
}