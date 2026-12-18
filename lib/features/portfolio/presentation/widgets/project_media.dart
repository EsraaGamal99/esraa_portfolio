import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/widgets/phone_frame.dart';
import '../../data/models/project_model.dart';
import 'desktop_mock.dart';

class ProjectMedia extends StatelessWidget {
  final ProjectModel project;

  const ProjectMedia({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (project.isDesktop || project.isWeb) {
          return Center(
              child: DesktopMock(
                width: c.maxWidth.clamp(0.0, 520.0).toDouble(),
                desktopImage: project.images[0]
                ,
                mobileImage: project.isWeb?null:project.images[1]
                ,
              ));
        }

        final imageRatio = project.framedScreens ? 0.5 : 9 / 16;
        // width of one device so that the 3 fit horizontally and the tallest fits vertically
        final byWidth = (c.maxWidth - 24) / 3.05;
        final byHeight = (c.maxHeight * 0.93) * imageRatio;
        final w = math.min(byWidth, byHeight).clamp(60.0, 190.0).toDouble();

        Widget device(String asset, double width) => project.framedScreens
            ? PhoneFrame(asset: asset, width: width)
            : StoreShot(asset: asset, width: width);

        final imgs = project.images;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: device(imgs[0], w * 0.94),
            ),
            const SizedBox(width: 8),
            if (imgs.length > 1) device(imgs[1], w * 1.06),
            const SizedBox(width: 8),
            if (imgs.length > 2)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: device(imgs[2], w * 0.94),
              ),
          ],
        );
      },
    );
  }
}
