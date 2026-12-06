import '/components/custom_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'page_leons_widget.dart' show PageLeonsWidget;
import 'package:flutter/material.dart';

class PageLeonsModel extends FlutterFlowModel<PageLeonsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CustomNavBar component.
  late CustomNavBarModel customNavBarModel;

  @override
  void initState(BuildContext context) {
    customNavBarModel = createModel(context, () => CustomNavBarModel());
  }

  @override
  void dispose() {
    customNavBarModel.dispose();
  }
}
