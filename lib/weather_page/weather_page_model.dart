import '/backend/api_requests/api_calls.dart';
import '/components/custom_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'weather_page_widget.dart' show WeatherPageWidget;
import 'package:flutter/material.dart';

class WeatherPageModel extends FlutterFlowModel<WeatherPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetMeteoGoma)] action in weather_page widget.
  ApiCallResponse? meteoResponse;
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
