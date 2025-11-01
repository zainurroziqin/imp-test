import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imp_test/application/pages/edit_screen/cubit/edit_cubit.dart';
import 'package:imp_test/application/widgets/custom_loading.dart';
import 'package:imp_test/application/widgets/custom_primary_button.dart';
import 'package:imp_test/application/widgets/custom_textfield.dart';
import 'package:imp_test/application/widgets/top_snackbar.dart';
import 'package:imp_test/core/injection.dart';
import 'package:imp_test/domain/model/post_entity.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';

class EditPage extends StatelessWidget {
  const EditPage({super.key, this.post});
  final PostEntity? post;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EditCubit>(),
      child: EditContent(post: post),
    );
  }
}

class EditContent extends StatefulWidget {
  const EditContent({super.key, this.post});
  final PostEntity? post;

  @override
  State<EditContent> createState() => _EditContentState();
}

class _EditContentState extends State<EditContent> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();
  bool isEdit = false;

  bool isValidTitle = false;
  bool isValidBody = false;

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      titleController.text = widget.post?.title ?? "";
      bodyController.text = widget.post?.body ?? "";
      isEdit = true;
      isValidTitle = true;
      isValidBody = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditCubit, EditState>(
      listener: (context, state) {
        if (state is EditStateLoading) {
          showLoaderDialog(context);
        } else if (state is EditStateSuccess) {
          hideLoadingDialog(context);
          Navigator.pop(context, true);
          CustomTopSnackBar.successForm(context, state.message);
        } else if (state is EditStateError) {
          hideLoadingDialog(context);
          CustomTopSnackBar.errorForm(context, state.message);
        }
      },
      child: Scaffold(
        appBar: appBar(),
        floatingActionButton: button(context),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: body(),
      ),
    );
  }

  Padding button(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
      child: CustomPrimaryButton(
        title: isEdit ? "Update" : "Save",
        onTap: () => isEdit
            ? context.read<EditCubit>().updatePost(
                widget.post!.id!,
                titleController.text,
                bodyController.text,
              )
            : context.read<EditCubit>().addPost(
                titleController.text,
                bodyController.text,
              ),
        enable: isValidTitle && isValidBody,
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text(
        isEdit ? 'Edit' : "Add",
        style: MyFontStyle.mulishTitleTextMedium,
      ),
      backgroundColor: MyColors.scaffoldBackgroundColor,
      actions: isEdit
          ? [
              IconButton(
                icon: Icon(Icons.delete, color: MyColors.textColor6),
                onPressed: () =>
                    context.read<EditCubit>().deletePost(widget.post!.id!),
              ),
            ]
          : [],
    );
  }

  Padding body() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12),
          Text(
            "Add your post and share\nwith world",
            style: MyFontStyle.mulishHeaderTextSemiBold,
          ),
          SizedBox(height: 24),
          CustomTextField(
            label: "Title",
            hint: "Title",
            isRequired: true,
            controller: titleController,
            onChanged: (value) {
              if (value.isNotEmpty) {
                setState(() {
                  isValidTitle = true;
                });
              } else {
                setState(() {
                  isValidTitle = false;
                });
              }
            },
          ),
          SizedBox(height: 12),
          CustomTextField(
            label: "Body",
            hint: "Body",
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            isRequired: true,
            controller: bodyController,
            onChanged: (value) {
              if (value.isNotEmpty) {
                setState(() {
                  isValidBody = true;
                });
              } else {
                setState(() {
                  isValidBody = false;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
