class AppUtils {
  // /// System.
  // static Future<void> hideLoader() async {
  //   if (Get.isDialogOpen!) Get.back();
  // }
  //
  // static Future<void> showLoader() async {
  //   Get.dialog(
  //     const Center(child: LoaderCircular()),
  //     barrierDismissible: false,
  //   );
  // }
  //
  // static void showLogDebug(String msg) {
  //   loggerNoStack.d(msg);
  // }
  //
  // static void showLogInfo(String msg) {
  //   loggerNoStack.d(msg);
  // }
  //
  // static void showLogWarning(String msg) {
  //   loggerNoStack.w(msg);
  // }
  //
  // static void showLogError(String msg) {
  //   logger.e(msg);
  // }
  //
  // static void showError(String message, {bool isClose = true}) {
  //   if (Get.isDialogOpen! && isClose) Get.back();
  //   Get.snackbar(
  //     'error'.tr,
  //     message,
  //     borderWidth: 0,
  //     borderRadius: 8,
  //     overlayBlur: .1,
  //     overlayColor: Colors.black26,
  //     backgroundColor: Colors.white,
  //     animationDuration: 0.45.seconds,
  //     reverseAnimationCurve: Curves.easeOutExpo,
  //     forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
  //     margin: EdgeInsets.zero,
  //     snackStyle: SnackStyle.FLOATING,
  //     snackPosition: SnackPosition.TOP,
  //     padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
  //     maxWidth: Get.width - 32,
  //     titleText: const SizedBox.shrink(),
  //     boxShadows: Styles.boxShadow3(),
  //     messageText: Row(
  //       children: [
  //         SvgPicture.asset('assets/icons/ic_error.svg'),
  //         const SizedBox(width: 8),
  //         Text(message, style: Styles.normalText(color: Styles.red6)).expand(),
  //         GestureDetector(
  //           onTap: Get.back,
  //           child: const Icon(Icons.close, color: Styles.grey26, size: 20),
  //         ),
  //       ],
  //     ).pOnly(bottom: 6),
  //   );
  // }
  //
  // static void showSuccess(String message, {bool isClose = true}) {
  //   if (Get.isDialogOpen! && isClose) Get.back();
  //   Get.snackbar(
  //     'success'.tr,
  //     message,
  //     borderWidth: 0,
  //     borderRadius: 4,
  //     backgroundColor: Styles.green10,
  //     animationDuration: 0.45.seconds,
  //     overlayBlur: .1,
  //     overlayColor: Colors.black26,
  //     forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
  //     reverseAnimationCurve: Curves.easeOutExpo,
  //     snackStyle: SnackStyle.FLOATING,
  //     snackPosition: SnackPosition.TOP,
  //     margin: EdgeInsets.zero,
  //     maxWidth: Get.width - 32,
  //     padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
  //     titleText: const SizedBox.shrink(),
  //     messageText: Row(
  //       children: [
  //         SvgPicture.asset('assets/icons/ic_check_circle.svg'),
  //         const SizedBox(width: 8),
  //         Text(message, style: Styles.normalTextW500(color: Colors.white))
  //             .expand(),
  //       ],
  //     ).pOnly(bottom: 6),
  //   );
  // }
  //
  // static String getPlatForm() {
  //   if (GetPlatform.isAndroid) return 'ANDROID';
  //   if (GetPlatform.isIOS) return 'IOS';
  //   return 'WEB';
  // }
}