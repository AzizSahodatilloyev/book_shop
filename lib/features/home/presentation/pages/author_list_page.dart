import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project/core/assets/app_icons.dart';
import 'package:project/core/assets/app_images.dart';
import 'package:project/core/theme/app_colors.dart';
import 'package:project/features/home/presentation/cubit/home_cubit.dart';

class AuthorListPage extends StatefulWidget {
  const AuthorListPage({super.key});

  @override
  State<AuthorListPage> createState() => _AuthorListPageState();
}

class _AuthorListPageState extends State<AuthorListPage> {
  final tabs = ["All", "Poets", "Playwrights", "Novelists", "Journals"];
  final authorsImage = [
    AppImages.author1,
    AppImages.author2,
    AppImages.author3,
    AppImages.author4,
    AppImages.author5,
    AppImages.author6,
    AppImages.author7,
    AppImages.author1,
    AppImages.author2,
    AppImages.author3,
    AppImages.author4,
    AppImages.author5,
    AppImages.author6,
    AppImages.author7,
    AppImages.author1,
    AppImages.author2,
    AppImages.author3,
    AppImages.author4,
    AppImages.author5,
  ];

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getAuthors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: SvgPicture.asset(AppIcons.arrowLeftOutline),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Authors",
          style: TextStyle(
            color: Colors.grey.shade900,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(icon: SvgPicture.asset(AppIcons.search), onPressed: () {}),
        ],
      ),
      body: DefaultTabController(
        length: tabs.length,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: 359,
                height: 90,
                padding: EdgeInsets.only(top: 16, left: 8, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Check the Authors",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Authors",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: tabs.map((tab) => Tab(text: tab)).toList(),
              onTap: (value) {},
            ),

            // List
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return Center(child: CircularProgressIndicator.adaptive());
                } else if (state is HomeError) {
                  return Center(child: Text(state.error));
                } else if (state is HomeSuccess) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.message.length,
                      itemBuilder: (context, index) {
                        final author = state.message[index];
                        final authorImage = authorsImage[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage(authorImage),
                            radius: 36,
                          ),
                          title: Text(
                            author.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                              color: Colors.grey.shade900,
                            ),
                          ),
                          subtitle: Text(
                            author.biography,
                            maxLines: 2,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF66707A),
                            ),
                          ),
                          onTap: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => AuthorsPage(author: ),
                            //   ),
                            // );
                          },
                        );
                      },
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
