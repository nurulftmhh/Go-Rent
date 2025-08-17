import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';
import 'package:go_rent/popup-menu.dart';

class Syarat extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 396;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
        child: SingleChildScrollView(
      child: Container(
        // syarkenCso (216:81)
        width: double.infinity,
        height: 1159 * fem,
        decoration: BoxDecoration(
          color: Color(0xffffffff),
        ),
        child: Stack(
          children: [
            Positioned(
              // group2unD (216:82)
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
                      // electricmotor18Q5 (216:84)
                      left: 32.9162597656 * fem,
                      top: 81 * fem,
                      child: Align(
                        child: SizedBox(
                          width: 337.14 * fem,
                          height: 308 * fem,
                          child: Opacity(
                            opacity: 0.5,
                            child: Image.asset(
                              'assets/images/electric-motor-1-qW5.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // frame90FDo (223:654)
                      left: 19 * fem,
                      top: 54 * fem,
                      child: Container(
                        width: 158.59 * fem,
                        height: 65.59 * fem,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              // circleiconsmotorcycle194H (216:116)
                              margin: EdgeInsets.fromLTRB(
                                  0 * fem, 0 * fem, 13 * fem, 0 * fem),
                              width: 65.59 * fem,
                              height: 65.59 * fem,
                              child: Image.asset(
                                'assets/images/circle-icons-motorcycle-1-E8D.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Container(
                              // gorentfYR (216:86)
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
                      // syaratdankententuanWow (216:117)
                      left: 22 * fem,
                      top: 147 * fem,
                      child: Align(
                        child: SizedBox(
                          width: 302 * fem,
                          height: 34 * fem,
                          child: Text(
                            'Syarat dan Ketentuan',
                            style: SafeGoogleFont(
                              'Inter',
                              fontSize: 28 * ffem,
                              height: 1.2125 * ffem / fem,
                              color: Color(0xffffffff),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // mingcutemenufillcry (216:118)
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
                              'assets/images/mingcute-menu-fill-JbP.png',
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
              // group1WxM (216:88)
              left: 22 * fem,
              top: 249 * fem,
              child: Container(
                padding:
                    EdgeInsets.fromLTRB(48 * fem, 25 * fem, 50 * fem, 15 * fem),
                width: 349 * fem,
                height: 500 * fem,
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
                      // carapemesananZfj (216:93)
                      margin: EdgeInsets.fromLTRB(
                          3 * fem, 0 * fem, 0 * fem, 29 * fem),
                      child: Text(
                        'Cara Pemesanan',
                        style: SafeGoogleFont(
                          'Inter',
                          fontSize: 20 * ffem,
                          fontWeight: FontWeight.w700,
                          height: 1.2125 * ffem / fem,
                          color: Color(0xff000000),
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    Container(
                      // hubungicustomerservicekamiviaw (216:90)
                      margin: EdgeInsets.fromLTRB(
                          0 * fem, 0 * fem, 0 * fem, 14 * fem),
                      constraints: BoxConstraints(
                        maxWidth: 249 * fem,
                      ),
                      child: Text(
                        'Hubungi customer service kami via Whatsapp\n1. Tentukan tanggal sewa\n2. Isi Form Pemesanan\n3. Verifikasi data Identitas\n4. Pembayaran Tanda Jadi\nInfo tersebut anda berikan untuk proses sewa selama anda berada di kota Yogyakarta.',
                        style: SafeGoogleFont(
                          'Inter',
                          fontSize: 13 * ffem,
                          height: 1.2125 * ffem / fem,
                          color: Color(0xff000000),
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    Container(
                      // jaminanidentitashfT (216:125)
                      margin: EdgeInsets.fromLTRB(
                          0 * fem, 0 * fem, 10 * fem, 32 * fem),
                      child: Text(
                        'Jaminan Identitas',
                        style: SafeGoogleFont(
                          'Inter',
                          fontSize: 20 * ffem,
                          fontWeight: FontWeight.w700,
                          height: 1.2125 * ffem / fem,
                          color: Color(0xff000000),
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth: 253 * fem,
                      ),
                      child: Text(
                        'Persyaratan untuk sewa motor cukup menjaminkan identitas tanpa deposit uang, silahkan pilih satu saja identitas di bawah ini:\n\n1. KTP \n2. KTM Aktif\n\nHarus Identitas Asli bukan Fotocopy\nSelain persyaratan tersebut kami mewajibkan setiap penyewa\nwajib kami foto untuk dokumentasi SAH dalam serah terima kendaraan.',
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
            ),
            Positioned(
              left: 326 * fem,
              top: 600 * fem,
              child: GestureDetector(
                onTap: () async {
                  if (await canLaunch('https://web.whatsapp.com')) {
                    await launch('https://wa.me/6283893755170',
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
