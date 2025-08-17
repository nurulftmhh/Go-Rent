import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'home.dart';
import 'package:go_rent/daftarmahasiswa.dart';
import 'package:go_rent/wisatawan.dart';
import 'package:go_rent/fasilitas.dart';
import 'package:go_rent/syarat.dart';
import 'package:go_rent/reservasi.dart';
import 'package:go_rent/profile.dart';
import 'package:go_rent/page1.dart';

class Scene extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 310;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: Container(
        padding: EdgeInsets.fromLTRB(0 * fem, 20 * fem, 0 * fem, 20 * fem),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-0.784, -0.075),
            end: Alignment(1.106, 1.64),
            colors: <Color>[Color(0xff57b8ff), Color(0xff83ffe8)],
            stops: <double>[0, 1],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(
                  113 * fem, 0 * fem, 26.54 * fem, 25 * fem),
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.fromLTRB(
                        0 * fem, 0 * fem, 54 * fem, 0 * fem),
                    child: Text(
                      'MENU',
                      style: SafeGoogleFont(
                        'Inter',
                        fontSize: 28 * ffem,
                        fontWeight: FontWeight.w700,
                        height: 1.212 * ffem / fem,
                        color: Color(0xffffffff),
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(
                        0 * fem, 1.56 * fem, 0 * fem, 0 * fem),
                    width: 32.46 * fem,
                    height: 22.56 * fem,
                    child: GestureDetector(
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => home()));
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 0 * fem, 11 * fem, 0 * fem),
                              width: 24 * fem,
                              height: 24 * fem,
                              child: Image.asset(
                                'assets/images/vector-MxZ.png',
                                width: 32.46 * fem,
                                height: 22.56 * fem,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              width: 800 * fem,
              height: 700 * fem,
              child: Stack(
                children: [
                  Positioned(
                    left: 0 * fem,
                    top: 134.8125 * fem,
                    child: Align(
                      child: SizedBox(
                        width: 347.96 * fem,
                        height: 393.91 * fem,
                        child: Opacity(
                          opacity: 0.5,
                          child: Image.asset(
                            'assets/images/emojione-motor-scooter.png',
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    // frame14qoK (192:299)
                    left: 10 * fem,
                    top: 0 * fem,
                    child: Container(
                      width: 290 * fem,
                      height: 384 * fem,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => home()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  10 * fem, 15.5 * fem, 10 * fem, 15.5 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Text(
                                'Home',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 14 * ffem,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xff6a6a6a),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Fasilitas()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  10 * fem, 15.5 * fem, 10 * fem, 15.5 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Text(
                                'Fasilitas',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 14 * ffem,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xff6a6a6a),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  8 * fem, 12 * fem, 8 * fem, 12 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x0c000000),
                                    offset: Offset(0 * fem, 45 * fem),
                                    blurRadius: 20 * fem,
                                  ),
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Price List',
                                    style: SafeGoogleFont(
                                      'Inter',
                                      fontSize: 14 * ffem,
                                      fontWeight: FontWeight.w500,
                                      height: 1.2125 * ffem / fem,
                                      color: Color(0xff6a6a6a),
                                    ),
                                  ),
                                  Spacer(), // Push the dropdown button to the right
                                  DropdownButton(
                                    items: [
                                      DropdownMenuItem<String>(
                                        value: 'Mahasiswa',
                                        child: Text('Price Mahasiswa'),
                                      ),
                                      DropdownMenuItem<String>(
                                        value: 'Wisatawan',
                                        child: Text('Price Wisatawan'),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      if (value == 'Mahasiswa') {
                                        Navigator.push(context,
                                            MaterialPageRoute(
                                                builder: (context) {
                                                  return Mhs();
                                                }));
                                      }
                                      if (value == 'Wisatawan') {
                                        Navigator.push(context,
                                            MaterialPageRoute(
                                                builder: (context) {
                                                  return Wisatawan();
                                                }));
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Syarat()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  10 * fem, 15.5 * fem, 10 * fem, 15.5 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Text(
                                'Syarat Ketentuan',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 14 * ffem,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xff6a6a6a),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => FormReservasi()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  10 * fem, 15.5 * fem, 10 * fem, 15.5 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Text(
                                'Reservasi',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 14 * ffem,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xff6a6a6a),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Settings()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              padding: EdgeInsets.fromLTRB(
                                  10 * fem, 15.5 * fem, 10 * fem, 15.5 * fem),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xffe1e1e1),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Text(
                                'Profile',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 14 * ffem,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xff6a6a6a),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8 * fem,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Page1()));
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            child: Container(
                              width: double.infinity,
                              height: 38 * fem,
                              decoration: BoxDecoration(
                                color: Color(0xffff2b2b),
                                borderRadius: BorderRadius.circular(12 * fem),
                              ),
                              child: Center(
                                child: Text(
                                  'Log Out',
                                  textAlign: TextAlign.center,
                                  style: SafeGoogleFont(
                                    'Inter',
                                    fontSize: 14 * ffem,
                                    fontWeight: FontWeight.w700,
                                    height: 1.2125 * ffem / fem,
                                    color: Color(0xffffffff),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
