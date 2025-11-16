import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quickcart/data/token_manager.dart';

class TopNavigationBar extends StatelessWidget {
  const TopNavigationBar({super.key});

  bool _isActive(BuildContext context, String route) {
    final location = GoRouterState.of(context).matchedLocation;
    return location == route || location.startsWith(route);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          _buildNavItem(
            context,
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: 'Home',
            route: '/home',
            isActive: _isActive(context, '/home'),
          ),
          _buildNavItem(
            context,
            icon: Icons.search_outlined,
            activeIcon: Icons.search,
            label: 'Search',
            route: '/search',
            isActive: _isActive(context, '/search'),
          ),
          _buildNavItem(
            context,
            icon: Icons.category_outlined,
            activeIcon: Icons.category,
            label: 'Categories',
            route: '/search',
            isActive: _isActive(context, '/search') && GoRouterState.of(context).uri.queryParameters.containsKey('category_id'),
          ),
          _buildNavItem(
            context,
            icon: Icons.shopping_cart_outlined,
            activeIcon: Icons.shopping_cart,
            label: 'Cart',
            route: '/cart',
            isActive: _isActive(context, '/cart'),
          ),
          _buildNavItem(
            context,
            icon: Icons.person_outline,
            activeIcon: Icons.person,
            label: 'Account',
            route: '/home',
            isActive: false,
            onTap: () {
              // Show account menu
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person),
                        title: const Text('Profile'),
                        onTap: () {
                          Navigator.pop(context);
                          // Navigate to profile if exists
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.shopping_bag_outlined),
                        title: const Text('Orders'),
                        onTap: () {
                          Navigator.pop(context);
                          // Navigate to orders if exists
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.logout),
                        title: const Text('Logout'),
                        onTap: () {
                          Navigator.pop(context);
                          TokenManager.clear();
                          context.go('/welcome');
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required String route,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap ?? () => context.go(route),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? activeIcon : icon,
                color: isActive ? const Color(0xFF6366F1) : Colors.grey[600],
                size: 22,
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: isActive ? const Color(0xFF6366F1) : Colors.grey[600],
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

