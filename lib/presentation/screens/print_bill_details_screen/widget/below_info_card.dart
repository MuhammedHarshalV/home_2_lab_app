import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:icon_infoware/core/constants/app_constants.dart';
import 'package:icon_infoware/core/themes/colors.dart';
import 'package:qr_flutter/qr_flutter.dart';

class BillFooterWidget extends ConsumerWidget {
  final Color darkBlue = const Color(0xFF163E61);

  final Widget? qrWidget;

  const BillFooterWidget({super.key, this.qrWidget});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      width: double.infinity,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.appBlack, width: 2),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Text(
            'User: ${AppConstants.userName.isNotEmpty ? AppConstants.userName[0].toUpperCase() + AppConstants.userName.substring(1) : ''}',
            style: const TextStyle(fontSize: 16),
          ),

          Center(
            child: QrImageView(
              data: AppConstants.qrUrl,
              version: QrVersions.auto,
              size: 120,
            ),
          ),

          const Text('Thank you', style: TextStyle(fontSize: 16)),

          if (AppConstants.tagLine.isNotEmpty) const SizedBox(height: 4),

          if (AppConstants.tagLine.isNotEmpty)
            Text(
              AppConstants.tagLine,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
        ],
      ),
    );
  }
}
