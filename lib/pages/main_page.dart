import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mobile1/controllers/main_controller.dart';
import 'package:mobile1/pages/dashboard_page.dart';
import 'package:mobile1/pages/activity_page.dart';
import 'package:mobile1/pages/profile_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final MainController controller = Get.put(MainController());
    const pages = [DashboardPage(), ActivityPage(), ProfilePage()];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      extendBody: true,
      body: Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: IndexedStack(
            key: ValueKey<int>(controller.currentIndex.value),
            index: controller.currentIndex.value,
            children: pages,
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
          child: Container(
            height: 68,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Obx(
              () => Row(
                children: [
                  _buildDynamicPopItem(
                    controller: controller,
                    index: 0,
                    activeIcon: Icons.grid_view_rounded,
                    inactiveIcon: Icons.grid_view_outlined,
                    label: 'Dashboard',
                  ),
                  _buildDynamicPopItem(
                    controller: controller,
                    index: 1,
                    activeIcon: Icons.bolt_rounded,
                    inactiveIcon: Icons.bolt_outlined,
                    label: 'Aktivitas',
                  ),
                  _buildDynamicPopItem(
                    controller: controller,
                    index: 2,
                    activeIcon: Icons.person_rounded,
                    inactiveIcon: Icons.person_outline_rounded,
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDynamicPopItem({
    required MainController controller,
    required int index,
    required IconData activeIcon,
    required IconData inactiveIcon,
    String label = '',
  }) {
    final bool isSelected = controller.currentIndex.value == index;
    const Color primaryColor = Color(0xFF4F46E5);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (!isSelected) {
            HapticFeedback.lightImpact();
            controller.changePage(index);
          }
        },
        behavior: HitTestBehavior.opaque,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 380),
              curve: Curves.easeOutCubic,
              top: isSelected ? -22 : 10,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                width: isSelected ? 54 : 36,
                height: isSelected ? 54 : 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(isSelected ? 18 : 12),
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF4F46E5), Color(0xFF0284C7)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.transparent,
                    width: isSelected ? 3.5 : 0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? primaryColor.withValues(alpha: 0.36)
                          : Colors.transparent,
                      blurRadius: isSelected ? 16 : 0,
                      offset: Offset(0, isSelected ? 6 : 0),
                    ),
                  ],
                ),
                child: Icon(
                  isSelected ? activeIcon : inactiveIcon,
                  size: isSelected ? 25 : 22,
                  color: isSelected ? Colors.white : const Color(0xFF94A3B8),
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? primaryColor : const Color(0xFF64748B),
                  letterSpacing: isSelected ? 0.2 : 0.0,
                ),
                child: Text(label),
              ),
            ),
          ],
        ),
      ),
    );
  }
}