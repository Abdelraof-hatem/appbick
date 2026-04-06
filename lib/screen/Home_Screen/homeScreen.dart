import 'package:appbick/screen/Home_Screen/cubit/home_cubit.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:appbick/screen/Info_Screen/InfoScreen.dart';
import 'package:appbick/screen/Profile_Screen/Profile_screen.dart';
import 'package:appbick/screen/basket_screen/Basket_Screen.dart';
import 'package:appbick/screen/favorite_screen/favorite_screen.dart';
import 'package:appbick/screen/history/view/history_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int? selectedIndex;

  int selected = 0;
  final List<IconData> _icons = [
    Icons.directions_bike,
    Icons.favorite,
    Icons.shopping_cart_outlined,
    Icons.person_outline,
    Icons.description_outlined,
  ];
  bool isselected = false;
  final List screen = [
    Homescreen(),
    FavoriteScreen(),
    BasketScreen(),
    ProfileScreen(),
    HistoryData(),
  ];

  @override
  void initState() {
    selectedIndex = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Model> data = [
      Model(
        id: 1,
        name: "PEUGEOT - LR01",
        type: "Road Bike",
        cost: 2000,
        image: "assets/image/bike.png",
      ),
      Model(
        id: 2,
        name: "SMITH - Trade",
        type: "Road Helmet",
        cost: 200,
        image: "assets/image/helmt.png",
      ),
      Model(
        id: 3,
        name: "PEUGEOT - LR01",
        type: "Road Bike",
        cost: 2000,
        image: "assets/image/bike.png",
      ),
      Model(
        id: 4,
        name: "SMITH - Trade",
        type: "Road Helmet",
        cost: 200,
        image: "assets/image/helmt.png",
      ),
      Model(
        id: 5,
        name: "PEUGEOT - LR01",
        type: "Road Bike",
        cost: 2000,
        image: "assets/image/bike.png",
      ),
      Model(
        id: 6,
        name: "SMITH - Trade",
        type: "Road Helmet",
        cost: 200,
        image: "assets/image/helmt.png",
      ),
    ];
    return BlocProvider(
      create: (context) => HomeCubit()..fitchData(),

      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          actions: [
            Container(
              margin: EdgeInsets.only(right: 11),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xff3C8DFF),
              ),
              child: Icon(Icons.search_rounded, color: Colors.white, size: 32),
            ),
          ],
          backgroundColor: const Color(0xff252D3C),
          title: Text(
            "Choose Your Bike",
            textAlign: TextAlign.left,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        backgroundColor: const Color(0xff252D3C),
        body: Stack(
          children: [
            // الخلفية
            Positioned.fill(
              right: -10,
              child: SvgPicture.asset(
                "assets/image/back2.svg",
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        _bikeSection(data[selected].image),
                        Positioned(
                          bottom: 1,
                          right: 30,
                          left: 38,
                          child: SizedBox(
                            height: 120,
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                return Stack(
                                  children: [
                                    _stepIcon(
                                      left: 0,
                                      bottom: 0,
                                      icon: Icons.apps,
                                      active: true,
                                    ),
                                    _stepIcon(
                                      left: 60,
                                      bottom: 10,
                                      icon: Icons.flash_on,
                                    ),
                                    _stepIcon(
                                      left: 60 + 60,
                                      bottom: 20,
                                      icon: Icons.headphones,
                                    ),
                                    _stepIcon(
                                      left: 120 + 60,
                                      bottom: 30,
                                      icon: Icons.terrain,
                                    ),
                                    _stepIcon(
                                      left: 180 + 60,
                                      bottom: 40,
                                      icon: Icons.umbrella,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        final bool isLoading = state is HomeLoading;

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: data.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,

                                childAspectRatio: 0.7, // ارتفاع vs عرض البطاقة
                              ),
                          itemBuilder: (context, index) {
                            final product = data[index];
                            return GestureDetector(
                              onTap: () async {
                                await Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        InfoScreen(item: product),
                                  ),
                                );

                                context.read<HomeCubit>().fitchData();
                              },
                              child: isLoading
                                  ? Center(child: CircularProgressIndicator())
                                  : Container(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 0,
                                      ),
                                      child: Stack(
                                        alignment: Alignment.topCenter,
                                        children: [
                                          Positioned.fill(
                                            child: IgnorePointer(
                                              child: Image.asset(
                                                "assets/image/backun.png",
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 42,
                                            right: 16,
                                            child: Icon(
                                              Icons.favorite,
                                              color:
                                                  context
                                                      .read<HomeCubit>()
                                                      .isSelected(product)
                                                  ? const Color.fromARGB(
                                                      255,
                                                      211,
                                                      14,
                                                      7,
                                                    )
                                                  : Colors.white,
                                              size: 38,
                                            ),
                                          ),

                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 25),
                                                Image.asset(
                                                  product.image,
                                                  width: double.infinity,
                                                  height: 120,
                                                ),
                                                Text(
                                                  product.type,
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 3),
                                                Text(
                                                  product.name,
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 3),
                                                Text(
                                                  "\$ ${product.cost}",
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,

              child: Container(
                height: 70,
                margin: const EdgeInsets.symmetric(
                  horizontal: 19,
                  vertical: 34,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color(0xff1F2430).withOpacity(0.7),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_icons.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.35),
                              offset: const Offset(5, 10),
                              blurRadius: 27,
                              spreadRadius: 6,
                            ),
                          ],
                        ),
                        transform: Matrix4.translationValues(
                          0,
                          selectedIndex == index ? -40 : 0,
                          0,
                        ),
                        child: _navItem(
                          icon: _icons[index],
                          isSelected: selectedIndex == index,
                          ontap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => screen[index],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _bikeSection(String image) {
  return LayoutBuilder(
    builder: (context, constraints) {
      return Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(
            "assets/image/back1.svg",
            width: 370,
            fit: BoxFit.cover,
          ),
          Center(
            child: Positioned(
              child: Image.asset(image, width: 280, fit: BoxFit.cover),
            ),
          ),
        ],
      );
    },
  );
}

Widget _stepIcon({
  required double left,
  required double bottom,
  required IconData icon,
  bool active = false,
}) {
  return Positioned(
    left: left,
    bottom: bottom,
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: active ? const Color(0xff3C8DFF) : const Color(0xff222938),
      ),
      child: Icon(icon, color: Colors.white, size: 30),
    ),
  );
}

Widget _navItem({
  required IconData icon,
  required bool isSelected,
  required void Function() ontap,
}) {
  return GestureDetector(
    onTap: ontap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isSelected ? 67 : 50,
      height: isSelected ? 67 : 50,
      decoration: BoxDecoration(
        color: isSelected ? Colors.blueAccent : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 26, color: Colors.white),
    ),
  );
}
