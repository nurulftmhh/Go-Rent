import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:go_rent/profile.dart';

class notif extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: Container(
        // notifDQ1 (239:223)
        padding: EdgeInsets.fromLTRB(20 * fem, 59 * fem, 20 * fem, 450 * fem),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffffffff)),
          color: Color(0xffffffff),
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
                  // autogrouptyqfeER (Jzcmr1SHajL47pGtsBtyqf)
                  margin: EdgeInsets.fromLTRB(
                      0 * fem, 0 * fem, 119.97 * fem, 11 * fem),
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.fromLTRB(
                            0 * fem, 0 * fem, 97.47 * fem, 3.66 * fem),
                        width: 21.5 * fem,
                        height: 18.85 * fem,
                        child: GestureDetector(
                          onTap: () {
                            // Navigate to the desired page here
                            // For example, to navigate to a page called 'SecondPage'
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Settings()),
                            );
                          },
                          child: Image.asset(
                            'assets/images/eva-arrow-back-fill-UsX.png',
                            width: 21.5 * fem,
                            height: 18.85 * fem,
                          ),
                        ),
                      ),
                      Text(
                        // notifikasieNq (239:231)
                        'Notifikasi',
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
                  margin: EdgeInsets.fromLTRB(
                      25.47 * fem, 0 * fem, 26.47 * fem, 183 * fem),
                  width: double.infinity,
                  height: 90 * fem,
                  child: Stack(
                    children: [
                      Positioned(
                        // frame936Eq (239:224)
                        left: 0 * fem,
                        top: 0 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 290 * fem,
                            height: 90 * fem,
                            child: Image.asset(
                              'assets/images/frame-93.png',
                              width: 290 * fem,
                              height: 90 * fem,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 67 * fem,
                        top: 27 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 136 * fem,
                            height: 24 * fem,
                            child: Text(
                              'Tahun Baru Promo',
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 20 * ffem,
                                fontWeight: FontWeight.w500,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xff373737),
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        // lebaranpromodijaminketagihanui (239:246)
                        left: 67 * fem,
                        top: 55 * fem,
                        child: Align(
                          child: SizedBox(
                            width: 176 * fem,
                            height: 15 * fem,
                            child: Text(
                              'Tahun Baru Promo dijamin ketagihan',
                              style: SafeGoogleFont(
                                'Roboto',
                                fontSize: 12 * ffem,
                                fontWeight: FontWeight.w300,
                                height: 1.1725 * ffem / fem,
                                color: Color(0xff373737),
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
                  // frame97nWy (239:238)
                  margin: EdgeInsets.fromLTRB(
                      235.47 * fem, 0 * fem, 105.47 * fem, 0 * fem),
                  width: double.infinity,
                  height: 6 * fem,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
