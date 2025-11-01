import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:imp_test/application/widgets/shimmer.dart';
import 'package:imp_test/application/widgets/shimmer_loading.dart';
import 'package:imp_test/domain/model/post_entity.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    this.item,
    this.isLoading = false,
    required this.onTap,
  });
  final PostEntity? item;
  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ShimmerLoading(
        isLoading: isLoading,
        child: CupertinoButton(
          onPressed: onTap,
          padding: EdgeInsets.zero,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: MyColors.textColor1,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item?.title ?? "",
                    style: MyFontStyle.mulishLargeTextSemiBold.copyWith(
                      color: MyColors.textColor6,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    item?.body ?? "",
                    style: MyFontStyle.mulishMediumTextRegular.copyWith(
                      color: MyColors.textColor6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
