import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';
import '../../../core/constants/app_strings.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer),
            child: Text(AppStrings.appName, style: Theme.of(context).textTheme.headlineMedium),
          ),
          ListTile(leading: const Icon(Icons.dashboard), title: const Text(AppStrings.dashboard), onTap: () => context.go(AppRoutes.home)),
          ListTile(leading: const Icon(Icons.receipt), title: const Text(AppStrings.billing), onTap: () => context.go(AppRoutes.billing)),
          ListTile(leading: const Icon(Icons.inventory), title: const Text(AppStrings.products), onTap: () => context.go(AppRoutes.products)),
          ListTile(leading: const Icon(Icons.history), title: const Text(AppStrings.history), onTap: () => context.go(AppRoutes.history)),
          ListTile(leading: const Icon(Icons.bar_chart), title: const Text(AppStrings.reports), onTap: () => context.go(AppRoutes.reports)),
          ListTile(leading: const Icon(Icons.settings), title: const Text(AppStrings.settings), onTap: () => context.go(AppRoutes.settings)),
        ],
      ),
    );
  }
}
