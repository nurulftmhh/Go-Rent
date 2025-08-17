import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:go_rent/reservasi.dart';
import 'package:go_rent/home.dart';
import 'package:intl/intl.dart';

class Pesanan extends StatelessWidget {
  final String apiUrl = "http://localhost/api/read_reservasi.php";

  Future<List<dynamic>> _fecthDataUsers() async {
    var result = await http.get(Uri.parse(apiUrl));
    return json.decode(result.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'RINCIAN SEWA GO-RENT',
                  style: TextStyle(fontSize: 20.0, fontFamily: 'Plus Jakarta Sans', fontWeight:FontWeight.w600, color : Colors.blue),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              child: FutureBuilder<List<dynamic>>(
                future: _fecthDataUsers(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                      padding: EdgeInsets.all(10),
                      itemCount: snapshot.data.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Card(
                          elevation: 8,
                          margin: new EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                          child: Container(
                            padding: EdgeInsets.all(12), // Add padding for text alignment
                            alignment: Alignment.centerLeft, // Center text within container
                            decoration: BoxDecoration(color: Colors.white),
                            child: ListTile(
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the left
                                children: [
                                  Text("DATA PENYEWA", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  Text("Nama Lengkap : " + snapshot.data[index]['nama_lengkap'].toString()),
                                  Text("Alamat : " + snapshot.data[index]['alamat'].toString()),
                                  Text("No WA : " + snapshot.data[index]['no_wa'].toString()),
                                  Text("No Telepon : " + snapshot.data[index]['no_telp'].toString()),
                                  Text(" "),
                                  Text("PENYEWAAN & FASILITAS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  Text("Persyaratan : " + snapshot.data[index]['syarat'].toString()),
                                  Text("Tanggal Sewa : " + snapshot.data[index]['tgl_sewa'].toString()),
                                  Text("Jam Sewa : " + snapshot.data[index]['jam_sewa'].toString()),
                                  Text("Tanggal Pengembalian : " + snapshot.data[index]['tgl_pengembalian'].toString()),
                                  Text("Jam Pengembalian : " + snapshot.data[index]['jam_pengembalian'].toString()),
                                  Text("Lokasi Pengantaran : " + snapshot.data[index]['lok_antar'].toString()),
                                  Text("Lokasi Pengambilan : " + snapshot.data[index]['lok_pengembalian'].toString()),
                                  Text("Jumlah Helm : " + snapshot.data[index]['helm'].toString()),
                                  Text("Jas Hujan : " + snapshot.data[index]['jas_hujan'].toString()),
                                  Text("Pilihan Motor : " + snapshot.data[index]['jenis_motor'].toString()),
                                  Text("Rencana Perjalanan : " + snapshot.data[index]['rencana_perjalanan'].toString()),
                                  Text(" "),
                                  Text(
                                    '* Akan segera dihubungi oleh admin untuk verifikasi dan invoice penyewaan',
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 20.0,
                                  ),
                                  ElevatedButton( // Repositioned the button here
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => home()),
                                      );
                                    },
                                    child: const Text('Kembali', style: TextStyle(color: Colors.white),),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      minimumSize: Size(380.0, 44.0), // Set width and height
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(0.0), // Remove rounded corners
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
