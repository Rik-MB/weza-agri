import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'ajout_parcelle_page_widget.dart' show AjoutParcellePageWidget;
import 'package:flutter/material.dart';

class AjoutParcellePageModel extends FlutterFlowModel<AjoutParcellePageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nomParcelleInput widget.
  FocusNode? nomParcelleInputFocusNode;
  TextEditingController? nomParcelleInputTextController;
  String? Function(BuildContext, String?)?
      nomParcelleInputTextControllerValidator;
  // State field(s) for cultureDropdown widget.
  String? cultureDropdownValue;
  FormFieldController<String>? cultureDropdownValueController;
  // State field(s) for superficieInput widget.
  FocusNode? superficieInputFocusNode;
  TextEditingController? superficieInputTextController;
  String? Function(BuildContext, String?)?
      superficieInputTextControllerValidator;
  // State field(s) for dateSemisInput widget.
  FocusNode? dateSemisInputFocusNode;
  TextEditingController? dateSemisInputTextController;
  String? Function(BuildContext, String?)?
      dateSemisInputTextControllerValidator;
  // State field(s) for adresseCompleteInput widget.
  FocusNode? adresseCompleteInputFocusNode;
  TextEditingController? adresseCompleteInputTextController;
  String? Function(BuildContext, String?)?
      adresseCompleteInputTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ParcellesRecord? document;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomParcelleInputFocusNode?.dispose();
    nomParcelleInputTextController?.dispose();

    superficieInputFocusNode?.dispose();
    superficieInputTextController?.dispose();

    dateSemisInputFocusNode?.dispose();
    dateSemisInputTextController?.dispose();

    adresseCompleteInputFocusNode?.dispose();
    adresseCompleteInputTextController?.dispose();
  }
}
