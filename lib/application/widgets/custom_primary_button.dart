import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';

class CustomPrimaryButton extends StatelessWidget {
  const CustomPrimaryButton({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    required this.title,
    this.backgroundColor = MyColors.primary1Color,
    this.titleColor = Colors.white,
    this.enable = true,
    this.isSuffix = true
  });

  final VoidCallback onTap;
  final double? width;
  final double? height;
  final String title;
  final bool enable;
  final bool isSuffix;
  final Color backgroundColor;
  final Color titleColor;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: enable ? onTap : null,
      child: Container(
        width: width ?? MediaQuery.of(context).size.width,
        height: height ?? 52,
        decoration: BoxDecoration(
          color: enable ? backgroundColor : MyColors.textColor4,
          borderRadius: BorderRadius.circular(60),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                title,
                style: MyFontStyle.mulishLargeTextSemiBold.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            Visibility(
              visible: isSuffix,
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: MyColors.textColor1,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(
                        Icons.arrow_forward,
                        size: 24,
                        color: enable ? backgroundColor : MyColors.textColor4,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
