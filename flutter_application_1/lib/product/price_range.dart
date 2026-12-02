import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/app_colors.dart';
import 'package:flutter_application_1/resources/app_strings.dart';
import 'package:flutter_application_1/resources/app_text_size.dart';
<<<<<<< HEAD

class PriceRangePage extends StatefulWidget {
  const PriceRangePage({super.key, this.initial = 0});
  final int initial;
  static const bounds = [
    (0, 0),
    (0, 100),
    (100, 300),
    (300, 500),
    (500, 1000),
    (1000, 0),
  ];
  static bool includes(int index, int price) {
    if (index == 0) return true;
    final (low, high) = bounds[index];
    return (index == 1 ? price >= 0 : price > low * 100) &&
        (high == 0 || price <= high * 100);
  }

  @override
  State<PriceRangePage> createState() => _PriceRangePageState();
}

class _PriceRangePageState extends State<PriceRangePage> {
=======
class PriceRangePage extends StatefulWidget {
  const PriceRangePage({super.key});

  @override
  State<PriceRangePage> createState() =>
      _PriceRangePageState();
}

class _PriceRangePageState
    extends State<PriceRangePage> {

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  // =================================================
  // SELECTED RANGE
  // =================================================

<<<<<<< HEAD
  late int selectedRange = widget.initial;
=======
  int selectedRange = 0;

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

  // =================================================
  // BACK TO PRODUCT SCREEN
  // =================================================

<<<<<<< HEAD
  void goToProductScreen() => Navigator.pop(context);
=======
  void goToProductScreen() {
    Navigator.pop(context);
  }

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

  // =================================================
  // RESET
  // =================================================

  void resetPriceRange() {
<<<<<<< HEAD
=======

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    setState(() {
      selectedRange = 0;
    });
  }

<<<<<<< HEAD
=======

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
  // =================================================
  // APPLY
  // =================================================

<<<<<<< HEAD
  void applyPriceRange() => Navigator.pop(context, selectedRange);

  Widget rangeButton({required int index, required String text}) {
    final bool isSelected = selectedRange == index;

    return SizedBox(
      width: AppSizes.rangeButtonWidth,

      height: AppSizes.rangeButtonHeight,

      child: OutlinedButton(
        onPressed: () {
          setState(() {
            selectedRange = index;
          });
        },

        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,

          side: BorderSide(
            color: isSelected ? AppColors.primary : AppColors.border,
=======
  void applyPriceRange() {
    Navigator.pop(context);
  }


  // =================================================
  // RANGE BUTTON
  // =================================================

  Widget rangeButton({
    required int index,
    required String text,
  }) {

    final bool isSelected =
        selectedRange == index;

    return SizedBox(
      width:
          AppSizes.rangeButtonWidth,

      height:
          AppSizes.rangeButtonHeight,

      child: OutlinedButton(

        onPressed: () {

          setState(() {
            selectedRange = index;
          });

        },

        style: OutlinedButton.styleFrom(

          backgroundColor:
              AppColors.white,

          side: BorderSide(
            color: isSelected
                ? AppColors.primary
                : AppColors.border,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            width: 1,
          ),

<<<<<<< HEAD
          padding: EdgeInsets.zero,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.rangeButtonRadius),
=======
          padding:
              EdgeInsets.zero,

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              AppSizes.rangeButtonRadius,
            ),
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
          ),
        ),

        child: Text(
<<<<<<< HEAD
          text,

          style: TextStyle(
            color: AppColors.black,

            fontSize: AppSizes.rangeTextSize,

            fontWeight: FontWeight.normal,
=======

          text,

          style: TextStyle(

            color:
                AppColors.black,

            fontSize:
                AppSizes.rangeTextSize,

            fontWeight:
                FontWeight.normal,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
          ),
        ),
      ),
    );
  }

<<<<<<< HEAD
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
=======

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          AppColors.white,

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

      // =================================================
      // APP BAR
      // =================================================
<<<<<<< HEAD
      appBar: AppBar(
        backgroundColor: AppColors.primary,

        elevation: 0,

        toolbarHeight: AppSizes.appBarHeight,

        automaticallyImplyLeading: false,

        title: Row(
          children: [
            // BACK BUTTON
            IconButton(
              onPressed: goToProductScreen,

              padding: EdgeInsets.zero,

              icon: const Icon(
                Icons.arrow_back,

                color: AppColors.white,

                size: AppSizes.backIconSize,
              ),
            ),

            const SizedBox(width: AppSizes.titleSpacing),

            const Text(
              AppStrings.priceRange,

              style: TextStyle(
                color: AppColors.white,

                fontSize: AppSizes.appBarTitleSize,

                fontWeight: FontWeight.bold,
=======

      appBar: AppBar(

        backgroundColor:
            AppColors.primary,

        elevation: 0,

        toolbarHeight:
            AppSizes.appBarHeight,

        automaticallyImplyLeading:
            false,

        title: Row(
          children: [

            // BACK BUTTON

            IconButton(

              onPressed:
                  goToProductScreen,

              padding:
                  EdgeInsets.zero,

              icon: const Icon(

                Icons.arrow_back,

                color:
                    AppColors.white,

                size:
                    AppSizes.backIconSize,
              ),
            ),

            const SizedBox(
              width:
                  AppSizes.titleSpacing,
            ),

            const Text(

              AppStrings.priceRange,

              style: TextStyle(

                color:
                    AppColors.white,

                fontSize:
                    AppSizes.appBarTitleSize,

                fontWeight:
                    FontWeight.bold,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
              ),
            ),
          ],
        ),
      ),

<<<<<<< HEAD
      // =================================================
      // BODY
      // =================================================
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.pricePagePadding,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // =================================================
            // SELECT PRICE RANGE
            // =================================================
            const SizedBox(height: AppSizes.priceTopSpacing),

            const Text(
              AppStrings.selectPriceRange,

              style: TextStyle(
                fontSize: 11,

                fontWeight: FontWeight.bold,

                color: AppColors.black,
              ),
            ),

            const SizedBox(height: 16),
=======

      // =================================================
      // BODY
      // =================================================

      body: Padding(

        padding:
            const EdgeInsets.symmetric(
          horizontal:
              AppSizes.pricePagePadding,
        ),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // =================================================
            // SELECT PRICE RANGE
            // =================================================

            const SizedBox(
              height:
                  AppSizes.priceTopSpacing,
            ),

            const Text(

              AppStrings.selectPriceRange,

              style: TextStyle(

                fontSize: 11,

                fontWeight:
                    FontWeight.bold,

                color:
                    AppColors.black,
              ),
            ),


            const SizedBox(
              height: 16,
            ),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            // =================================================
            // MINIMUM / MAXIMUM PRICE
            // =================================================
<<<<<<< HEAD
            Row(
              children: [
                // MINIMUM PRICE
                Expanded(
                  child: Container(
                    height: AppSizes.priceBoxHeight,

                    decoration: BoxDecoration(
                      color: AppColors.greyColor,

                      borderRadius: BorderRadius.circular(
=======

            Row(
              children: [

                // MINIMUM PRICE

                Expanded(
                  child: Container(

                    height:
                        AppSizes.priceBoxHeight,

                    decoration:
                        BoxDecoration(

                      color:
                          AppColors.greyColor,

                      borderRadius:
                          BorderRadius.circular(
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                        AppSizes.priceBoxRadius,
                      ),
                    ),

                    child: Column(
<<<<<<< HEAD
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        const Text(
                          AppStrings.minimumPrice,

                          style: TextStyle(
                            fontSize: AppSizes.priceBoxTextSize,

                            color: AppColors.black,
                          ),
                        ),

                        Text(
                          '₹${PriceRangePage.bounds[selectedRange].$1}',

                          style: TextStyle(
                            fontSize: AppSizes.priceBoxTextSize,

                            color: AppColors.black,
=======
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        const Text(

                          AppStrings.minimumPrice,

                          style: TextStyle(

                            fontSize:
                                AppSizes.priceBoxTextSize,

                            color:
                                AppColors.black,
                          ),
                        ),

                        const Text(

                          AppStrings.minPriceValue,

                          style: TextStyle(

                            fontSize:
                                AppSizes.priceBoxTextSize,

                            color:
                                AppColors.black,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

<<<<<<< HEAD
                const SizedBox(width: 20),

                // MAXIMUM PRICE
                Expanded(
                  child: Container(
                    height: AppSizes.priceBoxHeight,

                    decoration: BoxDecoration(
                      color: AppColors.greyColor,

                      borderRadius: BorderRadius.circular(
=======

                const SizedBox(
                  width: 20,
                ),


                // MAXIMUM PRICE

                Expanded(
                  child: Container(

                    height:
                        AppSizes.priceBoxHeight,

                    decoration:
                        BoxDecoration(

                      color:
                          AppColors.greyColor,

                      borderRadius:
                          BorderRadius.circular(
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                        AppSizes.priceBoxRadius,
                      ),
                    ),

                    child: Column(
<<<<<<< HEAD
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        const Text(
                          AppStrings.maximumPrice,

                          style: TextStyle(
                            fontSize: AppSizes.priceBoxTextSize,

                            color: AppColors.black,
                          ),
                        ),

                        Text(
                          PriceRangePage.bounds[selectedRange].$2 == 0
                              ? 'Any'
                              : '₹${PriceRangePage.bounds[selectedRange].$2}',

                          style: TextStyle(
                            fontSize: AppSizes.priceBoxTextSize,

                            color: AppColors.black,
=======
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        const Text(

                          AppStrings.maximumPrice,

                          style: TextStyle(

                            fontSize:
                                AppSizes.priceBoxTextSize,

                            color:
                                AppColors.black,
                          ),
                        ),

                        const Text(

                          AppStrings.maxPriceValue,

                          style: TextStyle(

                            fontSize:
                                AppSizes.priceBoxTextSize,

                            color:
                                AppColors.black,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

<<<<<<< HEAD
            const SizedBox(height: 10),
=======

            const SizedBox(
              height: 10,
            ),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            // =================================================
            // FIRST ROW
            // =================================================
<<<<<<< HEAD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                rangeButton(index: 1, text: AppStrings.range1),

                rangeButton(index: 2, text: AppStrings.range2),
              ],
            ),

            const SizedBox(height: 10),
=======

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                rangeButton(
                  index: 1,
                  text:
                      AppStrings.range1,
                ),

                rangeButton(
                  index: 2,
                  text:
                      AppStrings.range2,
                ),
              ],
            ),


            const SizedBox(
              height: 10,
            ),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            // =================================================
            // SECOND ROW
            // =================================================
<<<<<<< HEAD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                rangeButton(index: 3, text: AppStrings.range3),

                rangeButton(index: 4, text: AppStrings.range4),
              ],
            ),

            const SizedBox(height: 14),
=======

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                rangeButton(
                  index: 3,
                  text:
                      AppStrings.range3,
                ),

                rangeButton(
                  index: 4,
                  text:
                      AppStrings.range4,
                ),
              ],
            ),


            const SizedBox(
              height: 14,
            ),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            // =================================================
            // ABOVE ₹1000
            // =================================================
<<<<<<< HEAD
            Center(child: rangeButton(index: 5, text: AppStrings.range5)),
=======

            Center(
              child: rangeButton(
                index: 5,
                text:
                    AppStrings.range5,
              ),
            ),

>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

            // =================================================
            // SPACE
            // =================================================
<<<<<<< HEAD
            const Spacer(),

            // =================================================
            // RESET + APPLY
            // =================================================
            Padding(
              padding: const EdgeInsets.only(bottom: 28),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  // RESET
                  SizedBox(
                    width: AppSizes.bottomButtonWidth,

                    height: AppSizes.bottomButtonHeight,

                    child: ElevatedButton(
                      onPressed: resetPriceRange,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,

                        foregroundColor: AppColors.black,

                        elevation: AppSizes.bottomButtonElevation,

                        shadowColor: Colors.black54,

                        padding: EdgeInsets.zero,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
=======

            const Spacer(),


            // =================================================
            // RESET + APPLY
            // =================================================

            Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 28,
              ),

              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  // RESET

                  SizedBox(

                    width:
                        AppSizes.bottomButtonWidth,

                    height:
                        AppSizes.bottomButtonHeight,

                    child: ElevatedButton(

                      onPressed:
                          resetPriceRange,

                      style:
                          ElevatedButton.styleFrom(

                        backgroundColor:
                            AppColors.white,

                        foregroundColor:
                            AppColors.black,

                        elevation:
                            AppSizes.bottomButtonElevation,

                        shadowColor:
                            Colors.black54,

                        padding:
                            EdgeInsets.zero,

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                            AppSizes.bottomButtonRadius,
                          ),
                        ),
                      ),

                      child: const Text(
<<<<<<< HEAD
                        AppStrings.reset,

                        style: TextStyle(
                          fontSize: AppSizes.bottomButtonTextSize,

                          fontWeight: FontWeight.normal,
=======

                        AppStrings.reset,

                        style: TextStyle(

                          fontSize:
                              AppSizes.bottomButtonTextSize,

                          fontWeight:
                              FontWeight.normal,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                        ),
                      ),
                    ),
                  ),

<<<<<<< HEAD
                  const SizedBox(width: 16),

                  // APPLY
                  SizedBox(
                    width: AppSizes.bottomButtonWidth,

                    height: AppSizes.bottomButtonHeight,

                    child: ElevatedButton(
                      onPressed: applyPriceRange,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,

                        foregroundColor: AppColors.white,

                        elevation: AppSizes.bottomButtonElevation,

                        shadowColor: Colors.black54,

                        padding: EdgeInsets.zero,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
=======

                  const SizedBox(
                    width: 16,
                  ),


                  // APPLY

                  SizedBox(

                    width:
                        AppSizes.bottomButtonWidth,

                    height:
                        AppSizes.bottomButtonHeight,

                    child: ElevatedButton(

                      onPressed:
                          applyPriceRange,

                      style:
                          ElevatedButton.styleFrom(

                        backgroundColor:
                            AppColors.primary,

                        foregroundColor:
                            AppColors.white,

                        elevation:
                            AppSizes.bottomButtonElevation,

                        shadowColor:
                            Colors.black54,

                        padding:
                            EdgeInsets.zero,

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                            AppSizes.bottomButtonRadius,
                          ),
                        ),
                      ),

                      child: const Text(
<<<<<<< HEAD
                        AppStrings.apply,

                        style: TextStyle(
                          fontSize: AppSizes.bottomButtonTextSize,

                          fontWeight: FontWeight.bold,
=======

                        AppStrings.apply,

                        style: TextStyle(

                          fontSize:
                              AppSizes.bottomButtonTextSize,

                          fontWeight:
                              FontWeight.bold,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
