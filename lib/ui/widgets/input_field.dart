import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme.dart';

class MyInputField extends StatelessWidget {
  final String title;
  final String hint;
  final TextEditingController? controller;
  final Widget? widget;

  const MyInputField({
    Key? key,
    required this.title,
    required this.hint,
    this.controller,
    this.widget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Text
          Text(
            title,
            style: titleStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),

          // Input Field Container with Enhanced UI
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Get.isDarkMode ? Colors.grey[900] : Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Colors.grey.withOpacity(0.5),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                // Input Field
                Expanded(
                  child: TextFormField(
                    readOnly: widget == null ? false : true,
                    autofocus: false,
                    cursorColor:
                    Get.isDarkMode ? Colors.grey[100] : Colors.grey[700],
                    controller: controller,
                    style: subTitleStyle.copyWith(
                      fontSize: 16,
                      color: Get.isDarkMode ? Colors.grey[300] : Colors.grey[800],
                    ),
                    // Allow the field to expand up to 3 lines and become scrollable afterward
                    minLines: 1,
                    maxLines: 3,
                    scrollPadding: const EdgeInsets.all(0),
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: subTitleStyle.copyWith(
                        fontSize: 16,
                        color: Colors.grey[400],
                      ),
                      border: InputBorder.none,
                    ),
                    // Make the field scrollable after 3 lines
                    expands: false,
                    textInputAction: TextInputAction.newline,
                    scrollPhysics: const BouncingScrollPhysics(),
                  ),
                ),
                // Custom Widget/Icon
                if (widget != null) widget!,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
