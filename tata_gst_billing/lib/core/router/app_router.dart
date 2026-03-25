import 'package:go_router/go_router.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/billing/billing_screen.dart';
import '../../presentation/screens/products/products_screen.dart';
import '../../presentation/screens/products/add_edit_product_screen.dart';
import '../../presentation/screens/invoice/invoice_preview_screen.dart';
import '../../presentation/screens/history/history_screen.dart';
import '../../presentation/screens/reports/reports_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';

class AppRoutes {
  static const home      = '/';
  static const billing   = '/billing';
  static const products  = '/products';
  static const addProduct = '/products/add';
  static const editProduct = '/products/:id/edit';
  static const invoice   = '/invoice/:id';
  static const history   = '/history';
  static const reports   = '/reports';
  static const settings  = '/settings';
}

final goRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: AppRoutes.billing,
      builder: (context, state) => const BillingScreen(),
    ),
    GoRoute(
      path: AppRoutes.products,
      builder: (context, state) => const ProductsScreen(),
    ),
    GoRoute(
      path: AppRoutes.addProduct,
      builder: (context, state) => const AddEditProductScreen(),
    ),
    GoRoute(
      path: AppRoutes.editProduct,
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return AddEditProductScreen(productId: id);
      },
    ),
    GoRoute(
      path: AppRoutes.invoice,
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return InvoicePreviewScreen(invoiceId: id);
      },
    ),
    GoRoute(
      path: AppRoutes.history,
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: AppRoutes.reports,
      builder: (context, state) => const ReportsScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
