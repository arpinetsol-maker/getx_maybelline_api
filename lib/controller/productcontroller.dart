import 'package:flutter_application_1/services/remote_service.dart';
import 'package:get/get.dart';
import '../model/product.dart';

class ProductController extends GetxController{
  RxList<Welcome> productlist = <Welcome>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProduct();
  }

  void fetchProduct() async{
   await RemoteService.fetchProduct();
}
}