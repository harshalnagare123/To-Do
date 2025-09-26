import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo/ui/theme.dart';

import 'package:flutter/material.dart';

class ThemeButton extends StatelessWidget {
  final String label;
  final Function()? onTap;
  const ThemeButton({Key? key, required this.label, required this.onTap }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child:Container(
            width: 150,
            height: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Get.isDarkMode ? Colors.white70 : Colors.grey.shade800,
            ),
            child: Align (
              alignment: Alignment.center,
              child:Text(
                label,
                style: GoogleFonts.poppins(
                  textStyle:TextStyle(
                    color: Get.isDarkMode ? Colors.black : Colors.white,
                  fontSize: 18,
                ),
                ),
                textAlign: TextAlign.center,
              ),
            )
        )
    );
  }
}
