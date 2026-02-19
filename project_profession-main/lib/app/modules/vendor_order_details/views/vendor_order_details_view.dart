import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../controllers/vendor_order_details_controller.dart';

class VendorOrderDetailsView extends GetView<VendorOrderDetailsController> {
  const VendorOrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        // backgroundColor: Colors.transparent,
        backgroundColor: Theme.of(context).cardColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back, color: Theme.of(context).textTheme.bodyLarge!.color,),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'تفاصيل الطلب',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOrderInfoCard(context),
              SizedBox(height: 20.h),
              Text(
                'المنتجات المطلوبة',
                style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,),
              ),
              SizedBox(height: 10.h),
              _buildProductsList(),
              SizedBox(height: 20.h),
              _buildSummaryCard(context),
              SizedBox(height: 30.h),
              _buildActionButtons(context),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderInfoCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        // color: Colors.white,
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary)
      ),
      child: Column(
        children: [
          _buildInfoRow('طلب رقم', controller.orderId.value,context),
          Divider(),
          _buildInfoRow('تاريخ الطلب', controller.orderDate.value,context),
          Divider(),
          _buildInfoRow('حالة الطلب', controller.orderStatus.value,context,
              isStatus: true),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, BuildContext context, {bool isStatus = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
          Text(value,
              style: TextStyle(
                  color: isStatus
                      ? Theme.of(context).textTheme.bodyLarge!.color
                      : Theme.of(context).textTheme.bodyLarge!.color,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp))
        ],
      ),
    );
  }

  Widget _buildProductsList() {
    return Obx(() => ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.items.length,
      itemBuilder: (context, index) {
        final item = controller.items[index];
        return Container(
          margin: EdgeInsets.only(bottom: 15.h),
          padding: EdgeInsets.all(15.r),
          decoration: BoxDecoration(
            // color: Colors.white,
            color: Theme.of(context).cardColor,
            border: Border.all(color: ColorManager.primary,),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge!.color,),
                    ),
                    Text(
                      item.price,
                      style: TextStyle(
                          fontSize: 14.sp, color: Theme.of(context).textTheme.bodyLarge!.color,),
                    ),
                    Text(
                      item.quantity,
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: ColorManager.primary),
                  color: Theme.of(context).cardColor,),
                child: ClipRRect(
                  // Clip image to border radius
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(item.image, fit: BoxFit.cover),
                ),
              )
            ],
          ),
        );
      },
    ));
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border.all(color: ColorManager.primary,),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('المجموع الفرعي',
                  style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
              Obx(() => Text(controller.subTotal.value,
                  style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge!.color, fontSize: 14.sp))),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('الإجمالى',
                  style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp)),
              Obx(() => Text(controller.total.value,
                  style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          side: BorderSide(color: ColorManager.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: Theme.of(context).cardColor,
        ),
        onPressed: controller.acceptOrder,
        // style: ElevatedButton.styleFrom(
        //   backgroundColor: ColorManager.primary,
        //   padding: EdgeInsets.symmetric(vertical: 15.h),
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(30.r),
        //   ),
        // ),
        child: Text(
          'قبول وتجهيز الطلب',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: ColorManager.primary,
          ),
        ),
      ),
    );
  }
}
