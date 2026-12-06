import '/backend/api_requests/api_calls.dart';
import '/components/custom_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'planificateur_climatique_widget.dart'
    show PlanificateurClimatiqueWidget;
import 'package:flutter/material.dart';

class PlanificateurClimatiqueModel
    extends FlutterFlowModel<PlanificateurClimatiqueWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetMeteoGoma)] action in PlanificateurClimatique widget.
  ApiCallResponse? meteoPlanificateur;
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
