import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:go_rent/profile.dart';

class chat extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: Container(
        padding: EdgeInsets.fromLTRB(25.53 * fem, 59 * fem, 51 * fem, 46 * fem),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffffffff)),
          color: Color(0xffffffff),
          gradient: LinearGradient(
            begin: Alignment(-1.172, -1.188),
            end: Alignment(1, 1),
            colors: <Color>[Color(0xffffffff), Color(0xffffffff)],
            stops: <double>[0, 1],
          ),
        ),
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 21 * fem,
              sigmaY: 21 * fem,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(
                      0 * fem, 0 * fem, 110 * fem, 11 * fem),
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 124.97 * fem, 3.66 * fem),
                        width: 21.5 * fem,
                        height: 18.85 * fem,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Settings()),
                            );
                          },
                          child: Image.asset(
                            'assets/images/eva-arrow-back-fill-wzd.png',
                            width: 21.5 * fem,
                            height: 18.85 * fem,
                          ),
                        ),
                      ),
                      Text(
                        'Chat',
                        textAlign: TextAlign.center,
                        style: SafeGoogleFont(
                          'Roboto',
                          fontSize: 24 * ffem,
                          fontWeight: FontWeight.w500,
                          height: 1.1725 * ffem / fem,
                          color: Color(0xff414141),
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin:
                      EdgeInsets.fromLTRB(0 * fem, 0 * fem, 15 * fem, 10 * fem),
                  padding: EdgeInsets.fromLTRB(
                      14.88 * fem, 14.88 * fem, 47.82 * fem, 8.77 * fem),
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff000000)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 34.87 * fem, 6.1 * fem),
                        width: 38.25 * fem,
                        height: 38.25 * fem,
                        child: Image.asset(
                          'assets/images/ph-user-circle-light-Ytm.png',
                          width: 38.25 * fem,
                          height: 38.25 * fem,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 73 * fem, 5.1 * fem),
                        child: Stack(
                          children: [
                            Text(
                              'Rental',
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 20 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xff373737),
                                decoration: TextDecoration.none,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 1,
                                color:
                                    Color(0xff373737), // Adjust color as needed
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 20.13 * fem, 0 * fem, 0 * fem),
                        width: 24.18 * fem,
                        height: 24.23 * fem,
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(
                      0 * fem, 0 * fem, 75.53 * fem, 10 * fem),
                  width: 240 * fem,
                  height: 48 * fem,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff000000)),
                    borderRadius: BorderRadius.circular(8 * fem),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 10 * fem,
                        top: 12.5 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 194 * fem,
                            height: 24 * fem,
                            child: Text(
                              'Terima Kasih telah memesan',
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 15 * ffem,
                                fontWeight: FontWeight.w400,
                                height: 1.5368750254 * ffem / fem,
                                color: Color(0xff373737),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        // hUy (239:169)
                        left: 202 * fem,
                        top: 32 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 31 * fem,
                            height: 15 * fem,
                            child: Text(
                              '12.00',
                              textAlign: TextAlign.center,
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 12 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xff000000),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(
                      144.47 * fem, 0 * fem, 0 * fem, 82 * fem),
                  width: 120 * fem,
                  height: 48 * fem,
                  decoration: BoxDecoration(
                    color: Color(0xff57b8ff),
                    borderRadius: BorderRadius.circular(8 * fem),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 13 * fem,
                        top: 14.5 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 94 * fem,
                            height: 19 * fem,
                            child: Text(
                              'Sama - sama',
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 16 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xffffffff),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        // DLq (239:172)
                        left: 3 * fem,
                        top: 33 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 31 * fem,
                            height: 15 * fem,
                            child: Text(
                              '12.01',
                              textAlign: TextAlign.center,
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 12 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xff000000),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(
                      235.47 * fem, 0 * fem, 80 * fem, 380 * fem),
                  width: double.infinity,
                  height: 6 * fem,
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(
                      26.47 * fem, 0 * fem, 0 * fem, 0 * fem),
                  padding: EdgeInsets.fromLTRB(
                      11.5 * fem, 13.5 * fem, 12 * fem, 13.5 * fem),
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff000000)),
                    borderRadius: BorderRadius.circular(8 * fem),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 81 * fem, 0 * fem),
                        width: 21 * fem,
                        height: 21 * fem,
                        child: Image.asset(
                          'assets/images/ant-design-smile-outlined.png',
                          width: 21 * fem,
                          height: 21 * fem,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 1 * fem, 82.5 * fem, 0 * fem),
                        child: Text(
                          'Ketik pesan',
                          textAlign: TextAlign.center,
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 12 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff000000),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      Container(
                        width: 19 * fem,
                        height: 16 * fem,
                        child: Image.asset(
                          'assets/images/material-symbols-send-outline.png',
                          width: 19 * fem,
                          height: 16 * fem,
                        ),
                      ),
                    ],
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
