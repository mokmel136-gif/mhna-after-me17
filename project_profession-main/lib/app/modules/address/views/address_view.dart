import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';

import '../controllers/address_controller.dart';

class AddressView extends GetView<AddressController> {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'اختر عنوان التوصيل',
          style: FontManager.h1_24_700(color:Theme.of(context).textTheme.bodyLarge!.color,),
        ),

      ),
      body: Obx(() => ListView.builder(
        padding: EdgeInsets.all(20.w),
        itemCount: controller.addresses.length + 1, // +1 for add button
        itemBuilder: (context, index) {
          if (index == controller.addresses.length) {
            return _buildAddAddressButton(context);
          }
          return _buildAddressCard(controller.addresses[index], index,context);
        },
      )),
      bottomSheet: _buildConfirmButton(context),
    );
  }

  Widget _buildAddressCard(AddressItem address, int index,BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;
      return InkWell(
        onTap: () => controller.selectAddress(index),
        child: Container(
          margin: EdgeInsets.only(bottom: 16.h),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isSelected ? ColorManager.primary : ColorManager.primary,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Radio indicator
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? ColorManager.primary : ColorManager.primary,
                    width: 2,
                  ),
                  color: isSelected ? ColorManager.primary : Colors.transparent,
                ),
                child: isSelected
                    ? Icon(Icons.check, color: Theme.of(context).textTheme.bodyLarge!.color, size: 16.w)
                    : null,
              ),
              SizedBox(width: 12.w),
              
              // Address details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          address.type == 'home' ? Icons.home_outlined : Icons.work_outlined,
                          color: ColorManager.primary,
                          size: 20.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          address.title,
                          style: FontManager.h2_16_400(
                            color: Theme.of(context).textTheme.bodyLarge!.color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      address.fullAddress,
                      style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              
              // Edit button
              IconButton(
                icon: Icon(Icons.edit_outlined, color: ColorManager.primary, size: 20.w),
                onPressed: () => controller.editAddress(index),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildAddAddressButton(BuildContext context) {
    return InkWell(
      onTap: () => _showAddAddressDialog(context),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: ColorManager.primary,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: ColorManager.primary, size: 24.w),
            SizedBox(width: 8.w),
            Text(
              'إضافة عنوان جديد',
              style: FontManager.h2_16_400(color: ColorManager.primary),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAddressDialog(BuildContext context) {
    final titleController = TextEditingController();
    final addressController = TextEditingController();
    final selectedType = 'home'.obs;
    
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'إضافة عنوان جديد',
                style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color,),
              ),
              SizedBox(height: 20.h),
              
              // Address type selection
              Text('نوع العنوان', style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,)),
              SizedBox(height: 8.h),
              Obx(() => Row(
                children: [
                  _buildTypeChip('المنزل', 'home', selectedType),
                  SizedBox(width: 12.w),
                  _buildTypeChip('العمل', 'work', selectedType),
                ],
              )),
              SizedBox(height: 16.h),
              
              // Title field
              TextField(
                controller: titleController,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  labelText: 'اسم العنوان',
                  labelStyle: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(color: ColorManager.primary)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: ColorManager.primary)
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              
              // Address field
              TextField(
                controller: addressController,
                textAlign: TextAlign.right,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'العنوان الكامل',
                  labelStyle: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: ColorManager.primary)
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: ColorManager.primary)
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              
              // Save button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty && addressController.text.isNotEmpty) {
                      controller.addAddress(
                        AddressItem(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          title: titleController.text,
                          fullAddress: addressController.text,
                          type: selectedType.value,
                        ),
                      );
                      Get.back();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(color: ColorManager.primary),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    backgroundColor: Theme.of(context).cardColor,
                  ),
                  // style: ElevatedButton.styleFrom(
                  //   backgroundColor: ColorManager.primary,
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(16.r),
                  //   ),
                  // ),
                  child: Text(
                    'حفظ العنوان',
                    style: FontManager.h2_16_400(color: ColorManager.primary, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildTypeChip(String label, String value, RxString selectedType) {
    final isSelected = selectedType.value == value;
    return InkWell(
      onTap: () => selectedType.value = value,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? ColorManager.primary : null,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: ColorManager.primary),
        ),
        child: Text(
          label,
          style: FontManager.h2_14_400(
            color: isSelected ? Colors.white : ColorManager.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: () => controller.confirmAddress(),
            style: ElevatedButton.styleFrom(
              side: BorderSide(color: ColorManager.primary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              backgroundColor: Theme.of(context).cardColor,
              elevation: 0,
            ),
            // style: ElevatedButton.styleFrom(
            //   backgroundColor: ColorManager.primary,
            //   shape: RoundedRectangleBorder(
            //     borderRadius: BorderRadius.circular(16.r),
            //   ),
            //   elevation: 0,
            // ),
            child: Text(
              'تأكيد ومتابعة للدفع',
              style: FontManager.h2_16_400(color: ColorManager.primary, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
