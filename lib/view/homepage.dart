import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/productcontroller.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'product_tile.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[50],
      appBar: AppBar(
        title: const Center(
          child: Text(
            'GETX',
            style: TextStyle(color: Colors.pinkAccent),
          ),
        ),
      ),
      body: Column(
        children: [
          // HEADER
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Expanded(child: Text('Shoppee')),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.view_list_rounded),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.grid_view_outlined),
                ),
              ],
            ),
          ),

          // GRID
          Expanded(
            child: Obx(
                  () => MasonryGridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                itemCount: productController.productlist.length,
                itemBuilder: (context, index) {
                  return ProductTile(
                    productController.productlist[index],
                  );
                },
              ),
            ),
          ),


        ],
      ),
    );
  }
}
