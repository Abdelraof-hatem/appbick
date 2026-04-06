import 'package:appbick/screen/history/view_model/cubit/history_cubit.dart';
import 'package:appbick/screen/widget/close.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class HistoryData extends StatelessWidget {
  const HistoryData({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryCubit()..fitchData(),
      child: Scaffold(
        backgroundColor: const Color(0xff252D3C),
        body: BlocConsumer<HistoryCubit, HistoryState>(
          listener: (context, state) {},
          builder: (context, state) {
            return state is HistorySuccess
                ? SafeArea(
                    child: Column(
                      children: [
                        close(context, "My History"),
                        SizedBox(height: 20),
                        Expanded(
                          child: ListView.builder(
                            itemCount: state.listData.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final items = state.listData[index];
                              final order = items;
                              return Card(
                                color: Colors.blueAccent,
                                margin: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // تاريخ الطلب
                                      Text(
                                        "Order at: ${order.time.day}/${order.time.month}/${order.time.year} ${order.time.hour}:${order.time.minute}",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Divider(color: Colors.white54),

                                      // Header row
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: const [
                                          Text(
                                            "Name",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "  Qty",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "Cost",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),

                                      // List of items
                                      ...order.listData.map(
                                        (item) => Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  item.name,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Text(
                                                  item.quantity
                                                      .toString(), // لو عندك quantity حطه هنا
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Text(
                                                  "\$${item.cost}",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 7),
                                            Divider(height: 2),
                                            SizedBox(height: 7),
                                          ],
                                        ),
                                      ),

                                      // Total
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "Total: \$${order.totalPrice}",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                : Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
