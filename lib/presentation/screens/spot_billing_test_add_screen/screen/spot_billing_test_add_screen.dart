import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_infoware/controller/add_test_screen_controller/add_test_screen_controller.dart';
import 'package:icon_infoware/controller/bottom_nav_screen/bottom_nav_controller.dart';
import 'package:icon_infoware/controller/color_controller/color_controller.dart';
import 'package:icon_infoware/controller/home_screen_controller/home_screen_controller.dart';
import 'package:icon_infoware/controller/timer_controller/timer_controller.dart';
import 'package:icon_infoware/core/constants/app_constants.dart';

import 'package:icon_infoware/core/errors/api_errors/api_errors.dart';
import 'package:icon_infoware/core/routes/app_route_names.dart';
import 'package:icon_infoware/core/themes/colors.dart';

import 'package:icon_infoware/presentation/screens/spot_billing_test_add_screen/widget/patient_details_below_card.dart';
import 'package:icon_infoware/presentation/screens/spot_billing_test_add_screen/widget/patient_details_card.dart';
import 'package:icon_infoware/presentation/screens/spot_billing_test_add_screen/widget/sample.dart';
import 'package:icon_infoware/presentation/widgets/common_appbar.dart';

class SpotBillingTestAddScreen extends ConsumerWidget {
  final int? hiveIndex;
  const SpotBillingTestAddScreen({super.key, this.hiveIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final testMasterState = ref.watch(addTestScreenProvider);
    final testMasterController = ref.read(addTestScreenProvider.notifier);
    final homeState = ref.watch(homeScreenProvider);
    final homeController = ref.read(homeScreenProvider.notifier);
    final colorState = ref.watch(colorProvider);
    final timerState = ref.watch(customTimerProvider);

    final bottomNavController = ref.read(bottomNavProvider.notifier);

    // log('checked list :${testMasterState.checkedTestes.toString()}');
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light, // icons = white
        statusBarBrightness: Brightness.dark, // for iOS
      ),
      child: SafeArea(
        top: false,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: AppColors.appBackgroundColor,
          appBar: CommonAppbar(
            onBack: () async {
              bottomNavController.setIndex(0);
              context.pushReplacementNamed(AppRouteNames.bottomNavScreen.name);
              ref.invalidate(addTestScreenProvider);
            },
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                PatientDetailsCard(index: hiveIndex),
                SizedBox(height: 10),
                Container(
                  //  decoration: BoxDecoration(color: colorState.secondaryColor),
                  child: Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(4),
                      2: FlexColumnWidth(3),
                    },
                    children: [
                      TableRow(
                        decoration: BoxDecoration(
                          color: colorState.primaryColor,
                        ),
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "NO",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.appWhite,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "Test Name",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.appWhite,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "Amount",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.appWhite,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SizedBox(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          testMasterState
                                  .testMasterListSelectedNewPrice
                                  .isNotEmpty
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.appWhite,
                                  ),
                                  child: Table(
                                    border: TableBorder.all(
                                      color: const Color.fromARGB(
                                        255,
                                        105,
                                        103,
                                        103,
                                      ),
                                      width: 1,
                                    ),
                                    columnWidths: const {
                                      0: FlexColumnWidth(1),
                                      1: FlexColumnWidth(4),
                                      2: FlexColumnWidth(2),
                                      3: FlexColumnWidth(1),
                                    },
                                    children: [
                                      ...List.generate(
                                        testMasterState
                                            .testMasterListSelectedNewPrice
                                            .length,
                                        (index) {
                                          final item = testMasterState
                                              .testMasterListSelectedNewPrice[index];

                                          return TableRow(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 5,
                                                ),
                                                child: Text(
                                                  "${index + 1}.",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),

                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 5,
                                                ),
                                                child: Text(
                                                  item.testName ?? '',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),

                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 5,
                                                ),
                                                child: Text(
                                                  "${item.testRate}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),

                                              Padding(
                                                padding: const EdgeInsets.all(
                                                  10,
                                                ),
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    if (AppConstants.isTime &&
                                                        !timerState.isRunning &&
                                                        testMasterState
                                                                .isSync !=
                                                            'Yes') {
                                                      AppMessage.show(
                                                        context,
                                                        "You must press the Start button first.",
                                                      );
                                                      return;
                                                    }

                                                    if (testMasterState
                                                            .isSync ==
                                                        'Yes') {
                                                      AppMessage.show(
                                                        context,
                                                        'Bill is already synced.',
                                                      );
                                                      return;
                                                    }

                                                    // Remove selected test
                                                    final controller = ref.read(
                                                      addTestScreenProvider
                                                          .notifier,
                                                    );

                                                    await controller
                                                        .removeTestsToTemperary(
                                                          test: testMasterState
                                                              .testMasterListSelectedNewPrice[index],
                                                        );

                                                    // Recalculate gross, net and balance amounts
                                                    await controller
                                                        .updateNetBalanceAmounts();

                                                    // IMPORTANT: Read the latest state AFTER calculation
                                                    var latestState = ref.read(
                                                      addTestScreenProvider,
                                                    );

                                                    // Keep displayed price list updated
                                                    controller.updatestate(
                                                      testMasterListSelectedNewPrice:
                                                          latestState
                                                              .testMasterListSelected,
                                                    );

                                                    latestState = ref.read(
                                                      addTestScreenProvider,
                                                    );

                                                    // Prepare updated test list
                                                    final uniqueIds =
                                                        <dynamic>{};

                                                    final testList = latestState
                                                        .testMasterListSelected
                                                        .where(
                                                          (e) => uniqueIds.add(
                                                            e.testKey,
                                                          ),
                                                        )
                                                        .map(
                                                          (e) => {
                                                            'TestId': e.testKey,
                                                          },
                                                        )
                                                        .toList();

                                                    log(
                                                      'Updated test list: $testList',
                                                    );
                                                    log(
                                                      'Gross Amount: ${latestState.totalPrice}',
                                                    );
                                                    log(
                                                      'Net Amount: ${latestState.netAmount}',
                                                    );
                                                    log(
                                                      'Balance Amount: ${latestState.balanceAmount}',
                                                    );

                                                    // Get latest patient details
                                                    final latestHomeState = ref
                                                        .read(
                                                          homeScreenProvider,
                                                        );

                                                    if (latestHomeState
                                                        .allBookingDetails
                                                        .isEmpty) {
                                                      AppMessage.show(
                                                        context,
                                                        'No booking details found.',
                                                      );
                                                      return;
                                                    }

                                                    final patientIndex =
                                                        hiveIndex ??
                                                        latestHomeState
                                                            .allBookingDetails
                                                            .last
                                                            .indexClick;

                                                    if (patientIndex == null) {
                                                      AppMessage.show(
                                                        context,
                                                        'Patient index not found.',
                                                      );
                                                      return;
                                                    }

                                                    // Update patient in Hive
                                                    await homeController.updatePatient(
                                                      index: patientIndex,
                                                      testlists: testList,
                                                      discAmt:
                                                          num.tryParse(
                                                            latestState
                                                                .discountAmountController
                                                                .text,
                                                          ) ??
                                                          0,
                                                      balance: latestState
                                                          .balanceAmount,
                                                      netAmt:
                                                          latestState.netAmount,
                                                      paidAmt: latestState
                                                          .amountPaid,
                                                      grossAmt: latestState
                                                          .totalPrice,
                                                      servChrge:
                                                          num.tryParse(
                                                            latestState
                                                                .servicesnargeController
                                                                .text,
                                                          ) ??
                                                          0,
                                                    );
                                                  },

                                                  child: Icon(
                                                    Icons.delete,
                                                    color: Colors.red,
                                                    size: 25,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                )
                              : Center(child: Text("No tests found!")),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Total Tests: ${testMasterState.testMasterListSelectedNewPrice.length}',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  onTap: () {
                    if (AppConstants.isTime &&
                        timerState.isRunning == false &&
                        testMasterState.isSync != 'Yes') {
                      AppMessage.show(
                        context,
                        "You must press the Start button first.",
                      );
                      return;
                    }
                    if (testMasterState.isSync != 'Yes') {
                      int indexget =
                          homeState.allBookingDetails.last.indexClick ?? 0;
                      if (hiveIndex == null) {
                        showDialog(
                          context: context,
                          builder: (context) =>
                              //AddNewTestPopUp(index: indexget),
                              AddNewTestSheet(index: indexget),
                        );
                        log('index not work');
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) =>
                              //AddNewTestPopUp(index: hiveIndex!),
                              AddNewTestSheet(index: hiveIndex!),
                        );
                        log('index work');
                      }
                    } else {
                      AppMessage.show(context, 'Bill is already synced.');
                    }
                  },
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: colorState.primaryColor),
                          color: AppColors.appWhite,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 15,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_circle,
                                color: colorState.primaryColor,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'Add More Tests',
                                style: TextStyle(
                                  color: colorState.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (hiveIndex != null &&
                          hiveIndex! >= 0 &&
                          hiveIndex! < homeState.allBookingDetails.length &&
                          (homeState.allBookingDetails[hiveIndex!].isSync ??
                                  'No') ==
                              'No')
                        InkWell(
                          onTap: () {
                            context.pushNamed(
                              AppRouteNames.printBillScreen.name,
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: colorState.primaryColor,
                              ),
                              color: AppColors.appWhite,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 15,
                              ),
                              child: Text(
                                'Sample Bill',
                                style: TextStyle(
                                  color: colorState.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                PatientDetailsBelowCard(index: hiveIndex),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
