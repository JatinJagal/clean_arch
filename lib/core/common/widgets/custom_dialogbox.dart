import 'package:flutter/material.dart';

class CustomDialogbox extends StatelessWidget {
  final String title;
  final String content;
  final String buttonTitle;
  final VoidCallback onConfirm;
  // final ProductDataModel? productData;
  const CustomDialogbox(
      {required this.title,
      required this.content,
      required this.buttonTitle,
      required this.onConfirm,
      // this.productData,
      super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
        ElevatedButton(
          // onPressed: () {
          //   ref.read(cartNotifierProvider.notifier).clearCart();
          //   Navigator.of(context).pop();
          // },
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[600],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(buttonTitle), //'Clear All'
        ),
      ],
    );
  }
}
