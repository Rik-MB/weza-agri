import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verify_code_page_widget.dart' show VerifyCodePageWidget;
import 'package:flutter/material.dart';

class VerifyCodePageModel extends FlutterFlowModel<VerifyCodePageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for smsCodeInput widget.
  FocusNode? smsCodeInputFocusNode;
  TextEditingController? smsCodeInputTextController;
  String? Function(BuildContext, String?)? smsCodeInputTextControllerValidator;
  String? _smsCodeInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '6nl6jinq' /* Entrez le code reçu */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    smsCodeInputTextControllerValidator = _smsCodeInputTextControllerValidator;
  }

  @override
  void dispose() {
    smsCodeInputFocusNode?.dispose();
    smsCodeInputTextController?.dispose();
  }
}
