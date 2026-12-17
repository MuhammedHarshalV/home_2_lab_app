import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icon_infoware/controller/add_test_screen_controller/add_test_screen_controller.dart';
import 'package:icon_infoware/controller/color_controller/color_controller.dart';
import 'package:icon_infoware/controller/patient_billing/patient_billing_controller.dart';
import 'package:icon_infoware/core/themes/colors.dart';

class SearchBarContainer extends ConsumerWidget {
  final TextEditingController textController;

  const SearchBarContainer({super.key, required this.textController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spotBillingState = ref.watch(patientBillingProvider);
    final colorState = ref.watch(colorProvider);
    final spotBillingController = ref.read(patientBillingProvider.notifier);
    final addTestScreenState = ref.watch(addTestScreenProvider);

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: double.infinity,
        maxHeight: 450,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorState.secondaryColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.appGrey.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // SEARCH BAR
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 6),
              child: Row(
                children: [
                  Icon(Icons.person_search, color: colorState.primaryColor),

                  const SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: textController,
                      keyboardType: TextInputType.text,
                      onChanged: (value) {
                        if (value.length < 2) {
                          spotBillingController.updateState(
                            searchPatientList: [],
                          );

                          if (value.isEmpty) {
                            spotBillingController.updateState(
                              isTextClear: false,
                            );
                          }
                        } else if (value.length > 1) {
                          spotBillingController.updateState(isTextClear: true);
                        }
                      },
                      decoration: const InputDecoration(
                        hintText: "Search Patients",
                        border: InputBorder.none,
                        hintStyle: TextStyle(fontSize: 14),
                      ),
                    ),
                  ),

                  if (spotBillingState.isTextClear)
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        textController.clear();

                        spotBillingController.updateState(
                          isTextClear: false,
                          searchPatientList: [],
                        );
                      },
                      icon: const Icon(Icons.close),
                    ),

                  const SizedBox(width: 5),

                  // SEARCH BUTTON
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () async {
                      spotBillingController.updateState(searchPatientList: []);

                      if (textController.text.length > 2) {
                        await spotBillingController.searchPatient(
                          context: context,
                          body: textController.text,
                          pageNumber: 1,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: colorState.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: spotBillingState.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.search,
                              color: Colors.white,
                              size: 21,
                            ),
                    ),
                  ),
                ],
              ),
            ),

            // SEARCH RESULT DROPDOWN
            if (spotBillingState.searchPatientList.isNotEmpty) ...[
              Divider(height: 1, color: AppColors.appGrey.withOpacity(0.3)),

              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 250),
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  itemCount: spotBillingState.searchPatientList.length,
                  separatorBuilder: (context, index) {
                    return Divider(
                      height: 1,
                      color: AppColors.appGrey.withOpacity(0.2),
                    );
                  },
                  itemBuilder: (context, index) {
                    final patient = spotBillingState.searchPatientList[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        spotBillingState.patientSearchController.text =
                            patient.patName ?? '';
                        spotBillingState.patientNameController.text =
                            patient.patName ?? '';
                        spotBillingState.patientDetailsController.text =
                            patient.namePrefix ?? '';
                        spotBillingState.patientPhoneController.text =
                            patient.patPhno ?? '';
                        spotBillingState.patientEmailController.text =
                            patient.patEmail ?? '';
                        spotBillingState.ageController.text =
                            patient.patAge != null
                            ? patient.patAge.toString()
                            : '';
                        if (patient.discAmt != null) {
                          addTestScreenState.discountAmountController.text =
                              patient.discAmt.toString();
                        }
                        if (patient.scharge != null) {
                          addTestScreenState.servicesnargeController.text =
                              patient.scharge.toString();
                        }

                        spotBillingState.genderController.text =
                            patient.patGender ?? '';
                        spotBillingState.addressController.text =
                            patient.patAddress ?? '';
                        spotBillingState.passPortNumberController.text =
                            patient.passport ?? '';

                        spotBillingController.updateState(
                          searchPatientList: [],
                        );
                      },

                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 19,
                              backgroundColor: colorState.primaryColor
                                  .withOpacity(0.12),
                              child: Icon(
                                Icons.person,
                                color: colorState.primaryColor,
                                size: 21,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    patient.patName ?? 'Unknown Patient',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.phone,
                                        size: 12,
                                        color: Colors.grey,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        patient.patPhno ?? '',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Icon(
                              Icons.arrow_forward_ios,
                              size: 13,
                              color: AppColors.appGrey,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
