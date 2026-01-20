import 'package:flutter/cupertino.dart';
import 'package:photo_view/photo_view.dart';

// ignore: must_be_immutable
class Photoview extends StatelessWidget {
  var path;
  Photoview({super.key, this.path});

  @override
  Widget build(BuildContext context) {
    return PhotoView(imageProvider: NetworkImage(path));
  }
}
