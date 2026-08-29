import 'package:assignment_taskmanager/utils/asset_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ScreenBg extends StatelessWidget {
  final Widget child;

  const ScreenBg({
    super.key,
    required this.child,
  });


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SafeArea(
          child: SvgPicture.asset(
            width: double.maxFinite,
            height: double.maxFinite,
            fit: BoxFit.cover,
            AssetPaths.backgroundSVG
          ),
        ),
        child,
      ],
    );
  }
}
