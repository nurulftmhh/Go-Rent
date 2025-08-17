import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:go_rent/page1.dart';
import 'package:go_rent/pesanan.dart';
import 'package:go_rent/home.dart';
import 'package:intl/intl.dart';
// import 'package:time_picker_formfield/time_picker_formfield.dart';

class FormReservasi extends StatefulWidget {
  const FormReservasi({Key? key}) : super(key: key);

  @override
  _FormReservasiState createState() => _FormReservasiState();
}

class _FormReservasiState extends State<FormReservasi> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  Future<void> sendPostRequest() async {
    final String apiUrl = "http://localhost/api/create_reservasi.php";
    var response = await http.post(Uri.parse(apiUrl),
        //headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "nama_lengkap": _namaLengkap,
          "alamat": _alamat,
          "no_wa": _noWA,
          "no_telp": _noTelp,
          "syarat": _syarat,
          "tgl_sewa": _tglSewa,
          "jam_sewa": _jamSewa,
          "tgl_pengembalian" : _tglKembali,
          "jam_pengembalian" : _jamKembali,
          "lok_antar" : _lokAntar,
          "lok_pengembalian" : _lokKembali,
          "helm" : _helm,
          "jas_hujan" : _jashujan,
          "jenis_motor" : _jenisMotor,
          "rencana_perjalanan" : _rencanaPerjalanan
        }));

    if (response.statusCode == 200) {
      print(response.body);
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Pesanan(),
          ));
    } else {
      print('Gagal disimpan');
    }
  }

  String? _namaLengkap;
  String? _alamat;
  String? _noWA;
  String? _noTelp;
  String? _syarat;
  String? _tglSewa;
  String? _jamSewa;
  String? _tglKembali;
  String? _jamKembali;
  String? _lokAntar;
  String? _lokKembali;
  String? _helm;
  String? _jashujan;
  String? _jenisMotor;
  String? _rencanaPerjalanan;

  void _validateInputs() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      sendPostRequest();
    } else {
      setState(() {
        _autoValidate = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset("assets/images/ikon.png", width: 30, height: 30),
              const SizedBox(width: 10),
              const Text('Form Reservasi'),
            ]
          )
        ),
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(15.0),
            child: Form(
              key: _formKey,
              autovalidateMode: _autoValidate,
              child: formUI(),
            ),
          ),
        ),
      ),
    );
  }

  Widget formUI() {
    return Column(
      children: <Widget>[
        TextFormField(
          decoration: const InputDecoration(labelText: 'Nama Lengkap'),
          keyboardType: TextInputType.text,
          // controller: _kodebarang,
          // initialValue: "${widget.id}",
          validator: validateNama,
          onSaved: (String? val) {
            _namaLengkap = val;
          },
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Alamat'),
          keyboardType: TextInputType.text,
          validator: validateAlamat,
          // controller: _namabarang,
          onSaved: (String? val) {
            _alamat = val;
          },
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'No Whatsapp'),
          keyboardType: TextInputType.number,
          validator: validateNoWA,
          // controller: _tahunbeli,
          onSaved: (String? val) {
            _noWA = val;
          },
        ),
        const SizedBox(
          height: 10.0,
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'No Telepon'),
          keyboardType: TextInputType.number,
          validator: validateNoTelp,
          // controller: _jumlah,
          onSaved: (String? val) {
            _noTelp = val;
          },
        ),
        const SizedBox(
          height: 10.0,
        ),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Persyaratan Sewa'),
          items: [
            DropdownMenuItem(
              value: 'KTP',
              child: Text('KTP'),
            ),
            DropdownMenuItem(
              value: 'KTM',
              child: Text('KTM'),
            ),
          ],
          validator: validateRencanaPerjalanan,
          // controller: _hargabeli,
          onSaved: (String? value) {
            _syarat = value;
          }, onChanged: (String? value) { setState(() {}); },
        ),
        const SizedBox(
          height: 10.0,
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Tanggal Sewa'),
          keyboardType: TextInputType.datetime,
          validator: validateTglSewa,

          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2101),
            );

            if (pickedDate != null) {
              _tglSewa = DateFormat('yyyy-MM-dd').format(pickedDate);
              setState(() {});
            } else {
              print("Date is not selected");
            }
          },
          onSaved: (String? val) {
            _tglSewa = val;
          },
          controller: TextEditingController(text: _tglSewa),
        ),

        const SizedBox(
          height: 10.0,
        ),

        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Jam Sewa',
          ),
          readOnly: true,
          validator: validateJamSewa,
          onTap: () async {
            TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (picked != null) {
              setState(() {
                _jamSewa = picked.format(context);
              });
            }
          },
          onSaved: (String? val) {
            _jamSewa = val;
          },
          controller: TextEditingController(text: _jamSewa),
        ),
        const SizedBox(
          height: 10.0,
        ),
        
        TextFormField(
          decoration: const InputDecoration(labelText: 'Tanggal Pengembalian'),
          keyboardType: TextInputType.datetime,
          validator: validateTglKembali,

          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2101),
            );

            if (pickedDate != null) {
              _tglKembali = DateFormat('yyyy-MM-dd').format(pickedDate);
              setState(() {});
            } else {
              print("Date is not selected");
            }
          },
          onSaved: (String? val) {
            _tglKembali = val;
          },
          controller: TextEditingController(text: _tglKembali),
        ),
        const SizedBox(
          height: 10.0,
        ),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Jam Pengembalian',
          ),
          readOnly: true,
          validator: validateJamKembali,
          onTap: () async {
            TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (picked != null) {
              setState(() {
                _jamKembali = picked.format(context);
              });
            }
          },
          onSaved: (String? val) {
            _jamKembali = val;
          },
          controller: TextEditingController(text: _jamKembali),
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Lokasi Pengantaran'),
          keyboardType: TextInputType.text,
          validator: validateLokAntar,
          // controller: _hargabeli,
          onSaved: (String? val) {
            _lokAntar = val;
          },
        ),
        const SizedBox(
          height: 10.0,
        ),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Lokasi Pengembalian'),
          keyboardType: TextInputType.text,
          validator: validateLokKembali,
          // controller: _hargabeli,
          onSaved: (String? val) {
            _lokKembali = val;
          },
        ),
        const SizedBox(
          height: 10.0,
        ),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Jumlah Helm'),
          items: [
            DropdownMenuItem(
              value: 'Tanpa Helm',
              child: Text('Tanpa Helm'),
            ),
            DropdownMenuItem(
              value: '1 Helm Dewasa',
              child: Text('1 Helm Dewasa'),
            ),
            DropdownMenuItem(
              value: '2 Helm Dewasa',
              child: Text('2 Helm Dewasa'),
            ),
          ],
          validator: validateHelm,
          // controller: _hargabeli,
          onSaved: (String? val) {
            _helm = val;
          }, onChanged: (String? value) { setState(() {}); },
        ),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Jas Hujan'),
          items: [
            DropdownMenuItem(
              value: 'Tanpa Jas Hujan',
              child: Text('Tanpa Jas Hujan'),
            ),
            DropdownMenuItem(
              value: '1 Jas Hujan',
              child: Text('1 Jas Hujan'),
            ),
            DropdownMenuItem(
              value: '2 Helm Dewasa',
              child: Text('2 Jas Hujan'),
            ),
          ],
          validator: validatejasHujan,
          // controller: _hargabeli,
          onSaved: (String? val) {
            _jashujan = val;
          }, onChanged: (String? value) { setState(() {}); },
        ),
        const SizedBox(
          height: 10.0,
        ),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Pilihan Motor'),
          items: [
            DropdownMenuItem(
              value: 'Honda Scoopy',
              child: Text('Honda Scoopy'),
            ),
            DropdownMenuItem(
              value: 'Honda Vario 125',
              child: Text('Honda Vario 125'),
            ),
          ],
          validator: validateHelm,
          // controller: _hargabeli,
          onSaved: (String? val) {
          _jenisMotor = val;
          }, onChanged: (String? value) { setState(() {}); },
        ),
        const SizedBox(
          height: 10.0,
        ),

        TextFormField(
          decoration: const InputDecoration(labelText: 'Rencana Perjalanan'),
          keyboardType: TextInputType.text,
          validator: validateRencanaPerjalanan,
          // controller: _hargabeli,
          onSaved: (String? val) {
            _rencanaPerjalanan = val;
          }, onChanged: (String? value) { setState(() {}); },
        ),
        const SizedBox(
          height: 20.0,
        ),
        ElevatedButton(
          onPressed: _validateInputs,
          child: const Text('Kirim'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            // primaryColor: Colors.white,
            minimumSize: Size(380.0, 44.0), // Set width and height of the button here
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0.0), // Set border radius here
            ),
          ),
        )
      ],
    );
  }
  String? validateNama(String? value) {
    if (value!.isEmpty) {
      return 'Nama Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateAlamat(String? value) {
    if (value!.isEmpty) {
      return 'Alamat Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateNoWA(String? value) {
    if (value!.isEmpty) {
      return 'No Whatsapp tidak boleh kosong';
    }
    else {
      return null;
    }
  }

  String? validateNoTelp(String? value) {
    if (value!.isEmpty) {
      return 'No Telepon Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateSyarat(String? value) {
    if (value!.isEmpty) {
      return 'Persyaratan Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateTglSewa(String? value) {
    if (value!.isEmpty) {
      return 'Tanggal Sewa Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateJamSewa(String? value) {
    if (value!.isEmpty) {
      return 'Jam Sewa Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateTglKembali(String? value) {
    if (value!.isEmpty) {
      return 'Tanggal Pengembalian Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateJamKembali(String? value) {
    if (value!.isEmpty) {
      return 'Jam Pengembalian Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateLokAntar(String? value) {
    if (value!.isEmpty) {
      return 'Lokasi Pengantaran Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateLokKembali(String? value) {
    if (value!.isEmpty) {
      return 'Lokasi Pengembalian Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateHelm(String? value) {
    if (value!.isEmpty) {
      return 'Silahkan pilih fasilitas yang tersedia';
    }
    else {
      return null;
    }
  }

  String? validatejasHujan(String? value) {
    if (value!.isEmpty) {
      return 'Silahkan pilih fasilitas yang tersedia';
    }
    else {
      return null;
    }
  }

  String? validateJenisMotor(String? value) {
    if (value!.isEmpty) {
      return 'Jenis Motor Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }

  String? validateRencanaPerjalanan(String? value) {
    if (value!.isEmpty) {
      return 'Rencana Perjalanan Tidak Boleh Kosong';
    }
    else {
      return null;
    }
  }


// String? validateEmail(String? value) {
//   String pattern =
//       r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
//   RegExp regex = RegExp(pattern);
//   if (value!.isEmpty) {
//     return 'Email cannot be empty';
//   }
//   if (!regex.hasMatch(value)) {
//     return 'Enter Valid Email';
//   } else {
//     return null;
//   }
// }
}
