import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/driver_provider.dart';
import '../../../core/route/app_routes.dart';
import '../../../utils/app_strings.dart';
import '../../../utils/app_theme.dart';
import 'register_driver_dialog.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 400;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: AppColors.borderLight, height: 1),
      ),
      titleSpacing: isCompact ? 10 : 16,
      title: Consumer<DriverProvider>(
        builder: (context, provider, _) {
          final isBn = provider.isBengali;

          return Tooltip(
            message: isBn ? 'হোম পেজে যান ও রিফ্রেশ করুন' : 'Go Home & Refresh',
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                ScaffoldMessenger.of(context).clearSnackBars();
                provider.resetToHomeAndRefresh();
                if (Get.currentRoute != AppRoutes.home) {
                  Get.offAllNamed(AppRoutes.home);
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'JOT',
                              style: TextStyle(
                                fontSize: isCompact ? 17 : 20,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textDark,
                                letterSpacing: 0.4,
                              ),
                            ),
                            TextSpan(
                              text: 'POT',
                              style: TextStyle(
                                fontSize: isCompact ? 17 : 20,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primaryOrange,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (provider.isRefreshing) ...[
                        const SizedBox(width: 6),
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primaryOrange,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
      actions: [
        Consumer<DriverProvider>(
          builder: (context, provider, _) {
            final strings = AppStrings(provider.isBengali);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isCompact ? screenWidth * 0.44 : 260,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: isCompact ? 4 : 6,
                        vertical: 4,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        barrierColor: Colors.black.withValues(alpha: 0.3),
                        builder: (context) => const RegisterDriverDialog(),
                      );
                    },
                    child: Text(
                      strings.registerAsDriver,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontWeight: FontWeight.w600,
                        fontSize: isCompact ? 11 : 12.5,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: isCompact ? 4 : 8),

                // Language Selector Button [🌐 EN / বাংলা]
                InkWell(
                  onTap: () => provider.toggleLanguage(),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isCompact ? 8 : 10,
                      vertical: isCompact ? 4 : 5,
                    ),
                    decoration: BoxDecoration(
                      color: provider.isBengali
                          ? const Color(0xFFF8FAFC)
                          : const Color(0xFFEFF6FF),
                      border: Border.all(
                        color: provider.isBengali
                            ? AppColors.border
                            : const Color(0xFF3B82F6),
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.language,
                          size: isCompact ? 13 : 15,
                          color: provider.isBengali
                              ? AppColors.textDark
                              : const Color(0xFF1D4ED8),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          provider.isBengali ? 'English' : 'বাংলা',
                          style: TextStyle(
                            color: provider.isBengali
                                ? AppColors.textDark
                                : const Color(0xFF1D4ED8),
                            fontSize: isCompact ? 11 : 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        SizedBox(width: isCompact ? 8 : 12),
      ],
    );
  }
}
