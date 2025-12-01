import 'package:bloc_clean_architecture/core/constants/colors.dart';
import 'package:bloc_clean_architecture/core/widgets/custom_button.dart';
import 'package:bloc_clean_architecture/core/widgets/spacers.dart';
import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/bloc/posts/posts_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int skip = 0;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController.addListener(_scrollListener);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<PostsBloc>().add(GetPostsEvent(skip: (skip * 10).toString(), isPaginating: false));
    });
  }

  @override
  void dispose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      skip = skip + 1;
      context.read<PostsBloc>().add(GetPostsEvent(skip: (skip * 10).toString(), isPaginating: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("List of Posts"),
        
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: BlocBuilder<PostsBloc, PostState>(
          builder: (context, state) {
            if (state.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            else if (state.errorMessage.isNotEmpty) {
              return Center(child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.errorMessage),
                  VerticalSpace(height: 10),
                  CustomButton(
                    btnText: "Retry",
                    width: 150.w,
                    onPressed: () {
                      context.read<PostsBloc>().add(GetPostsEvent(skip: (skip * 10).toString(), isPaginating: false));
                    },)
                ],
              ));
            } else {
              if (state.posts.isNotEmpty) {
                return Column(
                  children: [
                    Flexible(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          skip = 0;
                          context.read<PostsBloc>().add(GetPostsEvent(skip: (skip * 10).toString(), isPaginating: false));
                        },
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: state.posts.length,
                          itemBuilder: (context, index) {
                            PostsListEntity post = state.posts[index];
                            return Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: 5.w,
                                vertical: 10.h,
                              ),
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(post.title ?? "", textAlign: TextAlign.start,),
                                  VerticalSpace(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      _buildReaction(Icons.thumb_up, (post.reactions?.likes ?? "").toString(), kBlue),
                                      HorizontalSpace(width: 20),
                                      _buildReaction(Icons.thumb_down, (post.reactions?.dislikes ?? "").toString(), kRed),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    VerticalSpace(height: 10),
                    if(state.isLazyLoading)
                      CircularProgressIndicator()
                  ],
                );
              } else {
                return Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("No Data Found"),
                    VerticalSpace(height: 10),
                    CustomButton(
                      btnText: "Refresh",
                      width: 150.w,
                      onPressed: () {
                        context.read<PostsBloc>().add(GetPostsEvent(skip: (skip * 10).toString(), isPaginating: false));
                      },)
                  ],
                ));
              }
            }
          },
        ),
      ),
    );
  }


  Widget _buildReaction(IconData iconData, String data, Color iconColor) {
    return Row(
      children: [
        Icon(iconData, color: iconColor,),
        HorizontalSpace(width: 5),
        Text(data),
      ],
    );
  }

}
