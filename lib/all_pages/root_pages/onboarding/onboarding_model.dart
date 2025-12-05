import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'onboarding_widget.dart' show OnboardingWidget;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OnboardingModel extends FlutterFlowModel<OnboardingWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for OnboardingPageView widget.
  PageController? onboardingPageViewController;

  int get onboardingPageViewCurrentIndex =>
      onboardingPageViewController != null &&
              onboardingPageViewController!.hasClients &&
              onboardingPageViewController!.page != null
          ? onboardingPageViewController!.page!.round()
          : 0;
  // Stores action output result for [Custom Action - signInAnonymously] action in Button widget.
  bool? anonymousSignIn;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
