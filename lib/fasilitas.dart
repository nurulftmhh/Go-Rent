import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';
import 'package:go_rent/popup-menu.dart';

class Fasilitas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 396;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          height: 1159 * fem,
          decoration: BoxDecoration(
            color: Color(0xffffffff),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0 * fem,
                top: 0 * fem,
                child: Container(
                  width: 393 * fem,
                  height: 429 * fem,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(-0.366, -0.52),
                      end: Alignment(1, 1),
                      colors: <Color>[Color(0xff57b8ff), Color(0xff83ffe8)],
                      stops: <double>[0, 1],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 22.9416503906 * fem,
                        top: 60 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 337.14 * fem,
                            height: 308 * fem,
                            child: Opacity(
                              opacity: 0.5,
                              child: Image.asset(
                                'assets/images/electric-motor-1.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 22.9416503906 * fem,
                        top: 226 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 202 * fem,
                            height: 32 * fem,
                            child: Text(
                              'Ini Fasilitas Yang Anda Dapatkan di Rental Motor',
                              style: SafeGoogleFont(
                                'Inter',
                                fontSize: 13 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.2125 * ffem / fem,
                                color: Color(0xffffffff),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 19 * fem,
                        top: 54 * fem,
                        child: Container(
                          width: 158.59 * fem,
                          height: 65.59 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 13 * fem, 0 * fem),
                                width: 65.59 * fem,
                                height: 65.59 * fem,
                                child: Image.asset(
                                  'assets/images/circle-icons-motorcycle-1-8N1.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 1 * fem, 0 * fem, 0 * fem),
                                child: Text(
                                  'Go-Rent',
                                  style: SafeGoogleFont(
                                    'Inter',
                                    fontSize: 20 * ffem,
                                    height: 1.2125 * ffem / fem,
                                    color: Color(0xffffffff),
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 22 * fem,
                        top: 147 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 116 * fem,
                            height: 37 * fem,
                            child: Text(
                              'Fasilitas',
                              style: SafeGoogleFont(
                                'Inter',
                                fontSize: 30 * ffem,
                                height: 1.2125 * ffem / fem,
                                color: Color(0xffffffff),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 330 * fem,
                        top: 71 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 41 * fem,
                            height: 32 * fem,
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Scene()));
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                              ),
                              child: Image.asset(
                                'assets/images/mingcute-menu-fill-GUV.png',
                                width: 41 * fem,
                                height: 32 * fem,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 22 * fem,
                top: 343 * fem,
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                      37 * fem, 25 * fem, 21 * fem, 70 * fem),
                  width: 349 * fem,
                  height: 793 * fem,
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(20 * fem),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x3f000000),
                        offset: Offset(0 * fem, 4 * fem),
                        blurRadius: 2 * fem,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 15 * fem, 42 * fem),
                        child: Text(
                          'Complete Facilities',
                          style: SafeGoogleFont(
                            'Inter',
                            fontSize: 17 * ffem,
                            fontWeight: FontWeight.w700,
                            height: 1.2125 * ffem / fem,
                            color: Color(0xff000000),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 10 * fem, 47 * fem),
                        width: double.infinity,
                        height: 108 * fem,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 0 * fem, 23 * fem, 45 * fem),
                              padding: EdgeInsets.fromLTRB(
                                  23 * fem, 24 * fem, 22 * fem, 23 * fem),
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(31.5 * fem),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x3f000000),
                                    offset: Offset(0 * fem, 5 * fem),
                                    blurRadius: 2.5 * fem,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 18 * fem,
                                  height: 16 * fem,
                                  child: Image.asset(
                                    'assets/images/tabler-helmet.png',
                                    width: 18 * fem,
                                    height: 16 * fem,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.fromLTRB(
                                        0 * fem, 0 * fem, 0 * fem, 23 * fem),
                                    child: Text(
                                      'Dua Helm SNI',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 17 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth: 195 * fem,
                                    ),
                                    child: Text(
                                      'Seluruh unit motor Rental Motor dirawat secara berkala untuk memastikan kenyamanan dan keamanan ketika berkendara',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 13 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 0 * fem, 53 * fem),
                        width: double.infinity,
                        height: 112 * fem,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 0 * fem, 22 * fem, 45 * fem),
                              padding: EdgeInsets.fromLTRB(
                                  18 * fem, 21 * fem, 17 * fem, 21 * fem),
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(31.5 * fem),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x3f000000),
                                    offset: Offset(0 * fem, 5 * fem),
                                    blurRadius: 2.5 * fem,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 28 * fem,
                                  height: 21 * fem,
                                  child: Image.asset(
                                    'assets/images/group.png',
                                    width: 28 * fem,
                                    height: 21 * fem,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.fromLTRB(
                                        1 * fem, 0 * fem, 0 * fem, 27 * fem),
                                    child: Text(
                                      'Free Delivery and Pickup',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 17 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth: 206 * fem,
                                    ),
                                    child: Text(
                                      'Faktor yang paling penting semua sepeda motor di lengkapi STNK dengan pajak hidup sesuai masa berlaku',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 13 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 2 * fem, 61 * fem),
                        width: double.infinity,
                        height: 127 * fem,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 1 * fem, 22 * fem, 0 * fem),
                              width: 63 * fem,
                              height: 64 * fem,
                              child: Image.asset(
                                'assets/images/auto-group-cvrb.png',
                                width: 63 * fem,
                                height: 64 * fem,
                              ),
                            ),
                            Container(
                              height: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.fromLTRB(
                                        1 * fem, 0 * fem, 0 * fem, 27 * fem),
                                    child: Text(
                                      'Dua Jas Hujan',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 17 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth: 204 * fem,
                                    ),
                                    child: Text(
                                      'Harga layanan yang Rental Motor berikan sangat kompetitif dengan tetap mengutamakan kualitas, bagi wisatawan maupun mahasiswa jogja',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 13 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 5 * fem, 0 * fem),
                        width: double.infinity,
                        height: 127 * fem,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 0 * fem, 22 * fem, 60 * fem),
                              padding: EdgeInsets.fromLTRB(
                                  20 * fem, 20 * fem, 19.38 * fem, 19.38 * fem),
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(31.5 * fem),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x3f000000),
                                    offset: Offset(0 * fem, 5 * fem),
                                    blurRadius: 2.5 * fem,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 23.63 * fem,
                                  height: 23.63 * fem,
                                  child: Image.asset(
                                    'assets/images/vector.png',
                                    width: 23.63 * fem,
                                    height: 23.63 * fem,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.fromLTRB(
                                        1 * fem, 0 * fem, 0 * fem, 27 * fem),
                                    child: Text(
                                      'Vehicle Maintenance',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 17 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      maxWidth: 201 * fem,
                                    ),
                                    child: Text(
                                      'Kami memiliki team Maintencen. Jadi Seluruh unit motor Renta dirawat secara berkala untuk memastikan kenyamanan dan keamanan ketika berkendara',
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 13 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xff000000),
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 326 * fem,
                top: 1000 * fem,
                child: GestureDetector(
                  onTap: () async {
                    if (await canLaunch('https://web.whatsapp.com')) {
                      await launch('https://wa.me/6285843672847',
                          webOnlyWindowName: '_blank');
                    } else {
                      print('Could not launch the URL');
                    }
                  },
                  child: Align(
                    child: SizedBox(
                      width: 70 * fem,
                      height: 70 * fem,
                      child: Image.asset(
                        'assets/images/wa.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
