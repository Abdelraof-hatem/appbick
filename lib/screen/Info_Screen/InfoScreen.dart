import 'package:appbick/screen/Info_Screen/cubit/info_cubit.dart';
import 'package:appbick/screen/widget/close.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:appbick/screen/Home_Screen/model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key, required this.item});
  final Model item;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InfoCubit(),
      child: Scaffold(
        backgroundColor: const Color(0xff252D3C),

        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                right: -10,
                top: 60,
                child: SvgPicture.asset(
                  "assets/image/back2.svg",
                  fit: BoxFit.cover,
                ),
              ),
              BlocBuilder<InfoCubit, InfoState>(
                builder: (context, state) {
                  return Column(children: [close(context, item.name)]);
                },
              ),

              Center(
                widthFactor: double.infinity,
                child: Image.asset(item.image, fit: BoxFit.cover),
              ),

              Align(
                alignment: Alignment.bottomCenter,

                child: Container(
                  height: 190,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 19,
                    vertical: 25,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff1F2430).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(34),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Type  :  ${item.type}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    context.read<InfoCubit>().addFavorite(item);
                                  },
                                  child: Icon(
                                    Icons.favorite,
                                    color:
                                        context.watch<InfoCubit>().isSelected(
                                          item,
                                        )
                                        ? const Color.fromARGB(255, 211, 14, 7)
                                        : Colors.white,
                                    size: 35,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "Name :  ${item.name}",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xff1F2430).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(36),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              " \$ ${item.cost}",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            InkWell(
                              onTap: () {
                                context.read<InfoCubit>().addToCar(item);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: context.read<InfoCubit>().isInCar(item)
                                      ? Colors.red.withOpacity(0.5)
                                      : Color(0xff34C8E8).withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(29),
                                ),
                                child: Text(
                                  context.read<InfoCubit>().isInCar(item)
                                      ? "Removd from car"
                                      : "Add to cart",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
