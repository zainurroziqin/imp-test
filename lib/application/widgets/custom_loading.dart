import 'package:flutter/material.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';

showLoaderDialog(BuildContext context) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 320,
              height: 100,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: MyColors.textColor1,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(
                    width: 25,
                    height: 25,
                    child: CircularProgressIndicator(),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: Text(
                        'Please wait for\nthe system to process your data....',
                        style: MyFontStyle.mulishSmallTextRegular
                            .copyWith(color: MyColors.textColor6)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

// to hide our current dialog
void hideLoadingDialog(BuildContext context) {
  Navigator.of(context).pop();
}
