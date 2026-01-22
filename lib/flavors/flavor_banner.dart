import 'package:flutter/material.dart';
import 'flavor_config.dart';

/// Widget to display flavor banner on top of the app
class FlavorBanner extends StatelessWidget {
  final Widget child;

  const FlavorBanner({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (FlavorConfig.instance.isProduction) {
      return child;
    }

    return Stack(
      children: [
        child,
        Positioned(
          top: 0,
          right: 0,
          child: Banner(
            message: FlavorConfig.instance.flavor
                .toString()
                .split('.')
                .last
                .toUpperCase(),
            location: BannerLocation.topEnd,
            color: _getColorForFlavor(),
          ),
        ),
      ],
    );
  }

  Color _getColorForFlavor() {
    switch (FlavorConfig.instance.flavor) {
      case Flavor.dev:
        return Colors.blue;
      case Flavor.staging:
        return Colors.orange;
      case Flavor.prod:
        return Colors.red;
    }
  }
}
