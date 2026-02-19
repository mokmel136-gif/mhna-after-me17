import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';

import '../controllers/orders_controller.dart';
import '../../../routes/app_pages.dart';

class OrderDetailsView extends StatelessWidget {
  final OrderItem order;

  const OrderDetailsView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'تفاصيل الطلب',
          style: FontManager.h2_18_700(color: Theme.of(context).colorScheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          children: [
            // Header Card
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: ColorManager.primary),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: Offset(0, 8)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'طلب رقم #${order.id}',
                        style: FontManager.h2_16_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order.date,
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[400]),
                      ),
                      Text(
                        'مرجع: OD${order.id.padLeft(6, '0')}',
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[300]),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Timeline Section
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: ColorManager.primary),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: Offset(0, 8)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.track_changes_outlined, color: ColorManager.primary, size: 20.w),
                      SizedBox(width: 8.w),
                      Text(
                        'تتبع حالة الطلب',
                        style: FontManager.h2_14_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  _buildTimeline(context, order),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Products Section
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'المنتجات المطلوبة (${order.itemCount})',
                    style: FontManager.h2_14_400(color: Theme.of(context).appBarTheme.iconTheme?.color, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16.h),
                  ...order.products.map((product) => _buildProductItem(context, product)),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // Payment Summary Section
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              // child: Column(
              //   crossAxisAlignment: CrossAxisAlignment.end,
              //   children: [
              //     Text(
              //       'ملخص الدفع',
              //       style: FontManager.h2_14_400(color: Theme.of(context).appBarTheme.iconTheme?.color, fontWeight: FontWeight.bold),
              //     ),
              //     SizedBox(height: 16.h),
              //     _buildSummaryRow(context, 'المجموع الفرعي', '${order.subtotal} ر.س'),
              //     SizedBox(height: 12.h),
              //     _buildSummaryRow(context, 'خصم', '-50.00 ر.س', isDiscount: true), // Example discount
              //     SizedBox(height: 16.h),
              //     Divider(color: Theme.of(context).dividerColor.withOpacity(0.1)),
              //     SizedBox(height: 16.h),
              //     _buildSummaryRow(context, 'المجموع النهائي', '${order.total} ر.س', isTotal: true),
              //   ],
              // ),
            ),

            SizedBox(height: 16.h),

            // Delivery Address Section
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: ColorManager.primary),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'عنوان التوصيل',
                    style: FontManager.h2_14_400(color: Theme.of(context).appBarTheme.iconTheme?.color, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${order.products.isNotEmpty ? order.products[0]['provider'] : ''}',
                              style: FontManager.h2_14_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              order.deliveryAddress,
                              style: FontManager.h3_12_400(color: ColorManager.grayShades[400]),
                              textAlign: TextAlign.right,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Icon(Icons.location_on_outlined, color: ColorManager.primary, size: 24.w),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),

            // Action Buttons
            if (order.status == 'جديد' || order.status == 'قيد التحضير')
              Column(
                children: [
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      // Expanded(
                      //   child: OutlinedButton(
                      //     onPressed: () {},
                      //     style: OutlinedButton.styleFrom(
                      //       side: BorderSide(color: ColorManager.primary),
                      //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                      //       padding: EdgeInsets.symmetric(vertical: 16.h),
                      //     ),
                      //     child: Text(
                      //       'التواصل مع الدعم',
                      //       style: FontManager.h2_14_400(color: ColorManager.primary, fontWeight: FontWeight.bold),
                      //     ),
                      //   ),
                      // ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: TextButton(
                          onPressed: () => Get.find<OrdersController>().cancelOrder(order),
                          style: TextButton.styleFrom(
                            backgroundColor: ColorManager.error.withOpacity(0.1),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                          ),
                          child: Text(
                            'إلغاء الطلب',
                            style: FontManager.h2_14_400(color: ColorManager.error, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            else if (order.status == 'مكتمل')
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed(
                        Routes.SERVICE_EVALUATION,
                        arguments: {
                          'id': order.id,
                          'products': order.products,
                        },
                      ),
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: ColorManager.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        backgroundColor: Theme.of(context).cardColor,
                        elevation: 0,
                      ),
                      child: Text(
                        'تقييم مزود الخدمة',
                        style: FontManager.h2_14_400(color: ColorManager.primary, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              )
            // else
            // SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context, OrderItem order) {
    final bool isService = order.products.isNotEmpty && (order.products[0]['title']?.toString().contains('خدمة') ?? false);

    final List<Map<String, dynamic>> steps;
    if (isService) {
      steps = [
        {'title': 'تم استلام الطلب', 'time': '10:30 صباحاً', 'done': true},
        {'title': 'في الطريق', 'time': '11:15 صباحاً', 'done': true},
        {'title': 'في موقع الطلب', 'time': '11:15 صباحاً', 'done': true},
        {'title': 'تم الخدمة', 'time': 'متوقع الوصول قريباً', 'done': true, 'current': false},
      ];
    } else {
      steps = [
        {'title': 'تم استلام الطلب', 'time': '10:30 صباحاً', 'done': true},
        {'title': 'جاري تجهيز الطلب', 'time': '11:15 صباحاً', 'done': true},
        {'title': 'تم التوصيل', 'time': 'متوقع الوصول قريباً', 'done': true, 'current': false},
      ];
    }

    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        final isLast = index == steps.length - 1;
        final isDone = step['done'] as bool;
        final isCurrent = step['current'] == true;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  AnimatedContainer(
                    duration: Duration(milliseconds: 500),
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCurrent ? ColorManager.primary : (isDone ? Color(0xFF1ABC9C) : Colors.white),
                      border: Border.all(
                        color: isCurrent ? ColorManager.primary : (isDone ? Color(0xFF1ABC9C) : ColorManager.grayShades[200]!),
                        width: 2,
                      ),
                      boxShadow: [
                        if (isCurrent)
                          BoxShadow(color: ColorManager.primary.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 3)),
                      ],
                    ),
                    child: Center(
                      child: isCurrent
                          ? Icon(Icons.circle, color: Colors.white, size: 8.w)
                          : (isDone ? Icon(Icons.check, color: Colors.white, size: 14.w) : null),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2.w,
                        margin: EdgeInsets.symmetric(vertical: 4.h),
                        decoration: BoxDecoration(
                          color: isDone ? Color(0xFF1ABC9C).withOpacity(0.5) : ColorManager.grayShades[200],
                          borderRadius: BorderRadius.circular(1.r),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step['title'] as String,
                        style: FontManager.h2_14_400(
                          color: isCurrent ? ColorManager.primary : (isDone ? Theme.of(context).colorScheme.onSurface : ColorManager.grayShades[400]),
                          fontWeight: (isCurrent || isDone) ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        step['time'] as String,
                        style: FontManager.h3_10_400(color: ColorManager.grayShades[300]),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildProductItem(BuildContext context, Map<String, dynamic> product) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 70.w,
            height: 70.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              image: product['image'] != null ? DecorationImage(
                image: AssetImage(product['image']),
                fit: BoxFit.cover,
              ) : null,
            ),
            child: product['image'] == null ? Icon(Icons.shopping_bag_outlined, color: ColorManager.primary) : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['title'] ?? '',
                  style: FontManager.h2_14_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
                ),
                if (product['provider'] != null)
                  Text(
                    'المزود: ${product['provider']}',
                    style: FontManager.h3_10_400(color: ColorManager.grayShades[500]),
                  ),
                if (product['date'] != null && product['date'].toString().isNotEmpty)
                  Text(
                    '${product['date']} ${product['time'] ?? ''}',
                    style: FontManager.h3_10_400(color: ColorManager.primary),
                  ),
                if (product['description'] != null && product['description'].toString().isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      product['description'],
                      style: FontManager.h3_10_400(color: ColorManager.grayShades[600]),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                if (product['photos'] != null && (product['photos'] as List).isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: SizedBox(
                      height: 50.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: (product['photos'] as List).length,
                        itemBuilder: (context, index) {
                          final path = (product['photos'] as List)[index].toString();
                          return Container(
                            width: 50.h,
                            margin: EdgeInsets.only(right: 8.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              image: DecorationImage(
                                image: path.startsWith('assets')
                                    ? AssetImage(path) as ImageProvider
                                    : FileImage(File(path)) as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'الكمية: ${product['quantity'] ?? 1}',
                      style: FontManager.h3_12_400(color: ColorManager.grayShades[400]),
                    ),
                    Text(
                      '${product['price'] ?? '0.00'} ر.س',
                      style: FontManager.h2_14_400(color: ColorManager.primary, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(BuildContext context, String label, String value, {bool isTotal = false, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          value,
          style: isTotal
              ? FontManager.h2_16_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)
              : FontManager.h2_14_400(color: isDiscount ? const Color(0xFF1ABC9C) : Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: isTotal
              ? FontManager.h2_14_400(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)
              : FontManager.h3_12_400(color: ColorManager.grayShades[300]),
        ),
      ],
    );
  }
}