import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:go_rent/profile.dart';

class acc extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: Container(
        // accDcZ (239:96)
        width: double.infinity,
        height: 852 * fem,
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
            child: Stack(
              children: [
                Positioned(
                  // frame93eSy (239:140)
                  left: 46 * fem,
                  top: 198 * fem,
                  child: Container(
                    width: 100 * fem,
                    height: 19 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 48 * fem, 0 * fem),
                          child: Text(
                            'Nama ',
                            style: SafeGoogleFont(
                              'Roboto',
                              fontSize: 16 * ffem,
                              fontWeight: FontWeight.w500,
                              height: 1.1725 * ffem / fem,
                              color: Color(0xff373737),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        Text(
                          ':',
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff373737),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 46 * fem,
                  top: 286 * fem,
                  child: Container(
                    width: 98 * fem,
                    height: 19 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 26 * fem, 0 * fem),
                          child: Text(
                            'Deskripsi',
                            style: SafeGoogleFont(
                              'Roboto',
                              fontSize: 16 * ffem,
                              fontWeight: FontWeight.w500,
                              height: 1.1725 * ffem / fem,
                              color: Color(0xff373737),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        Text(
                          ':',
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff000000),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 46 * fem,
                  top: 373 * fem,
                  child: Container(
                    width: 98 * fem,
                    height: 19 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 53 * fem, 0 * fem),
                          child: Text(
                            'Email',
                            style: SafeGoogleFont(
                              'Roboto',
                              fontSize: 16 * ffem,
                              fontWeight: FontWeight.w500,
                              height: 1.1725 * ffem / fem,
                              color: Color(0xff373737),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        Text(
                          ':',
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff373737),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 45 * fem,
                  top: 227 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        10 * fem, 15 * fem, 10 * fem, 15 * fem),
                    width: 290 * fem,
                    height: 48 * fem,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000)),
                    ),
                    child: Text(
                      'nurul',
                      style: SafeGoogleFont(
                        'Roboto',
                        fontSize: 15 * ffem,
                        fontWeight: FontWeight.w500,
                        height: 1.1725 * ffem / fem,
                        color: Color(0xff373737),
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 45 * fem,
                  top: 315 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        10 * fem, 12.5 * fem, 10 * fem, 11.5 * fem),
                    width: 290 * fem,
                    height: 48 * fem,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000)),
                    ),
                    child: Text(
                      'Pelajar',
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
                Positioned(
                  left: 45 * fem,
                  top: 402 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        10 * fem, 12.5 * fem, 10 * fem, 11.5 * fem),
                    width: 290 * fem,
                    height: 48 * fem,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000)),
                    ),
                    child: Text(
                      'nurul@gmail.com',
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
                Positioned(
                  left: 46 * fem,
                  top: 460 * fem,
                  child: Container(
                    width: 97 * fem,
                    height: 19 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 5 * fem, 0 * fem),
                          child: Text(
                            'No. Telepon',
                            style: SafeGoogleFont(
                              'Roboto',
                              fontSize: 16 * ffem,
                              fontWeight: FontWeight.w500,
                              height: 1.1725 * ffem / fem,
                              color: Color(0xff373737),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        Text(
                          ':',
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff373737),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 46 * fem,
                  top: 489 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        10 * fem, 12.5 * fem, 10 * fem, 11.5 * fem),
                    width: 290 * fem,
                    height: 48 * fem,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000)),
                    ),
                    child: Text(
                      '083893755170',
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
                Positioned(
                  left: 46 * fem,
                  top: 547 * fem,
                  child: Container(
                    width: 97 * fem,
                    height: 19 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 21 * fem, 0 * fem),
                          child: Text(
                            'Password',
                            style: SafeGoogleFont(
                              'Roboto',
                              fontSize: 16 * ffem,
                              fontWeight: FontWeight.w500,
                              height: 1.1725 * ffem / fem,
                              color: Color(0xff373737),
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        Text(
                          ':',
                          style: SafeGoogleFont(
                            'Roboto',
                            fontSize: 16 * ffem,
                            fontWeight: FontWeight.w500,
                            height: 1.1725 * ffem / fem,
                            color: Color(0xff373737),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 46 * fem,
                  top: 576 * fem,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                        10 * fem, 12.5 * fem, 10 * fem, 11.5 * fem),
                    width: 290 * fem,
                    height: 48 * fem,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000)),
                    ),
                    child: Text(
                      '*******',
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
                Positioned(
                  left: 244 * fem,
                  top: 134 * fem,
                  child: Container(
                    width: 24.18 * fem,
                    height: 24.23 * fem,
                  ),
                ),
                Positioned(
                  left: 25.5281982422 * fem,
                  top: 59 * fem,
                  child: Container(
                    width: 213.47 * fem,
                    height: 29 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 33.59 * fem, 2.76 * fem),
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
                              'assets/images/eva-arrow-back-fill-kFX.png',
                              width: 21.5 * fem,
                              height: 18.85 * fem,
                            ),
                          ),
                        ),
                        Text(
                          'Account',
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
                ),
                Positioned(
                  left: 132 * fem,
                  top: 664 * fem,
                  child: Container(
                    width: 120 * fem,
                    height: 39 * fem,
                    decoration: BoxDecoration(
                      color: Color(0xff57b8ff),
                      borderRadius: BorderRadius.circular(8 * fem),
                    ),
                    child: Center(
                      child: Text(
                        'Ubah',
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
                  left: 132 * fem,
                  top: 664 * fem,
                  width: 120 * fem,
                  height: 39 * fem,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Color(0xff57b8ff),
                      padding: EdgeInsets.symmetric(horizontal: 16 * fem),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8 * fem)),
                    ),
                    onPressed: () {
                    },
                    child: Text(
                      'Ubah',
                      style: SafeGoogleFont(
                        'Roboto',
                        fontSize: 16 * ffem,
                        fontWeight: FontWeight.w500,
                        height: 1.1725 * ffem / fem,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 166.515625 * fem,
                  top: 116.515625 * fem,
                  child: Align(
                    child: SizedBox(
                      width: 58.97 * fem,
                      height: 58.97 * fem,
                      child: Image.asset(
                        'assets/images/ph-user-circle-light.png',
                        width: 58.97 * fem,
                        height: 58.97 * fem,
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
