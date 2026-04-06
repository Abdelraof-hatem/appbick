import 'package:appbick/screen/Info_Screen/InfoScreen.dart';
import 'package:appbick/screen/favorite_screen/cubit/favorite_cubit.dart';
import 'package:appbick/screen/widget/close.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoriteCubit()..fitchData(),
      child: Scaffold(
        backgroundColor: const Color(0xff252D3C),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 10),
              close(context, "My Favorite Items"),

              BlocConsumer<FavoriteCubit, FavoriteState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return state is FavoriteSuccess
                      ? state.favoriteItem.isEmpty
                            ? Align(
                                alignment: Alignment.center,
                                child: Text(
                                  "No Items -_- !",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              )
                            : Expanded(
                                child: SingleChildScrollView(
                                  child: GridView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: state.favoriteItem.length,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,

                                          childAspectRatio:
                                              0.7, // ارتفاع vs عرض البطاقة
                                        ),
                                    itemBuilder: (context, index) {
                                      final product = state.favoriteItem[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          await Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  InfoScreen(item: product),
                                            ),
                                          );

                                          context
                                              .read<FavoriteCubit>()
                                              .fitchData();
                                        },
                                        child: Container(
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
                                                          .read<FavoriteCubit>()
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
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      product.name,
                                                      style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      "\$ ${product.cost}",
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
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
                                  ),
                                ),
                              )
                      : Center(
                          child: CircularProgressIndicator(
                            color: Color(0xff3E99EC),
                          ),
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
