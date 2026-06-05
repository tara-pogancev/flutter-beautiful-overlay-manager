import 'dart:ui';

import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({
    super.key,
    this.loadingText = "Loading...",
    this.spinnerColor,
  });

  final String loadingText;
  final Color? spinnerColor;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: Colors.black.withAlpha(140)),
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 60,
            children: [
              SizedBox.square(
                dimension: 80,
                child: Theme(
                  data: ThemeData(
                    useMaterial3: true,
                    progressIndicatorTheme: const ProgressIndicatorThemeData(),
                  ),

                  child: CircularProgressIndicator(
                    strokeWidth: 7,
                    color:
                        spinnerColor ??
                        Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ),
              Text(
                loadingText,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
