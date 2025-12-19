// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:gap/gap.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:phosphor_flutter/phosphor_flutter.dart';
// import '../../core/widgets/ui_state.dart';
// import 'login_controller.dart';
//
// class LoginView extends StatelessWidget {
//   LoginView({super.key});
//
//   // Initialize controller
//   final LoginController controller = Get.put(LoginController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: SafeArea(
//         child: AsyncStateBuilder<LoginController>(
//           controller: controller,
//           isLoading: controller.isLoading,
//           errorMessage: controller.errorMessage,
//           loadingText: 'Signing you in...',
//           scaleFactor: 0.85,
//           onRetry: () {
//             controller.errorMessage.value = '';
//             controller.isLoading.value = false;
//           },
//           builder: (ctrl) {
//             return SizedBox(
//               height: MediaQuery.of(context).size.height,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 24.w),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       children: [
//                         Gap(40.h),
//                         _buildHeader(),
//                         Gap(32.h),
//                         _buildProgressIndicator(),
//                         Gap(32.h),
//                         Obx(
//                               () => ctrl.currentStep.value == 0
//                               ? _buildEmployeeIdStep()
//                               : _buildPasswordStep(),
//                         ),
//                       ],
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 24.h),
//                       child: _buildFooter(),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Column(
//       children: [
//         Container(
//           width: 100.w,
//           height: 100.w,
//           decoration: BoxDecoration(
//             color: const Color(0xFF2563EB),
//             borderRadius: BorderRadius.circular(28.r),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF2563EB).withOpacity(0.3),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: Icon(
//             PhosphorIcons.shield(PhosphorIconsStyle.regular),
//             size: 50.sp,
//             color: Colors.white,
//           ),
//         ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
//         Gap(20.h),
//         Text(
//           'Security Guard Portal',
//           style: GoogleFonts.poppins(
//             fontSize: 24.sp,
//             fontWeight: FontWeight.w600,
//             color: const Color(0xFF1F2937),
//           ),
//         ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3, end: 0),
//         Gap(8.h),
//         Obx(() => Text(
//           controller.currentStep.value == 0
//               ? 'Welcome back! Enter your Employee ID to continue'
//               : 'Enter your password to sign in',
//           textAlign: TextAlign.center,
//           style: GoogleFonts.poppins(
//             fontSize: 13.sp,
//             color: const Color(0xFF6B7280),
//             height: 1.4,
//           ),
//         ).animate().fadeIn(duration: 500.ms, delay: 200.ms)),
//       ],
//     );
//   }
//
//   Widget _buildProgressIndicator() {
//     return Obx(() => Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _buildProgressDot(true),
//         Gap(12.w),
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           width: 100.w,
//           height: 2.h,
//           color: controller.currentStep.value == 1
//               ? const Color(0xFF2563EB)
//               : const Color(0xFFE5E7EB),
//         ),
//         Gap(12.w),
//         _buildProgressDot(controller.currentStep.value == 1),
//       ],
//     ));
//   }
//
//   Widget _buildProgressDot(bool isActive) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       width: 12.w,
//       height: 12.w,
//       decoration: BoxDecoration(
//         color: isActive ? const Color(0xFF2563EB) : const Color(0xFFE5E7EB),
//         shape: BoxShape.circle,
//       ),
//     );
//   }
//
//   Widget _buildEmployeeIdStep() {
//     return Form(
//       key: controller.employeeIdFormKey,
//       child: Container(
//         padding: EdgeInsets.all(20.w),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 20,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Employee ID',
//               style: GoogleFonts.poppins(
//                 fontSize: 13.sp,
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF374151),
//               ),
//             ),
//             Gap(10.h),
//             TextFormField(
//               controller: controller.employeeIdController,
//               validator: controller.validateEmployeeId,
//               textInputAction: TextInputAction.next,
//               style: GoogleFonts.poppins(
//                 fontSize: 15.sp,
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF1F2937),
//               ),
//               decoration: InputDecoration(
//                 hintText: 'Enter your Employee ID',
//                 hintStyle: GoogleFonts.poppins(
//                   fontSize: 13.sp,
//                   color: const Color(0xFF9CA3AF),
//                 ),
//                 prefixIcon: Icon(
//                   PhosphorIcons.identificationCard(PhosphorIconsStyle.regular),
//                   color: const Color(0xFF6B7280),
//                   size: 22.sp,
//                 ),
//                 filled: true,
//                 fillColor: const Color(0xFFF9FAFB),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFF2563EB),
//                     width: 2,
//                   ),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFFE5E7EB),
//                     width: 1.5,
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFF2563EB),
//                     width: 2,
//                   ),
//                 ),
//                 errorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Colors.red,
//                     width: 1.5,
//                   ),
//                 ),
//                 focusedErrorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Colors.red,
//                     width: 2,
//                   ),
//                 ),
//                 contentPadding: EdgeInsets.symmetric(
//                   horizontal: 14.w,
//                   vertical: 14.h,
//                 ),
//               ),
//             ),
//             Gap(20.h),
//             SizedBox(
//               width: double.infinity,
//               height: 50.h,
//               child: ElevatedButton(
//                 onPressed: controller.goToPasswordStep,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF2563EB),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14.r),
//                   ),
//                   elevation: 0,
//                 ),
//                 child: Text(
//                   'Continue',
//                   style: GoogleFonts.poppins(
//                     fontSize: 15.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0),
//     );
//   }
//
//   Widget _buildPasswordStep() {
//     return Form(
//       key: controller.passwordFormKey,
//       child: Container(
//         padding: EdgeInsets.all(20.w),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 20,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 InkWell(
//                   onTap: controller.goBackToEmployeeId,
//                   child: Container(
//                     width: 38.w,
//                     height: 38.w,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF3F4F6),
//                       borderRadius: BorderRadius.circular(11.r),
//                     ),
//                     child: Icon(
//                       PhosphorIcons.caretLeft(PhosphorIconsStyle.regular),
//                       size: 18.sp,
//                       color: const Color(0xFF374151),
//                     ),
//                   ),
//                 ),
//                 Gap(14.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Employee ID',
//                         style: GoogleFonts.poppins(
//                           fontSize: 11.sp,
//                           color: const Color(0xFF6B7280),
//                         ),
//                       ),
//                       Text(
//                         controller.employeeIdController.text,
//                         style: GoogleFonts.poppins(
//                           fontSize: 15.sp,
//                           fontWeight: FontWeight.w600,
//                           color: const Color(0xFF1F2937),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             Gap(20.h),
//             Text(
//               'Password',
//               style: GoogleFonts.poppins(
//                 fontSize: 13.sp,
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF374151),
//               ),
//             ),
//             Gap(10.h),
//             Obx(() => TextFormField(
//               controller: controller.passwordController,
//               validator: controller.validatePassword,
//               obscureText: !controller.isPasswordVisible.value,
//               textInputAction: TextInputAction.done,
//               onFieldSubmitted: (_) => controller.login(),
//               style: GoogleFonts.poppins(
//                 fontSize: 15.sp,
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF1F2937),
//               ),
//               decoration: InputDecoration(
//                 hintText: 'Enter your password',
//                 hintStyle: GoogleFonts.poppins(
//                   fontSize: 13.sp,
//                   color: const Color(0xFF9CA3AF),
//                 ),
//                 prefixIcon: Icon(
//                   PhosphorIcons.lock(PhosphorIconsStyle.regular),
//                   color: const Color(0xFF6B7280),
//                   size: 22.sp,
//                 ),
//                 suffixIcon: IconButton(
//                   onPressed: controller.togglePasswordVisibility,
//                   icon: Icon(
//                     controller.isPasswordVisible.value
//                         ? PhosphorIcons.eye(PhosphorIconsStyle.regular)
//                         : PhosphorIcons.eyeSlash(
//                         PhosphorIconsStyle.regular),
//                     color: const Color(0xFF6B7280),
//                     size: 22.sp,
//                   ),
//                 ),
//                 filled: true,
//                 fillColor: const Color(0xFFF9FAFB),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFF2563EB),
//                     width: 2,
//                   ),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFFE5E7EB),
//                     width: 1.5,
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Color(0xFF2563EB),
//                     width: 2,
//                   ),
//                 ),
//                 errorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Colors.red,
//                     width: 1.5,
//                   ),
//                 ),
//                 focusedErrorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14.r),
//                   borderSide: const BorderSide(
//                     color: Colors.red,
//                     width: 2,
//                   ),
//                 ),
//                 contentPadding: EdgeInsets.symmetric(
//                   horizontal: 14.w,
//                   vertical: 14.h,
//                 ),
//               ),
//             )),
//             Gap(20.h),
//             SizedBox(
//               width: double.infinity,
//               height: 50.h,
//               child: ElevatedButton(
//                 onPressed: controller.login,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF2563EB),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14.r),
//                   ),
//                   elevation: 0,
//                 ),
//                 child: Text(
//                   'Sign In',
//                   style: GoogleFonts.poppins(
//                     fontSize: 15.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.2, end: 0),
//     );
//   }
//
//   Widget _buildFooter() {
//     return Column(
//       children: [
//         Text(
//           'Housing Society Security System',
//           style: GoogleFonts.poppins(
//             fontSize: 14.sp,
//             fontWeight: FontWeight.w500,
//             color: const Color(0xFF374151),
//           ),
//         ),
//         Gap(6.h),
//         Text(
//           'Secure • Reliable • Professional',
//           style: GoogleFonts.poppins(
//             fontSize: 12.sp,
//             color: const Color(0xFF9CA3AF),
//             letterSpacing: 1.2,
//           ),
//         ),
//       ],
//     ).animate().fadeIn(duration: 500.ms, delay: 400.ms);
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme_toggle.dart';
import '../../core/widgets/ui_state.dart';
import '../../core/theme/app_theme.dart';

// ==================== DEMO CONTROLLER ====================
class AsyncStateDemoController extends GetxController {
  // State variables
  final isLoading = false.obs;
  final errorMessage = "".obs;
  final dataList = <String>[].obs;
  final dataMap = <String, dynamic>{}.obs;
  final counter = 0.obs;

  // Simulate loading data
  Future<void> loadData() async {
    isLoading.value = true;
    errorMessage.value = "";

    await Future.delayed(const Duration(seconds: 2));

    // Simulate random success/failure
    if (DateTime.now().second % 3 == 0) {
      errorMessage.value = "Failed to load data. Network timeout.";
    } else {
      dataList.value = List.generate(5, (i) => "Item ${i + 1}");
      dataMap.value = {
        'title': 'Demo Data',
        'count': dataList.length,
        'timestamp': DateTime.now().toString(),
      };
    }

    isLoading.value = false;
  }

  // Simulate error
  void triggerError() {
    errorMessage.value = "This is a simulated error message!";
  }

  // Clear data to show empty state
  void clearData() {
    dataList.clear();
    dataMap.clear();
    errorMessage.value = "";
  }

  // Add item to demonstrate reactive updates
  void addItem() {
    counter.value++;
    dataList.add("New Item ${counter.value}");
  }

  // Simulate refresh
  Future<void> refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    dataList.value = List.generate(
        3 + DateTime.now().second % 5,
            (i) => "Refreshed Item ${i + 1}"
    );
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }
}

// ==================== DEMO VIEW ====================
class AsyncStateDemoView extends StatelessWidget {
  AsyncStateDemoView({super.key});

  final controller = Get.put(AsyncStateDemoController());

  @override
  Widget build(BuildContext context,) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'AsyncStateBuilder Demo',
          style: theme.textTheme.headlineMedium,
        ),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        elevation: 0,
        actions: const [
          ThemeToggleIconButton(),
        ],
      ),
      body: Column(
        children: [
          _buildControlPanel(theme, isDark),
          Expanded(
            child: _buildAsyncStateDemo(theme, isDark),
          ),
        ],
      ),
    );
  }

  // ==================== CONTROL PANEL ====================
  Widget _buildControlPanel(ThemeData theme, bool isDark) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: isDark ? AppTheme.darkShadowSmall : AppTheme.shadowSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Control Panel',
            style: theme.textTheme.titleLarge,
          ),
          Gap(AppTheme.space12),
          Wrap(
            spacing: AppTheme.space8,
            runSpacing: AppTheme.space8,
            children: [
              _buildControlButton(
                'Load Data',
                PhosphorIcons.downloadSimple(PhosphorIconsStyle.bold),
                AppTheme.info,
                    () => controller.loadData(),
                theme,
              ),
              _buildControlButton(
                'Trigger Error',
                PhosphorIcons.warning(PhosphorIconsStyle.bold),
                AppTheme.error,
                    () => controller.triggerError(),
                theme,
              ),
              _buildControlButton(
                'Clear Data',
                PhosphorIcons.trash(PhosphorIconsStyle.bold),
                AppTheme.warning,
                    () => controller.clearData(),
                theme,
              ),
              _buildControlButton(
                'Add Item',
                PhosphorIcons.plus(PhosphorIconsStyle.bold),
                AppTheme.success,
                    () => controller.addItem(),
                theme,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(
      String label,
      IconData icon,
      Color color,
      VoidCallback onPressed,
      ThemeData theme,
      ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16.sp),
      label: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: Colors.white,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: AppTheme.space12,
          vertical: AppTheme.space8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        ),
        elevation: 0,
      ),
    );
  }

  // ==================== ASYNC STATE BUILDER DEMO ====================
  Widget _buildAsyncStateDemo(ThemeData theme, bool isDark) {
    return AsyncStateBuilder<AsyncStateDemoController>(
      controller: controller,
      isLoading: controller.isLoading,
      errorMessage: controller.errorMessage,

      // ✅ Loading state customization
      loadingText: 'Fetching your data...',
      scaleFactor: 0.9,

      // ✅ Empty state detection
      isEmpty: (ctrl) => ctrl.dataList.isEmpty,
      emptyStateText: 'No items available',

      // ✅ Error state customization
      errorTitle: 'Data Loading Failed',

      // ✅ Retry functionality
      onRetry: () {
        controller.errorMessage.value = '';
        controller.isLoading.value = false;
        controller.loadData();
      },

      // ✅ Pull-to-refresh
      onRefresh: () => controller.refreshData(),

      // ✅ Observe reactive data for real-time updates
      observeData: [
        controller.dataList,
        controller.dataMap,
        controller.counter,
      ],

      // ✅ Builder - Success state
      builder: (ctrl) {
        return ListView(
          padding: EdgeInsets.all(AppTheme.space16),
          children: [
            _buildInfoCard(theme, isDark),
            Gap(AppTheme.space16),
            _buildDataMapCard(theme, isDark),
            Gap(AppTheme.space16),
            _buildDataListCard(theme, isDark),
            Gap(AppTheme.space16),
            _buildFeaturesCard(theme, isDark),
          ],
        );
      },
    );
  }

  // ==================== SUCCESS STATE WIDGETS ====================

  Widget _buildInfoCard(ThemeData theme, bool isDark) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.info.withOpacity(0.15)
            : AppTheme.info.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(
          color: AppTheme.info.withOpacity(isDark ? 0.3 : 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            PhosphorIcons.info(PhosphorIconsStyle.fill),
            color: AppTheme.info,
            size: 24.sp,
          ),
          Gap(AppTheme.space12),
          Expanded(
            child: Text(
              'Pull down to refresh the data!',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.info,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataMapCard(ThemeData theme, bool isDark) {
    return Obx(() => Container(
      padding: EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        boxShadow: isDark ? AppTheme.darkShadowSmall : AppTheme.shadowSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                PhosphorIcons.database(PhosphorIconsStyle.bold),
                color: theme.colorScheme.primary,
                size: 20.sp,
              ),
              Gap(AppTheme.space8),
              Text(
                'Data Map (Reactive)',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          Gap(AppTheme.space12),
          ...controller.dataMap.entries.map((entry) => Padding(
            padding: EdgeInsets.only(bottom: AppTheme.space8),
            child: Row(
              children: [
                Text(
                  '${entry.key}: ',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                Expanded(
                  child: Text(
                    '${entry.value}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    ));
  }

  Widget _buildDataListCard(ThemeData theme, bool isDark) {
    return Obx(() => Container(
      padding: EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        boxShadow: isDark ? AppTheme.darkShadowSmall : AppTheme.shadowSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                PhosphorIcons.listBullets(PhosphorIconsStyle.bold),
                color: AppTheme.success,
                size: 20.sp,
              ),
              Gap(AppTheme.space8),
              Text(
                'Data List (${controller.dataList.length} items)',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          Gap(AppTheme.space12),
          ...controller.dataList.map((item) => Container(
            margin: EdgeInsets.only(bottom: AppTheme.space8),
            padding: EdgeInsets.all(AppTheme.space12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              border: Border.all(
                color: theme.colorScheme.outline.withOpacity(0.5),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  PhosphorIcons.checkCircle(PhosphorIconsStyle.fill),
                  color: AppTheme.success,
                  size: 18.sp,
                ),
                Gap(AppTheme.space12),
                Text(
                  item,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          )),
        ],
      ),
    ));
  }

  Widget _buildFeaturesCard(ThemeData theme, bool isDark) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.accent.withOpacity(0.15)
            : AppTheme.accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(
          color: AppTheme.accent.withOpacity(isDark ? 0.3 : 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✨ AsyncStateBuilder Features',
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark ? AppTheme.accentLight : AppTheme.accent,
            ),
          ),
          Gap(AppTheme.space12),
          ...[
            '✅ Automatic loading state handling',
            '✅ Error state with retry functionality',
            '✅ Empty state detection',
            '✅ Pull-to-refresh support',
            '✅ Real-time reactive updates',
            '✅ Custom widget replacements',
            '✅ Configurable scale & text',
          ].map((feature) => Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Text(
              feature,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isDark ? AppTheme.darkTextSecondary : AppTheme.accent.withOpacity(0.9),
                height: 1.4,
              ),
            ),
          )),
        ],
      ),
    );
  }
}