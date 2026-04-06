import 'package:appbick/Core/Hive_Helper/hive_helper.dart';
import 'package:appbick/screen/basket_screen/cubit/basket_cubit.dart';
import 'package:appbick/screen/history/model/history_model.dart';
import 'package:appbick/screen/widget/close.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_x/get.dart';

class BasketScreen extends StatelessWidget {
  const BasketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff252D3C),
      body: BlocProvider(
        create: (context) => BasketCubit()..fitchData(),
        child: SafeArea(
          child: BlocConsumer<BasketCubit, BasketState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is BasketSuccess) {
                return Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),

                          close(context, "My basket"),
                          const SizedBox(height: 20),

                          /// 🔹 List
                          Expanded(
                            child: ListView.builder(
                              itemCount: state.basketItem.length, // من الحالة
                              itemBuilder: (context, index) {
                                final item = state.basketItem[index];

                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xff3E475B),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    children: [
                                      /// صورة المنتج
                                      Container(
                                        height: 90,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          color: Colors.grey.shade800,
                                        ),
                                        child: Image.asset(
                                          item.image,
                                          fit: BoxFit.cover,
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      /// بيانات المنتج
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              item.name,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              "\$${item.cost}",
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Color(0xff3C9EEA),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      /// أزرار العدد
                                      Column(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: const Color(0xff2E3648),
                                            ),
                                            child: Row(
                                              children: [
                                                bottom(
                                                  () => context
                                                      .read<BasketCubit>()
                                                      .increment(index),
                                                  const Icon(
                                                    Icons.add,
                                                    size: 18,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  item.quantity.toString(),
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                SizedBox(width: 8),
                                                bottom(
                                                  () => context
                                                      .read<BasketCubit>()
                                                      .decrement(index),
                                                  const Icon(
                                                    Icons.remove,
                                                    size: 18,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          IconButton.filled(
                                            onPressed: () => context
                                                .read<BasketCubit>()
                                                .remoded(item),
                                            icon: Icon(
                                              Icons.remove_circle_rounded,
                                              fill: 1,
                                            ),
                                            color: const Color.fromARGB(
                                              255,
                                              243,
                                              19,
                                              3,
                                            ),
                                            splashRadius: 10,
                                            highlightColor:
                                                const Color.fromARGB(
                                                  255,
                                                  243,
                                                  19,
                                                  3,
                                                ).withOpacity(0.5),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    state.basketItem.isEmpty
                        ? Align(
                            alignment: Alignment.bottomCenter,

                            child: SizedBox(height: 10, width: double.infinity),
                          )
                        : Align(
                            alignment: Alignment.bottomCenter,
                            child: GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (CTX) {
                                    double total = state.basketItem.fold(
                                      0,
                                      (sum, item) =>
                                          sum + item.cost * item.quantity,
                                    );

                                    return Dialog(
                                      backgroundColor: Colors.blueAccent,
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(
                                              height: 200, // مهم جدًا
                                              child: ListView.builder(
                                                itemCount:
                                                    state.basketItem.length,
                                                itemBuilder: (context, index) {
                                                  final item =
                                                      state.basketItem[index];

                                                  return Container(
                                                    margin: EdgeInsets.only(
                                                      bottom: 6,
                                                      top: 5,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.deepPurple,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            19,
                                                          ),
                                                    ),
                                                    child: ListTile(
                                                      selected: true,
                                                      title: Text(
                                                        item.name,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 19,
                                                        ),
                                                      ),

                                                      trailing: Text(
                                                        "${item.quantity} * ${item.cost} = ${item.cost * item.quantity} \$ ",
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 19,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),

                                            SizedBox(height: 10),

                                            Container(
                                              padding: EdgeInsets.all(6),
                                              margin: EdgeInsets.only(
                                                right: 5,
                                                left: 5,
                                                bottom: 5,
                                              ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                                border: Border.all(),
                                                color: Colors.white.withOpacity(
                                                  0.5,
                                                ),
                                              ),

                                              child: Row(
                                                children: [
                                                  Text(
                                                    "Total Cost = ",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 24,
                                                    ),
                                                  ),
                                                  Spacer(),
                                                  Text(
                                                    " $total \$",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 22,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(height: 10),
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.pop(CTX);
                                                context
                                                    .read<BasketCubit>()
                                                    .checkOut(
                                                      HistoryModel(
                                                        listData:
                                                            state.basketItem,
                                                        time: DateTime.now(),
                                                        totalPrice: total,
                                                      ),
                                                    );
                                                HiveHelper.deletCar();
                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return Dialog(
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      child: Image.asset(
                                                        "assets/image/done1.gif",
                                                        height: 200,
                                                        width: 200,
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                  left: 18,
                                                  right: 18,
                                                  bottom: 10,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                    255,
                                                    157,
                                                    8,
                                                    194,
                                                  ).withOpacity(0.6),
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                ),
                                                height: 60,
                                                width: double.infinity,
                                                child: Center(
                                                  child: Text(
                                                    "Check-Out",
                                                    style: TextStyle(
                                                      fontSize: 23,
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                margin: EdgeInsets.only(
                                  left: 18,
                                  right: 18,
                                  bottom: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                height: 60,
                                width: double.infinity,
                                child: Center(
                                  child: Text(
                                    "Check-Out",
                                    style: TextStyle(
                                      fontSize: 23,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ],
                );
              }

              /// 🔹 Loading
              return const Center(
                child: CircularProgressIndicator(color: Color(0xff3E99EC)),
              );
            },
          ),
        ),
      ),
    );
  }
}

Widget bottom(VoidCallback onTap, Icon icon) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xff3C9EEA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: icon,
    ),
  );
}
