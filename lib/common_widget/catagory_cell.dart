import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';

class CatagoryCell extends StatelessWidget {
  final Map pObj;
  final VoidCallback onPressed;
  const CatagoryCell({super.key, required this.pObj, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 250,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: (pObj["color"] as Color? ?? TColor.primary).withOpacity(0.3),

          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  pObj["icon"],
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: 15),
                Expanded(
                  child: Text(
                    pObj["name"],
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
