import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_rent/utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';
import 'package:go_rent/popup-menu.dart';
import 'package:go_rent/reservasi.dart';

class home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 396;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: ClipRect(
        child: SingleChildScrollView(
          child: Container(
            // homebqF (101:2)
            width: double.infinity,
            height: 1159 * fem,
            decoration: BoxDecoration(
              color: Color(0xffffffff),
            ),
            child: Stack(
              children: <Widget>[
                Expanded(
                  // group2U1s (105:280)
                  // left: 0 * fem,
                  // top: 0 * fem,
                  child: Container(
                    width: 393 * fem,
                    height: 429 * fem,
                    child: Stack(
                      children: [
                        Positioned(
                          // rectangle1LJy (102:3)
                          left: 0 * fem,
                          top: 0 * fem,
                          child: Align(
                            child: SizedBox(
                              width: 393 * fem,
                              height: 429 * fem,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment(-0.366, -0.52),
                                    end: Alignment(1, 1),
                                    colors: <Color>[
                                      Color(0xff57b8ff),
                                      Color(0xff83ffe8)
                                    ],
                                    stops: <double>[0, 1],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          // scooter26842201wpZ (117:2)
                          left: 87.7766723633 * fem,
                          top: 61 * fem,
                          child: Align(
                            child: SizedBox(
                              width: 305.22 * fem,
                              height: 303 * fem,
                              child: Image.asset(
                                'assets/images/scooter.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          // pusatsewamotordiyogyakartaeU5 (104:164)
                          left: 22.9416503906 * fem,
                          top: 226 * fem,
                          child: Align(
                            child: SizedBox(
                              width: 202 * fem,
                              height: 16 * fem,
                              child: Text(
                                'Pusat Sewa Motor di Yogyakarta',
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
                          // rentalmotor65B (138:36)
                          left: 22.9416503906 * fem,
                          top: 124 * fem,
                          child: Align(
                            child: SizedBox(
                              width: 79 * fem,
                              height: 16 * fem,
                              child: Text(
                                'Rental Motor',
                                style: SafeGoogleFont(
                                  'Inter',
                                  fontSize: 13 * ffem,
                                  fontWeight: FontWeight.w400,
                                  height: 1.2125 * ffem / fem,
                                  color: Color(0xffffffff),
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          // frame86MG1 (223:649)
                          left: 19 * fem,
                          top: 54 * fem,
                          child: Container(
                            width: 158.59 * fem,
                            height: 65.59 * fem,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  // circleiconsmotorcycle1F6V (138:35)
                                  margin: EdgeInsets.fromLTRB(
                                      0 * fem, 0 * fem, 13 * fem, 0 * fem),
                                  width: 65.59 * fem,
                                  height: 65.59 * fem,
                                  child: Image.asset(
                                    'assets/images/ikon.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Container(
                                  // gorent72D (138:134)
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
                          // explorejogjakartawithusZuo (138:61)
                          left: 22 * fem,
                          top: 147 * fem,
                          child: Align(
                            child: SizedBox(
                              width: 346 * fem,
                              height: 73 * fem,
                              child: Text(
                                'Explore Jogjakarta With Us',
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
                          left: 22 * fem,
                          top: 280 * fem,
                          child: TextButton(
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
                                  10 * fem, 10 * fem, 17 * fem, 10 * fem),
                              width: 140 * fem,
                              height: 44 * fem,
                              decoration: BoxDecoration(
                                border: Border.all(color: Color(0xffffffff)),
                                borderRadius: BorderRadius.circular(25 * fem),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    // mingcutedownfillJku (I173:202;173:191)
                                    margin: EdgeInsets.fromLTRB(
                                        0 * fem, 0 * fem, 11 * fem, 0 * fem),
                                    width: 24 * fem,
                                    height: 24 * fem,
                                    child: Image.asset(
                                      'assets/images/mingcute_down-fill.png',
                                      width: 24 * fem,
                                      height: 24 * fem,
                                    ),
                                  ),
                                  Center(
                                    // reservasiayK (I173:202;173:195)
                                    child: Text(
                                      'Reservasi',
                                      textAlign: TextAlign.center,
                                      style: SafeGoogleFont(
                                        'Inter',
                                        fontSize: 17 * ffem,
                                        height: 1.2125 * ffem / fem,
                                        color: Color(0xffffffff),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          // mingcutemenufilltDK (208:205)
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
                                  'assets/images/mingcute_menu-fill.png',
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
                  // group1ZqF (105:278)
                  left: 22 * fem,
                  top: 344 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        32 * fem, 79 * fem, 26 * fem, 78 * fem),
                    width: 349 * fem,
                    height: 772 * fem,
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
                          // autogroupqh1o5h7 (JzaoBy9b5WKo3u6Ad8qh1o)
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 29 * fem, 40 * fem),
                          width: double.infinity,
                          height: 123 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // autogroupharboND (JzaoPxobwav6VMD9ZVHARB)
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 23 * fem, 60 * fem),
                                padding: EdgeInsets.fromLTRB(19.69 * fem,
                                    19.69 * fem, 19.69 * fem, 19.69 * fem),
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  borderRadius:
                                  BorderRadius.circular(31.5 * fem),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x3f000000),
                                      offset: Offset(0 * fem, 5 * fem),
                                      blurRadius: 2.5 * fem,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  // vectors7B (173:209)
                                  child: SizedBox(
                                    width: 23.63 * fem,
                                    height: 23.63 * fem,
                                    child: Image.asset(
                                      'assets/images/smile.png',
                                      width: 23.63 * fem,
                                      height: 23.63 * fem,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                // autogroup7utznV3 (JzaoUiAh7jz1Jt6FBW7utZ)
                                height: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      // professionalservisevLM (105:244)
                                      margin: EdgeInsets.fromLTRB(
                                          0 * fem, 0 * fem, 0 * fem, 23 * fem),
                                      child: Text(
                                        'Professional Service',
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
                                      // seluruhteamrentalmotortentunya (105:245)
                                      constraints: BoxConstraints(
                                        maxWidth: 176 * fem,
                                      ),
                                      child: Text(
                                        'Seluruh team Rental  motor tentunya berpengalaman di bidangmya, kami akan memberikan pelayanan yang terbaik',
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
                          // autogroupgbbbUFP (JzaogsV6YjofwA6sxwgBbB)
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 2 * fem, 38 * fem),
                          width: double.infinity,
                          height: 127 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // autogroupbi5koHf (JzaoosHSPHV1mqWHWebi5K)
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 22 * fem, 60 * fem),
                                padding: EdgeInsets.fromLTRB(
                                    18 * fem, 19 * fem, 18 * fem, 17 * fem),
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  borderRadius:
                                  BorderRadius.circular(31.5 * fem),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x3f000000),
                                      offset: Offset(0 * fem, 5 * fem),
                                      blurRadius: 2.5 * fem,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  // moneybillone590261tpu (105:265)
                                  child: SizedBox(
                                    width: 27 * fem,
                                    height: 27 * fem,
                                    child: Image.asset(
                                      'assets/images/duit.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                // autogroupjfmfpyT (JzaoscgC9wAjUR3U48jfmF)
                                height: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      // lowcostZRF (105:266)
                                      margin: EdgeInsets.fromLTRB(
                                          1 * fem, 0 * fem, 0 * fem, 27 * fem),
                                      child: Text(
                                        'Low Cost',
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
                                      // hargalayananyangrentalmotorber (105:267)
                                      constraints: BoxConstraints(
                                        maxWidth: 204 * fem,
                                      ),
                                      child: Text(
                                        'Harga layanan yang rental motor berikan sangat kompetitif dengan tetap mengutamakan kualitas, bagi wisatawan maupun mahasiswa jogja',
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
                          // autogroupwyx3kEq (Jzap2SkpEaP6NBF3uowyX3)
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 0 * fem, 48 * fem),
                          width: double.infinity,
                          height: 112 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // autogroupahndGDB (JzapASXVUdSdKozNY3aHnd)
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 1 * fem, 22 * fem, 0 * fem),
                                width: 63 * fem,
                                height: 64 * fem,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      // ellipse3nBX (105:281)
                                      left: 0 * fem,
                                      top: 0 * fem,
                                      child: Align(
                                        child: SizedBox(
                                          width: 63 * fem,
                                          height: 63 * fem,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(
                                                  31.5 * fem),
                                              color: Color(0xffffffff),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color(0x3f000000),
                                                  offset:
                                                  Offset(0 * fem, 5 * fem),
                                                  blurRadius: 2.5 * fem,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      // ellipse4rhB (107:442)
                                      left: 0 * fem,
                                      top: 1 * fem,
                                      child: Align(
                                        child: SizedBox(
                                          width: 63 * fem,
                                          height: 63 * fem,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(
                                                  31.5 * fem),
                                              color: Color(0xffffffff),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color(0x3f000000),
                                                  offset:
                                                  Offset(0 * fem, 5 * fem),
                                                  blurRadius: 2.5 * fem,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      // emptyfileiconicons1kXf (105:275)
                                      left: 18 * fem,
                                      top: 19 * fem,
                                      child: Align(
                                        child: SizedBox(
                                          width: 27 * fem,
                                          height: 27 * fem,
                                          child: Image.asset(
                                            'assets/images/file.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                // autogroupre7pFDX (JzapF74PNKtrYvveEWre7P)
                                height: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      // vehiclecertificateYyK (105:272)
                                      margin: EdgeInsets.fromLTRB(
                                          1 * fem, 0 * fem, 0 * fem, 27 * fem),
                                      child: Text(
                                        'Vehicle Certificate',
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
                                      // faktoryangpalingpentingsemuase (105:271)
                                      constraints: BoxConstraints(
                                        maxWidth: 206 * fem,
                                      ),
                                      child: Text(
                                        'Faktor yang paling penting semua sepeda motor dilengkapi STNK dengan pajak hidup sesuai masa berlaku',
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
                          // autogroupl8ofhjj (JzapR1wY8w76A4Qy6GL8oF)
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 5 * fem, 0 * fem),
                          width: double.infinity,
                          height: 127 * fem,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // autogroupkskqzTw (JzapWbca9gKpuikKwikskq)
                                margin: EdgeInsets.fromLTRB(
                                    0 * fem, 0 * fem, 22 * fem, 60 * fem),
                                padding: EdgeInsets.fromLTRB(
                                    18 * fem, 19 * fem, 18 * fem, 17 * fem),
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  borderRadius:
                                  BorderRadius.circular(31.5 * fem),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x3f000000),
                                      offset: Offset(0 * fem, 5 * fem),
                                      blurRadius: 2.5 * fem,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  // settingsiconicons1dWu (135:311)
                                  child: SizedBox(
                                    width: 27 * fem,
                                    height: 27 * fem,
                                    child: Image.asset(
                                      'assets/images/settings.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                // autogroupferhZfT (Jzapa1gYnVYpEeWCo2fErH)
                                height: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      // vehiclemaintenanceuUR (107:445)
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
                                      // kamimemilikiteammaintencenjadi (107:444)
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
      ),
    );
  }
}
