import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class NoInterNetDialog extends StatelessWidget {
  bool? dismiss;
  NoInterNetDialog({super.key, this.dismiss});
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: AlertDialog(
            backgroundColor: Colors.white,
            title: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Twenty eight_string',
                    style: TextStyle(
                        fontFamily: "InriaSerif", color: Color(0xFF837676)),
                  ).tr(),
                  Icon(Icons.not_interested,
                      color: Theme.of(context).primaryColor)
                ]),
            content: Icon(Icons.wifi_off_outlined,
                color: Theme.of(context).primaryColor)),
        onWillPop: () async {
          return true;
        });
  }
}
