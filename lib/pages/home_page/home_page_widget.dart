import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/custom_nav_bar_widget.dart';
import '/components/menu_options_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_language_selector.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/upload_data.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF2F5EF),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).farmGreen,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Builder(
                builder: (context) => FlutterFlowIconButton(
                  borderRadius: 8.0,
                  buttonSize: 48.0,
                  fillColor: Color(0xFF397A69),
                  icon: FaIcon(
                    FaIconData(const IconData(/* ellipsisV */ 0xf142,
                        fontFamily: 'FontAwesomeSolid',
                        fontPackage: 'font_awesome_flutter')),
                    color: FlutterFlowTheme.of(context).info,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    await showDialog(
                      barrierColor: Color(0x37000000),
                      context: context,
                      builder: (dialogContext) {
                        return Dialog(
                          elevation: 0,
                          insetPadding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          alignment: AlignmentDirectional(-0.8, -0.8)
                              .resolve(Directionality.of(context)),
                          child: GestureDetector(
                            onTap: () {
                              FocusScope.of(dialogContext).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: MenuOptionsWidget(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                child: Text(
                  FFLocalizations.of(context).getText(
                    'an03398l' /* Kivu Weza Agri */,
                  ),
                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                        color: Colors.white,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowLanguageSelector(
                    width: 90.0,
                    height: 25.0,
                    backgroundColor:
                        FlutterFlowTheme.of(context).secondaryBackground,
                    borderColor: Colors.transparent,
                    dropdownIconColor:
                        FlutterFlowTheme.of(context).secondaryText,
                    borderRadius: 8.0,
                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 10.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                    hideFlags: true,
                    flagSize: 24.0,
                    flagTextGap: 8.0,
                    currentLanguage: FFLocalizations.of(context).languageCode,
                    languages: FFLocalizations.languages(),
                    onChanged: (lang) => setAppLanguage(context, lang),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(6.0, 0.0, 0.0, 0.0),
                    child: FlutterFlowIconButton(
                      borderRadius: 20.0,
                      buttonSize: 48.0,
                      fillColor: Color(0xFF397A69),
                      icon: Icon(
                        Icons.account_circle_outlined,
                        color: FlutterFlowTheme.of(context).info,
                        size: 28.0,
                      ),
                      onPressed: () async {
                        if ((currentUserEmail != '') &&
                            (currentUserEmail != '')) {
                          context.pushNamed(ProfilePageWidget.routeName);
                        } else {
                          context.pushNamed(AuthPageWidget.routeName);
                        }
                      },
                    ),
                  ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ],
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(18.0, 16.0, 18.0, 12.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    final selectedMedia = await selectMedia(
                      multiImage: false,
                    );
                    if (selectedMedia != null &&
                        selectedMedia.every((m) =>
                            validateFileFormat(m.storagePath, context))) {
                      safeSetState(
                          () => _model.isDataUploading_uploadDataT92 = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      try {
                        selectedUploadedFiles = selectedMedia
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  height: m.dimensions?.height,
                                  width: m.dimensions?.width,
                                  blurHash: m.blurHash,
                                  originalFilename: m.originalFilename,
                                ))
                            .toList();
                      } finally {
                        _model.isDataUploading_uploadDataT92 = false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadDataT92 =
                              selectedUploadedFiles.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    await showDialog(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('Analyse en cours'),
                          content: Text(
                              'Nous examinons votre plante. Cliquez sur OK et patientez quelques instants...'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext),
                              child: Text('Ok'),
                            ),
                          ],
                        );
                      },
                    );
                    _model.groqPlanteResponse = await GroqScannerCall.call(
                      photoUrl: functions.convertirEnBase64(
                          _model.uploadedLocalFile_uploadDataT92),
                      consignePrompt:
                          'Réponds OBLIGATOIREMENT en français. Tu es un expert phytosanitaire et agronome spécialisé en Afrique centrale. Analyse cette image pour identifier la maladie de cette plante. Donne impérativement :  Le nom de la maladie en français.  Un diagnostic clair et simple.  Des conseils de traitement écologiques, pratiques et localement disponibles pour un petit agriculteur. SANS utiliser d\'astérisques (*), SANS utiliser de dièses (#) et SANS tirets. Structure obligatoirement ta réponse en 3 sections distinctes avec ces symboles exacts : 🌱 NOM DE LA PLANTE (pour la description), puis 💡DIAGNOSTIC PRECIS (la maladie de cette plante), et enfin 🎯SUGGESTIONS DE TRAITEMENT PRATIQUES (écologiques et disponibles pour l\'agriculteur). Saute obligatoirement UNE ligne entre chaque section pour que le texte respire',
                      cleOpenAI: FFAppConstants.OpenAIKey,
                    );

                    if ((_model.groqPlanteResponse?.succeeded ?? true)) {
                      context.pushNamed(
                        ResultPlanPageWidget.routeName,
                        queryParameters: {
                          'photoAgriculteur': serializeParam(
                            _model.uploadedLocalFile_uploadDataT92,
                            ParamType.FFUploadedFile,
                          ),
                          'diagnosticTexte': serializeParam(
                            getJsonField(
                              (_model.groqPlanteResponse?.jsonBody ?? ''),
                              r'''$.choices[0].message.content''',
                            ).toString(),
                            ParamType.String,
                          ),
                        }.withoutNulls,
                      );
                    } else {
                      await showDialog(
                        context: context,
                        builder: (alertDialogContext) {
                          return AlertDialog(
                            title: Text('Info'),
                            content: Text(
                                (_model.groqPlanteResponse?.statusCode ?? 200)
                                    .toString()),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext),
                                child: Text('Ok'),
                              ),
                            ],
                          );
                        },
                      );
                    }

                    safeSetState(() {});
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.9,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).farmSurface,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 12.0,
                          color: Color(0x263A5A43),
                          offset: Offset(
                            0.0,
                            5.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                        bottomLeft: Radius.circular(20.0),
                        bottomRight: Radius.circular(20.0),
                      ),
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 14.0, 0.0, 14.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 0.0, 0.0, 0.0),
                              child: Text(
                                FFLocalizations.of(context).getText(
                                  '4bukw1ln' /* 🟡 Scanner une Plante */,
                                ),
                                textAlign: TextAlign.start,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF0D1011),
                                      fontSize: 20.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 10.0, 10.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                '3dh1v7f4' /* Prendre une photo 🌱 pour rece... */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(18.0, 8.0, 18.0, 12.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    final selectedMedia = await selectMedia(
                      imageQuality: 80,
                      multiImage: false,
                    );
                    if (selectedMedia != null &&
                        selectedMedia.every((m) =>
                            validateFileFormat(m.storagePath, context))) {
                      safeSetState(
                          () => _model.isDataUploading_uploadData6hi = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      try {
                        selectedUploadedFiles = selectedMedia
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  height: m.dimensions?.height,
                                  width: m.dimensions?.width,
                                  blurHash: m.blurHash,
                                  originalFilename: m.originalFilename,
                                ))
                            .toList();
                      } finally {
                        _model.isDataUploading_uploadData6hi = false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadData6hi =
                              selectedUploadedFiles.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    await showDialog(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('Analyse en cours'),
                          content: Text(
                              'Nous examinons votre déchet. Cliquez sur OK pour lancer la recherche, puis patientez quelques instants sans quitter l\'écran 📦✨'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext),
                              child: Text('Ok'),
                            ),
                          ],
                        );
                      },
                    );
                    _model.groqEcoResponse = await GroqScannerCall.call(
                      photoUrl: functions.convertirEnBase64(
                          _model.uploadedLocalFile_uploadData6hi),
                      consignePrompt:
                          'Ne génère AUCUNE réflexion, AUCUN texte en anglais, ni aucune balise <think>. Réponds EXCLUSIVEMENT et DIRECTEMENT en français en suivant à la lettre les consignes de l\'utilisateur. Réponds OBLIGATOIREMENT en français. Tu es un expert en gestion des déchets, en économie circulaire et en santé environnementale.   Analyse cette image. Elle peut représenter : 1. Un déchet individuel à valoriser. 2. Un amoncellement, une zone d\'accumulation ou du brûlage de déchets. 3. De l\'eau stagnante, un caniveau bouché, des pneus usagés ou des réceptacles d\'eau.  Rédige ta réponse de manière très claire et élégante pour un écran de téléphone. SANS utiliser d\'astérisques (*), SANS utiliser de dièses (#) et SANS tirets.  Structure obligatoirement ta réponse en 4 sections distinctes avec ces symboles exacts :  📦 NATURE DU DÉCHET OU DU RISQUE (Identifie clairement ce qui est présent sur la photo : type de déchet, présence d\'eau stagnante, gîte larvaire potentiel ou fumée/brûlage)  ⚠️ DANGER POUR L\'ENVIRONNEMENT ET LA SANTÉ (Explique l\'impact environnemental ET sanitaire : risques de prolifération de moustiques/paludisme en cas d\'eau stagnante, maladies respiratoires/asthme en cas de brûlage de déchets, ou pollution des sols)  💡 VALORISATION ÉCONOMIQUE ET SOLUTIONS (Donne des conseils concrets pour valoriser le déchet : recyclage, revente, compostage, biogaz. Si c\'est un gîte larvaire ou du brûlage, donne l\'action corrective immédiate à réaliser)  ✨ CONSEIL BONUS (Donne une astuce communautaire ou préventive pour protéger la santé et garder l\'environnement propre)  Saute obligatoirement UNE ligne entre chaque section pour que le texte respire.',
                      cleOpenAI: FFAppConstants.OpenAIKey,
                    );

                    if ((_model.groqEcoResponse?.succeeded ?? true)) {
                      context.pushNamed(
                        ResultEconPageWidget.routeName,
                        queryParameters: {
                          'diagnosticTexte': serializeParam(
                            getJsonField(
                              (_model.groqEcoResponse?.jsonBody ?? ''),
                              r'''$.choices[0].message.content''',
                            ).toString(),
                            ParamType.String,
                          ),
                          'photoAgriculteur': serializeParam(
                            _model.uploadedLocalFile_uploadData6hi,
                            ParamType.FFUploadedFile,
                          ),
                        }.withoutNulls,
                      );
                    } else {
                      await showDialog(
                        context: context,
                        builder: (alertDialogContext) {
                          return AlertDialog(
                            title: Text('INFO'),
                            content: Text(
                                'Une erreur est survenue lors de l\'analyse. Veuillez réessayer.'),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext),
                                child: Text('Ok'),
                              ),
                            ],
                          );
                        },
                      );
                    }

                    safeSetState(() {});
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.9,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).farmSurface,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 12.0,
                          color: Color(0x263A5A43),
                          offset: Offset(
                            0.0,
                            5.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                        bottomLeft: Radius.circular(20.0),
                        bottomRight: Radius.circular(20.0),
                      ),
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 14.0, 0.0, 14.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                '2rbp80yi' /* 🟢 Diagnostic Éco (Déchets) */,
                              ),
                              textAlign: TextAlign.start,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 5.0, 10.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'ltevs0nr' /* Prendre une photo pour recevoi... */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    fontSize: 11.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(18.0, 4.0, 18.0, 16.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    if ((currentUserEmail != '') &&
                        (currentUserEmail != '')) {
                      context.pushNamed(AjoutParcellePageWidget.routeName);
                    } else {
                      context.pushNamed(AuthPageWidget.routeName);
                    }
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.9,
                    height: 88.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 12.0,
                          color: Color(0x1A194B3A),
                          offset: Offset(
                            0.0,
                            4.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(
                        color: Color(0x33D6AE52),
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 12.0, 16.0, 12.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Container(
                            width: 52.0,
                            height: 52.0,
                            decoration: BoxDecoration(
                              color: Color(0x1AD6AE52),
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.agriculture,
                              color: FlutterFlowTheme.of(context).farmGreen,
                              size: 28.0,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.start).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'pk0s6jic' /* Ajouter une parcelle */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .farmGreen,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                              ),
                              Text(
                                FFLocalizations.of(context).getText(
                                  '2y0jp5l6' /* Suivi satellite. Suivez vos cu... */,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: FlutterFlowTheme.of(context).farmGold,
                            size: 18.0,
                          ),
                        ].divide(SizedBox(width: 14.0)),
                      ),
                    ),
                  ),
                ),
              ),
              Spacer(),
              wrapWithModel(
                model: _model.customNavBarModel,
                updateCallback: () => safeSetState(() {}),
                child: CustomNavBarWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
