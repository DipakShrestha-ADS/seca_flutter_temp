import 'package:flutter/material.dart';

class CustomListTileWidget extends StatelessWidget {
  const new({
    super.key,
    required this.titleStyle,
    required this.colonStyle,
    required this.valueStyle,
    required this.context,
    this.leadingText,
    this.title,
    this.subtitle,
    this.trailing,
    this.toastMsg,
    this.onPressed,
  });

  final TextStyle titleStyle;
  final TextStyle colonStyle;
  final TextStyle valueStyle;
  final BuildContext context;
  final String? leadingText;
  final String? title;
  final String? subtitle;
  final IconData? trailing;
  final String? toastMsg;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 10,
      child: ListTile(
        leading: Text(
          leadingText ?? "N/A",
          style: titleStyle,
        ),
        title: Text(
          title ?? "Title appears here",
          style: colonStyle,
        ),
        subtitle: Text(
          subtitle ?? "Subtitle appears here",
          style: valueStyle,
        ),
        trailing: Icon(trailing ?? Icons.code),
        onTap: onPressed ?? () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.amber,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              content: Text(
                toastMsg ?? "No message to show",
                style: valueStyle.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
