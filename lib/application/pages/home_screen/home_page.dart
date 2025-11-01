import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imp_test/application/pages/home_screen/cubit/logout_cubit.dart';
import 'package:imp_test/application/pages/home_screen/cubit/post_cubit.dart';
import 'package:imp_test/application/widgets/custom_loading.dart';
import 'package:imp_test/application/widgets/post_card.dart';
import 'package:imp_test/application/widgets/top_snackbar.dart';
import 'package:imp_test/core/app_routes.dart';
import 'package:imp_test/core/injection.dart';
import 'package:imp_test/domain/model/post_entity.dart';
import 'package:imp_test/utils/styles/colors.dart';
import 'package:imp_test/utils/styles/font.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<PostCubit>()),
        BlocProvider(create: (context) => sl<LogoutCubit>()),
      ],
      child: HomeContent(),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  int idCategoryChoosed = 0;
  final scrollController = ScrollController();

  void setupScrollController(context) {
    scrollController.addListener(() {
      if (scrollController.position.atEdge &&
          scrollController.position.pixels != 0) {
        BlocProvider.of<PostCubit>(context).getPosts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    setupScrollController(context);
    context.read<PostCubit>().getPosts();
    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        if (state is LogoutStateLoading) {
          showLoaderDialog(context);
        } else if (state is LogoutStateSuccess) {
          hideLoadingDialog(context);
          // ignore: use_build_context_synchronously
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.login,
            (route) => false,
          );
          CustomTopSnackBar.successForm(context, state.message);
        }
      },
      child: Scaffold(
        floatingActionButton: button(context),
        appBar: appBar(),
        body: body(),
      ),
    );
  }

  FloatingActionButton button(BuildContext context) {
    return FloatingActionButton(
      onPressed: () async {
        final result = await Navigator.pushNamed(context, AppRoutes.edit);
        if (result == true) {
          // ignore: use_build_context_synchronously
          context.read<PostCubit>().resetPage();
          // ignore: use_build_context_synchronously
          context.read<PostCubit>().getPosts();
        }
      },
      backgroundColor: MyColors.primary1Color,
      child: Icon(Icons.add, color: MyColors.textColor1),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text("Home", style: MyFontStyle.mulishTitleTextSemiBold),
      backgroundColor: MyColors.scaffoldBackgroundColor,
      actions: [
        PopupMenuButton<String>(
          icon: Icon(Icons.more_vert),
          onSelected: (value) {
            if (value == "logout") {
              context.read<LogoutCubit>().logout();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: "logout", child: Text("Logout")),
          ],
        ),
      ],
    );
  }

  Padding body() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is PostStateLoading && state.isFirstFetch) {
            return ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) =>
                  PostCard(isLoading: true, onTap: () {}),
              separatorBuilder: (context, index) => SizedBox(height: 8),
              itemCount: 8,
            );
          }
          List<PostEntity> data = [];
          bool isLoading = false;
          if (state is PostStateLoading) {
            data = state.oldData;
            isLoading = !isLoading;
          }
          if (state is PostStateError) {
            return Center(child: Text(state.message));
          } else if (state is PostStateSuccess) {
            data = state.data;
          }
          if (data.isNotEmpty) {
            return ListView.separated(
              controller: scrollController,
              itemBuilder: (context, index) {
                if (index < data.length) {
                  return PostCard(
                    onTap: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        AppRoutes.edit,
                        arguments: data[index],
                      );
                      if (result == true) {
                        // ignore: use_build_context_synchronously
                        context.read<PostCubit>().resetPage();
                        // ignore: use_build_context_synchronously
                        context.read<PostCubit>().getPosts();
                      }
                    },
                    item: data[index],
                  );
                } else {
                  Timer(const Duration(milliseconds: 1), () {
                    scrollController.jumpTo(
                      scrollController.position.maxScrollExtent,
                    );
                  });
                  return const Center(child: CircularProgressIndicator());
                }
              },
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemCount: data.length + (isLoading ? 1 : 0),
            );
          } else {
            return Center(
              child: Text(
                "Tidak Ada Post",
                style: MyFontStyle.mulishTitleTextSemiBold,
              ),
            );
          }
        },
      ),
    );
  }
}
