import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'parcelle_card_model.dart';
export 'parcelle_card_model.dart';

/// DSL component ParcelleCard
class ParcelleCardWidget extends StatefulWidget {
  const ParcelleCardWidget({
    super.key,
    this.parcelName,
    this.crop,
    this.parcelArea,
    this.sowingDate,
    this.parcelAddress,
    this.satelliteState,
  });

  final String? parcelName;
  final String? crop;
  final String? parcelArea;
  final String? sowingDate;
  final String? parcelAddress;
  final String? satelliteState;

  @override
  State<ParcelleCardWidget> createState() => _ParcelleCardWidgetState();
}

class _ParcelleCardWidgetState extends State<ParcelleCardWidget> {
  late ParcelleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ParcelleCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: Color(0x14194B3A),
            offset: Offset(
              0.0,
              3.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        color: FlutterFlowTheme.of(context).secondaryBackground,
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: () {
                    if (valueOrDefault<String>(
                          widget.satelliteState,
                          'En attente d\'analyse',
                        ) ==
                        'Végétation stable') {
                      return FlutterFlowTheme.of(context).accent2;
                    } else if (valueOrDefault<String>(
                          widget.satelliteState,
                          'En attente d\'analyse',
                        ) ==
                        'À surveiller') {
                      return FlutterFlowTheme.of(context).accent3;
                    } else {
                      return FlutterFlowTheme.of(context).farmSurface;
                    }
                  }(),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                  child: Text(
                    'Suivi satellite : ${valueOrDefault<String>(
                      widget.satelliteState,
                      'En attente d\'analyse',
                    )}',
                    style: FlutterFlowTheme.of(context).labelSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).farmGreen,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelSmall.fontStyle,
                        ),
                  ),
                ),
              ),
              Text(
                'Nom parcelle : ${valueOrDefault<String>(
                  widget.parcelName,
                  'Ajouter le nom de la Parcelle',
                )}',
                style: TextStyle(),
              ),
              Text(
                'Culture : ${valueOrDefault<String>(
                  widget.crop,
                  'Ajouter cultures',
                )}',
                style: TextStyle(),
              ),
              Text(
                'Superficie : ${valueOrDefault<String>(
                  widget.parcelArea,
                  'Ajouter Superficies',
                )}',
                style: TextStyle(),
              ),
              Text(
                'Date de semis : ${valueOrDefault<String>(
                  widget.sowingDate,
                  'Ajouter Dates Semis',
                )}',
                style: TextStyle(),
              ),
              Text(
                'Adresse : ${valueOrDefault<String>(
                  widget.parcelAddress,
                  'Ajouter Adresses completes',
                )}',
                style: TextStyle(),
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        ),
      ),
    );
  }
}
