import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttersc2/Widgets/cartItem.dart';
import 'package:fluttersc2/Widgets/itemGridView.dart';
import 'package:fluttersc2/Widgets/itemListView.dart';
import 'package:fluttersc2/screens/profile.dart';
import 'package:fluttersc2/screens/signin.dart';

import '../entities/Film.dart';
class MyFilmsListView extends StatefulWidget {
  const MyFilmsListView({super.key});

  @override
  State<MyFilmsListView> createState() => _MyFilmsListViewState();
}

class _MyFilmsListViewState extends State<MyFilmsListView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _useBottomNav = false;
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
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 24.h),
              Center(
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 200.w,
                ),
              ),
              SizedBox(height: 16.h),
              Divider(color: Colors.grey.shade300),
              ListTile(
                leading: Icon(Icons.person_outline, color: Colors.black87),
                title: const Text("Update Profile"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileSettings(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.black87),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SignIn(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.arrow_forward_ios, color: Colors.black87),
                title: const Text("Go to Nav Bar"),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _useBottomNav = true;
                  });
                },
              ),
              const Spacer(),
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
        bottom: _useBottomNav
            ? null
            : PreferredSize(
                preferredSize: Size.fromHeight(72.h),
                child: Column(
                  children: [
                    Divider(
                      height: 1,
                      color: Colors.grey.shade300,
                    ),
                    TabBar(
                      controller: _tabController,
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
          controller: _tabController,
          children: [
            _buildListTab(),
            _buildGridTab(),
            _buildCartTab(),
          ],
        ),
      ),
      bottomNavigationBar: _useBottomNav
          ? BottomNavigationBar(
              currentIndex: _tabController.index,
              selectedItemColor: Colors.deepPurple,
              unselectedItemColor: Colors.grey,
              onTap: (index) {
                _tabController.animateTo(index);
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.movie_creation_outlined),
                  label: "My Films",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.collections_bookmark_outlined),
                  label: "Bibliotheque",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_basket_outlined),
                  label: "Basket",
                ),
              ],
            )
          : null,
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