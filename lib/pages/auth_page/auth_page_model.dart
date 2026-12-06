import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_page_widget.dart' show AuthPageWidget;
import 'package:flutter/material.dart';

class AuthPageModel extends FlutterFlowModel<AuthPageWidget> {
  ///  Local state fields for this page.

  bool? creatingAccount = true;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nomInput widget.
  FocusNode? nomInputFocusNode;
  TextEditingController? nomInputTextController;
  String? Function(BuildContext, String?)? nomInputTextControllerValidator;
  // State field(s) for regionInput widget.
  FocusNode? regionInputFocusNode;
  TextEditingController? regionInputTextController;
  String? Function(BuildContext, String?)? regionInputTextControllerValidator;
  // State field(s) for phoneInput widget.
  FocusNode? phoneInputFocusNode;
  TextEditingController? phoneInputTextController;
  String? Function(BuildContext, String?)? phoneInputTextControllerValidator;
  // State field(s) for authEmailInput widget.
  FocusNode? authEmailInputFocusNode;
  TextEditingController? authEmailInputTextController;
  String? Function(BuildContext, String?)?
      authEmailInputTextControllerValidator;
  String? _authEmailInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for authPasswordInput widget.
  late FocusNode authPasswordInputPasswordVisibilityFocusNode;
  FocusNode? authPasswordInputFocusNode;
  TextEditingController? authPasswordInputTextController;
  late bool authPasswordInputVisibility;
  String? Function(BuildContext, String?)?
      authPasswordInputTextControllerValidator;
  String? _authPasswordInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'yno1zcrj' /* Entrez un mot de passe */,
      );
    }

    return null;
  }

  // Stores action output result for [Auth - Create Account] action in Button widget.
  String? signupError;
  // Stores action output result for [Auth - Log In] action in Button widget.
  String? loginError;

  @override
  void initState(BuildContext context) {
    authEmailInputTextControllerValidator =
        _authEmailInputTextControllerValidator;
    authPasswordInputPasswordVisibilityFocusNode = FocusNode();
    authPasswordInputVisibility = false;
    authPasswordInputTextControllerValidator =
        _authPasswordInputTextControllerValidator;
  }

  @override
  void dispose() {
    nomInputFocusNode?.dispose();
    nomInputTextController?.dispose();

    regionInputFocusNode?.dispose();
    regionInputTextController?.dispose();

    phoneInputFocusNode?.dispose();
    phoneInputTextController?.dispose();

    authEmailInputFocusNode?.dispose();
    authEmailInputTextController?.dispose();

    authPasswordInputFocusNode?.dispose();
    authPasswordInputTextController?.dispose();
    authPasswordInputPasswordVisibilityFocusNode.dispose();
  }
}
