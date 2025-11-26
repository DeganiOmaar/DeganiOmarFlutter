import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttersc2/Widgets/cartItem.dart';
import 'package:fluttersc2/Widgets/itemGridView.dart';
import 'package:fluttersc2/Widgets/itemListView.dart';

import '../entities/Film.dart';
class MyFilmsListView extends StatefulWidget {
  const MyFilmsListView({super.key});

  @override
  State<MyFilmsListView> createState() => _MyFilmsListViewState();
}

class _MyFilmsListViewState extends State<MyFilmsListView> {
  final List<Film> films = const [
    Film(
        "House Of Dead",
        "assets/images/HouseOfDead.jpg",
        "The House of the Dead is a classic arcade light gun shooter series from Sega that features government agents fighting hordes of biologically engineered undead and mutants",
        300),
    Film(
        "Ice Road",
        "assets/images/iceroad.jpg",
        "The Ice Road follows a team of truck drivers on a dangerous mission over frozen lakes and winter roads to deliver a crucial component to save trapped workers.",
        200),
    Film(
        "The Abyss",
        "assets/images/theabyss.jpg",
        "An abyss is a deep, immeasurable, and unfathomable space, gulf, or void that can be literal or figurative, representing an overwhelming challenge.",
        100),
    Film(
        "The Grudge",
        "assets/images/thegrudge.jpg",
        "The Grudge is a curse born when someone dies in extreme rage or sorrow and lingers where the person dies, dooming whoever encounters it.",
        150),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        drawer: Drawer(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Text(
                    "Menu",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Divider(),
                const Expanded(
                  child: Center(
                    child: Text("Drawer vide pour le moment"),
                  ),
                ),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: Builder(
            builder: (context) {
              return IconButton(
                icon: Icon(
                  Icons.menu,
                  color: Colors.black,
                  size: 22.sp,
                ),
                onPressed: () => Scaffold.of(context).openDrawer(),
              );
            },
          ),
          title: Text(
            "STORE",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(72.h),
            child: Column(
              children: [
                Divider(
                  height: 1,
                  color: Colors.grey.shade300,
                ),
                TabBar(
                  indicatorColor: Colors.deepPurple,
                  indicatorWeight: 3,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  tabs: [
                    Tab(
                      icon: Icon(
                        Icons.movie_creation_outlined,
                        size: 20.sp,
                      ),
                      text: "My Films",
                    ),
                    Tab(
                      icon: Icon(
                        Icons.collections_bookmark_outlined,
                        size: 20.sp,
                      ),
                      text: "Bibliotheque",
                    ),
                    Tab(
                      icon: Icon(
                        Icons.shopping_basket_outlined,
                        size: 20.sp,
                      ),
                      text: "Basket",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: TabBarView(
            children: [
              _buildListTab(),
              _buildGridTab(),
              _buildCartTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListTab() {
    return ListView.builder(
      itemCount: films.length,
      itemBuilder: (context, index) {
        return itemListView(
          image: films[index].image,
          title: films[index].title,
        );
      },
    );
  }

  Widget _buildGridTab() {
    return GridView.builder(
      itemCount: films.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15.h,
        crossAxisSpacing: 15.w,
        mainAxisExtent: 155.h,
      ),
      itemBuilder: (context, index) {
        return itemGridView(
          image: films[index].image,
          title: films[index].title,
        );
      },
    );
  }

  Widget _buildCartTab() {
    return ListView.builder(
      itemCount: films.length,
      itemBuilder: (context, index) {
        return CardWidget(
          imagePath: films[index].image,
          title: films[index].title,
        );
      },
    );
  }
}