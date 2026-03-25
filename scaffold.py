import os

project_dir = r"c:\Users\Administrator\Desktop\D24IT142\tata_gst_billing"

directories = [
    "lib/core/constants",
    "lib/core/theme",
    "lib/core/utils",
    "lib/core/router",
    "lib/data/models",
    "lib/data/repositories",
    "lib/providers",
    "lib/services",
    "lib/presentation/screens/dashboard",
    "lib/presentation/screens/billing/widgets",
    "lib/presentation/screens/products/widgets",
    "lib/presentation/screens/invoice/widgets",
    "lib/presentation/screens/history/widgets",
    "lib/presentation/screens/reports",
    "lib/presentation/screens/settings",
    "lib/presentation/widgets/common",
    "test/unit",
    "test/widget",
]

files = [
    "lib/app.dart",
    "lib/core/constants/app_colors.dart",
    "lib/core/constants/app_strings.dart",
    "lib/core/constants/app_dimensions.dart",
    "lib/core/constants/gst_constants.dart",
    "lib/core/theme/app_theme.dart",
    "lib/core/theme/light_theme.dart",
    "lib/core/theme/dark_theme.dart",
    "lib/core/utils/gst_calculator.dart",
    "lib/core/utils/currency_formatter.dart",
    "lib/core/utils/invoice_number_gen.dart",
    "lib/core/utils/amount_in_words.dart",
    "lib/core/utils/validators.dart",
    "lib/core/router/app_router.dart",
    "lib/data/models/product.dart",
    "lib/data/models/invoice.dart",
    "lib/data/models/invoice_item.dart",
    "lib/data/models/app_settings.dart",
    "lib/data/repositories/product_repository.dart",
    "lib/data/repositories/invoice_repository.dart",
    "lib/providers/cart_provider.dart",
    "lib/providers/product_provider.dart",
    "lib/providers/invoice_provider.dart",
    "lib/providers/settings_provider.dart",
    "lib/services/hive_service.dart",
    "lib/services/pdf_service.dart",
    "lib/services/backup_service.dart",
    "lib/presentation/screens/dashboard/dashboard_screen.dart",
    "lib/presentation/screens/billing/billing_screen.dart",
    "lib/presentation/screens/billing/widgets/product_search_bar.dart",
    "lib/presentation/screens/billing/widgets/cart_item_tile.dart",
    "lib/presentation/screens/billing/widgets/bill_summary_panel.dart",
    "lib/presentation/screens/billing/widgets/product_quick_grid.dart",
    "lib/presentation/screens/products/products_screen.dart",
    "lib/presentation/screens/products/add_edit_product_screen.dart",
    "lib/presentation/screens/products/widgets/product_card.dart",
    "lib/presentation/screens/invoice/invoice_preview_screen.dart",
    "lib/presentation/screens/invoice/widgets/invoice_pdf_widget.dart",
    "lib/presentation/screens/history/history_screen.dart",
    "lib/presentation/screens/history/widgets/invoice_list_tile.dart",
    "lib/presentation/screens/reports/reports_screen.dart",
    "lib/presentation/screens/settings/settings_screen.dart",
    "lib/presentation/widgets/common/app_drawer.dart",
    "lib/presentation/widgets/common/gst_badge.dart",
    "lib/presentation/widgets/common/empty_state_widget.dart",
    "lib/presentation/widgets/common/loading_overlay.dart",
    "lib/presentation/widgets/common/confirmation_dialog.dart",
    "test/unit/gst_calculator_test.dart",
    "test/unit/invoice_number_test.dart",
    "test/unit/amount_in_words_test.dart",
    "test/widget/billing_screen_test.dart",
]

for d in directories:
    os.makedirs(os.path.join(project_dir, d.replace('/', '\\')), exist_ok=True)

for f in files:
    path = os.path.join(project_dir, f.replace('/', '\\'))
    if not os.path.exists(path):
        with open(path, "w") as file:
            file.write("// placeholder\n")
