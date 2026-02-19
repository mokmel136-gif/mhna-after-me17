import 'package:get/get.dart';

import '../modules/Service_evaluation/bindings/service_evaluation_binding.dart';
import '../modules/Service_evaluation/views/service_evaluation_view.dart';
import '../modules/account_information/bindings/account_information_binding.dart';
import '../modules/account_information/views/account_information_view.dart';
import '../modules/add_product/bindings/add_product_binding.dart';
import '../modules/add_product/views/add_product_view.dart';
import '../modules/address/bindings/address_binding.dart';
import '../modules/address/views/address_view.dart';
import '../modules/all_seller/bindings/all_seller_binding.dart';
import '../modules/all_seller/views/all_seller_view.dart';
import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/controllers/cart_controller.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/change_user_password/bindings/change_user_password_binding.dart';
import '../modules/change_user_password/views/change_user_password_view.dart';
import '../modules/chat_ai/bindings/chat_ai_binding.dart';
import '../modules/chat_ai/views/chat_ai_view.dart';
import '../modules/checkout/bindings/checkout_binding.dart';
import '../modules/checkout/views/checkout_view.dart';
import '../modules/complaints/bindings/complaints_binding.dart';
import '../modules/complaints/views/complaints_view.dart';
import '../modules/data_user_modification/bindings/data_user_modification_binding.dart';
import '../modules/data_user_modification/views/data_user_modification_view.dart';
import '../modules/favorites/bindings/favorites_binding.dart';
import '../modules/favorites/controllers/favorites_service.dart';
import '../modules/favorites/views/favorites_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/controllers/home_controller.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/main/controllers/main_controller.dart';
import '../modules/main/views/main_view.dart';
import '../modules/my_products/bindings/my_products_binding.dart';
import '../modules/my_products/views/my_products_view.dart';
import '../modules/notifications/bindings/notifications_binding.dart';
import '../modules/notifications/views/notifications_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/orders/bindings/orders_binding.dart';
import '../modules/orders/controllers/orders_controller.dart';
import '../modules/orders/views/orders_view.dart';
import '../modules/pieces/bindings/pieces_binding.dart';
import '../modules/pieces/controllers/pieces_controller.dart';
import '../modules/pieces/views/pieces_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/controllers/profile_controller.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/provider_dashboard/bindings/provider_dashboard_binding.dart';
import '../modules/provider_dashboard/views/provider_dashboard_view.dart';
import '../modules/provider_dashboard/views/provider_my_services_view.dart';
import '../modules/provider_dashboard/views/provider_order_details_view.dart';
import '../modules/provider_dashboard/views/provider_workflow_view.dart';
import '../modules/provider_data/bindings/provider_data_binding.dart';
import '../modules/provider_data/views/provider_data_view.dart';
import '../modules/sear_ch/bindings/sear_ch_binding.dart';
import '../modules/sear_ch/views/sear_ch_view.dart';
import '../modules/service_providers/bindings/service_providers_binding.dart';
import '../modules/service_providers/views/service_providers_view.dart';
import '../modules/service_request/bindings/service_request_binding.dart';
import '../modules/service_request/views/service_request_view.dart';
import '../modules/services/bindings/services_binding.dart';
import '../modules/services/controllers/services_controller.dart';
import '../modules/services/views/services_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/sign_up/bindings/sign_up_binding.dart';
import '../modules/sign_up/views/sign_up_view.dart';
import '../modules/splashscreen/splash_screen.dart';
import '../modules/store_data/bindings/store_data_binding.dart';
import '../modules/store_data/views/store_data_view.dart';
import '../modules/store_evaluation/bindings/store_evaluation_binding.dart';
import '../modules/store_evaluation/views/store_evaluation_view.dart';
import '../modules/user_data/bindings/user_data_binding.dart';
import '../modules/user_data/views/user_data_view.dart';
import '../modules/vendor_dashboard/bindings/vendor_dashboard_binding.dart';
import '../modules/vendor_dashboard/views/vendor_dashboard_view.dart';
import '../modules/vendor_order_details/bindings/vendor_order_details_binding.dart';
import '../modules/vendor_order_details/views/vendor_order_details_view.dart';
import '../modules/vendor_orders/bindings/vendor_orders_binding.dart';
import '../modules/vendor_orders/views/vendor_orders_view.dart';
import '../modules/vendor_reports/bindings/vendor_reports_binding.dart';
import '../modules/vendor_reports/views/vendor_reports_view.dart';
import '../modules/vendor_reviews/bindings/vendor_reviews_binding.dart';
import '../modules/vendor_reviews/views/vendor_reviews_view.dart';
import '../modules/vendor_sales/bindings/vendor_sales_binding.dart';
import '../modules/vendor_sales/views/vendor_sales_view.dart';
import '../modules/vendor_settings/bindings/vendor_settings_binding.dart';
import '../modules/vendor_settings/views/sub_views/vendor_store_data_view.dart';
import '../modules/vendor_settings/views/vendor_settings_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(name: "/splash", page: () => Splash_Screen()),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
    ),
    GetPage(
      name: _Paths.PIECES,
      page: () => const PiecesView(),
      binding: PiecesBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH,
      page: () => const SearChView(),
      binding: SearChBinding(),
    ),
    GetPage(
      name: _Paths.SERVICES,
      page: () => ServicesView(),
      binding: ServicesBinding(),
    ),
    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: _Paths.CHECKOUT,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESS,
      page: () => const AddressView(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: _Paths.ORDERS,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: _Paths.SERVICE_PROVIDERS,
      page: () => const ServiceProvidersView(),
      binding: ServiceProvidersBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATIONS,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.FAVORITES,
      page: () => const FavoritesView(),
      binding: FavoritesBinding(),
    ),
    GetPage(
      name: _Paths.SERVICE_REQUEST,
      page: () => const ServiceRequestView(),
      binding: ServiceRequestBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.STORE_DATA,
      page: () => StoreDataView(),
      binding: StoreDataBinding(),
    ),
    GetPage(
      name: _Paths.PROVIDER_DATA,
      page: () => ProviderDataView(),
      binding: ProviderDataBinding(),
    ),
    GetPage(
      name: _Paths.USER_DATA,
      page: () => const UserDataView(),
      binding: UserDataBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_DASHBOARD,
      page: () => VendorDashboardView(),
      binding: VendorDashboardBinding(),
    ),
    GetPage(
      name: _Paths.MY_PRODUCTS,
      page: () => const MyProductsView(),
      binding: MyProductsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT,
      page: () => const AddProductView(),
      binding: AddProductBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_ORDERS,
      page: () => const VendorOrdersView(),
      binding: VendorOrdersBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_SETTINGS,
      page: () => const VendorSettingsView(),
      binding: VendorSettingsBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_SALES,
      page: () => const VendorSalesView(),
      binding: VendorSalesBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_ORDER_DETAILS,
      page: () => const VendorOrderDetailsView(),
      binding: VendorOrderDetailsBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_STORE_DATA,
      page: () => const VendorStoreDataView(),
    ),
    GetPage(
      name: _Paths.VENDOR_REPORTS,
      page: () => const VendorReportsView(),
      binding: VendorReportsBinding(),
    ),
    GetPage(
      name: _Paths.PROVIDER_DASHBOARD,
      page: () => ProviderDashboardView(),
      binding: ProviderDashboardBinding(),
    ),
    GetPage(
      name: _Paths.PROVIDER_ORDER_DETAILS,
      page: () => const ProviderOrderDetailsView(),
    ),
    GetPage(
      name: _Paths.PROVIDER_WORKFLOW,
      page: () => const ProviderWorkflowView(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.SERVICE_EVALUATION,
      page: () => const ServiceEvaluationView(),
      binding: ServiceEvaluationBinding(),
    ),
    GetPage(
      name: _Paths.STORE_EVALUATION,
      page: () => const StoreEvaluationView(),
      binding: StoreEvaluationBinding(),
    ),
    GetPage(
      name: _Paths.CHAT_AI,
      page: () => const ChatAiView(),
      binding: ChatAiBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_INFORMATION,
      page: () => const AccountInformationView(),
      binding: AccountInformationBinding(),
    ),
    GetPage(
      name: _Paths.DATA_USER_MODIFICATION,
      page: () => const DataUserModificationView(),
      binding: DataUserModificationBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_USER_PASSWORD,
      page: () => const ChangeUserPasswordView(),
      binding: ChangeUserPasswordBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_REVIEWS,
      page: () => const VendorReviewsView(),
      binding: VendorReviewsBinding(),
    ),
    GetPage(
      name: _Paths.ALL_SELLER,
      page: () => const AllSellerView(),
      binding: AllSellerBinding(),
    ),
    GetPage(
      name: _Paths.COMPLAINTS,
      page: () => const ComplaintsView(),
      binding: ComplaintsBinding(),
    ),
  ];
}
