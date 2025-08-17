import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'utils.dart';
import 'package:go_rent/popup-menu.dart';
import 'package:go_rent/acc.dart';
import 'package:go_rent/chat.dart';
import 'package:go_rent/notif.dart';
import 'package:go_rent/pesan.dart';

class Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double baseWidth = 393;
    double fem = MediaQuery.of(context).size.width / baseWidth;
    double ffem = fem * 0.97;
    return Container(
      width: double.infinity,
      child: Container(
        width: double.infinity,
        height: 852 * fem,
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
            child: Stack(
              children: [
                Positioned(
                  left: 110.8461532593 * fem,
                  top: 119.1185302734 * fem,
                  child: Container(
                    width: 262 * fem,
                    height: 28.04 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 195.82 * fem, 0 * fem),
                          child: Text(
                            'nurul',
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
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 110.8461532593 * fem,
                  top: 154.4501953125 * fem,
                  child: Align(
                    child: SizedBox(
                      width: 53 * fem,
                      height: 19 * fem,
                      child: Text(
                        'Pelajar',
                        style: SafeGoogleFont(
                          'Roboto',
                          fontSize: 12 * ffem,
                          fontWeight: FontWeight.w400,
                          height: 1.536875089 * ffem / fem,
                          color: Color(0xff373737),
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  // autogroup2m81ypq (Jzcjc9zzBLCp8Bakdv2m81)
                  left: 25.5282058716 * fem,
                  top: 223.0947265625 * fem,
                  child: Container(
                    width: 347.32 * fem,
                    height: 37.17 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          // mdiaccountWZs (223:1353)
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 27.54 * fem, 0.83 * fem),
                          width: 21.5 * fem,
                          height: 21.54 * fem,
                          child: Image.asset(
                            'assets/images/mdi-account.png',
                            width: 21.5 * fem,
                            height: 21.54 * fem,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => acc()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Container(
                            width: 298.28 * fem,
                            height: double.infinity,
                            child: Stack(
                              children: [
                                Positioned(
                                  // accountKXK (223:1321)
                                  left: 0 * fem,
                                  top: 0 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 60 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Account',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 16 * ffem,
                                          fontWeight: FontWeight.w500,
                                          height: 1.1725 * ffem / fem,
                                          color: Color(0xff373737),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0 * fem,
                                  top: 18.1706542969 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 99 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Privasi, Keamanan',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 12 * ffem,
                                          fontWeight: FontWeight.w400,
                                          height: 1.536875089 * ffem / fem,
                                          color: Color(0xff000000),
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
                ),
                Positioned(
                  left: 23.9897232056 * fem,
                  top: 344.2321777344 * fem,
                  child: Container(
                    width: 348.86 * fem,
                    height: 37.17 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 26.56 * fem, 1.64 * fem),
                          width: 24.02 * fem,
                          height: 28 * fem,
                          child: Image.asset(
                            'assets/images/ion-notifications.png',
                            width: 24.02 * fem,
                            height: 28 * fem,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => notif()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Container(
                            width: 298.28 * fem,
                            height: double.infinity,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0 * fem,
                                  top: 0 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 69 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Notifikasi',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 16 * ffem,
                                          fontWeight: FontWeight.w500,
                                          height: 1.1725 * ffem / fem,
                                          color: Color(0xff373737),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0 * fem,
                                  top: 18.1706542969 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 132 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Transaksi, Pengumuman',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 12 * ffem,
                                          fontWeight: FontWeight.w400,
                                          height: 1.536875089 * ffem / fem,
                                          color: Color(0xff000000),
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
                ),
                Positioned(
                  left: 23 * fem,
                  top: 283.6635742188 * fem,
                  child: Container(
                    width: 349.85 * fem,
                    height: 37.17 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 0 * fem, 25.57 * fem, 0.5 * fem),
                          width: 26 * fem,
                          height: 24 * fem,
                          child: Image.asset(
                            'assets/images/ion-chatbox-ellipses-outline.png',
                            width: 26 * fem,
                            height: 24 * fem,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => chat()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Container(
                            width: 298.28 * fem,
                            height: double.infinity,
                            child: Stack(
                              children: [
                                Positioned(
                                  // chatPDf (223:1327)
                                  left: 0 * fem,
                                  top: 0 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 34 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Chat',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 16 * ffem,
                                          fontWeight: FontWeight.w500,
                                          height: 1.1725 * ffem / fem,
                                          color: Color(0xff373737),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0 * fem,
                                  top: 18.1706542969 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 65 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Chat history',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 12 * ffem,
                                          fontWeight: FontWeight.w400,
                                          height: 1.536875089 * ffem / fem,
                                          color: Color(0xff000000),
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
                ),
                Positioned(
                  left: 25 * fem,
                  top: 404.8009033203 * fem,
                  child: Container(
                    width: 347.85 * fem,
                    height: 37.17 * fem,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(
                              0 * fem, 5.23 * fem, 27.57 * fem, 0 * fem),
                          width: 22 * fem,
                          height: 25 * fem,
                          child: Image.asset(
                            'assets/images/ant-design-shopping-outlined.png',
                            width: 22 * fem,
                            height: 25 * fem,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => pesan()));
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          child: Container(
                            width: 298.28 * fem,
                            height: double.infinity,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0 * fem,
                                  top: 0 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 63 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Pesanan',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 16 * ffem,
                                          fontWeight: FontWeight.w500,
                                          height: 1.1725 * ffem / fem,
                                          color: Color(0xff373737),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0 * fem,
                                  top: 18.1706542969 * fem,
                                  child: Align(
                                    child: SizedBox(
                                      width: 82 * fem,
                                      height: 19 * fem,
                                      child: Text(
                                        'Rentalan Motor',
                                        style: SafeGoogleFont(
                                          'Roboto',
                                          fontSize: 12 * ffem,
                                          fontWeight: FontWeight.w400,
                                          height: 1.536875089 * ffem / fem,
                                          color: Color(0xff000000),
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
                ),
                Positioned(
                  left: 25.5282058716 * fem,
                  top: 58.5498046875 * fem,
                  child: Container(
                    width: 132.09 * fem,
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
                                    builder: (context) => Scene()),
                              );
                            },
                            child: Image.asset(
                              'assets/images/eva-arrow-back-fill.png',
                              width: 21.5 * fem,
                              height: 18.85 * fem,
                            ),
                          ),
                        ),
                        Text(
                          'Setting',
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
                  left: 27.5156097412 * fem,
                  top: 116.515625 * fem,
                  child: Align(
                    child: SizedBox(
                      width: 58.97 * fem,
                      height: 58.97 * fem,
                      child: Image.asset(
                        'assets/images/ph-user-circle-light-xc5.png',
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
