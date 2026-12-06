import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'custom_nav_bar_model.dart';
export 'custom_nav_bar_model.dart';

class CustomNavBarWidget extends StatefulWidget {
  const CustomNavBarWidget({super.key});

  @override
  State<CustomNavBarWidget> createState() => _CustomNavBarWidgetState();
}

class _CustomNavBarWidgetState extends State<CustomNavBarWidget> {
  late CustomNavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomNavBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 10.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        height: 48.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).farmGreen,
          boxShadow: [
            BoxShadow(
              blurRadius: 10.0,
              color: Color(0x26194B3A),
              offset: Offset(
                0.0,
                4.0,
              ),
            )
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(60.0),
            topRight: Radius.circular(60.0),
            bottomLeft: Radius.circular(60.0),
            bottomRight: Radius.circular(60.0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            FlutterFlowIconButton(
              borderRadius: 90.0,
              buttonSize: 48.0,
              fillColor: FlutterFlowTheme.of(context).farmGold,
              icon: Icon(
                Icons.add_a_photo_outlined,
                color: FlutterFlowTheme.of(context).farmGreen,
                size: 20.0,
              ),
              onPressed: () async {
                context.goNamed(HomePageWidget.routeName);
              },
            ),
            FlutterFlowIconButton(
              borderRadius: 90.0,
              buttonSize: 48.0,
              fillColor: FlutterFlowTheme.of(context).farmGold,
              icon: FaIcon(
                FaIconData(const IconData(/* solidSun */ 0xf185,
                    fontFamily: 'FontAwesomeSolid',
                    fontPackage: 'font_awesome_flutter')),
                color: FlutterFlowTheme.of(context).farmGreen,
                size: 20.0,
              ),
              onPressed: () async {
                context.goNamed(WeatherPageWidget.routeName);
              },
            ),
            FlutterFlowIconButton(
              borderRadius: 90.0,
              buttonSize: 48.0,
              fillColor: FlutterFlowTheme.of(context).farmGold,
              icon: FaIcon(
                FaIconData(const IconData(/* solidClock */ 0xf017,
                    fontFamily: 'FontAwesomeSolid',
                    fontPackage: 'font_awesome_flutter')),
                color: FlutterFlowTheme.of(context).farmGreen,
                size: 20.0,
              ),
              onPressed: () async {
                context.goNamed(PlanificateurClimatiqueWidget.routeName);
              },
            ),
            FlutterFlowIconButton(
              borderRadius: 90.0,
              buttonSize: 48.0,
              fillColor: FlutterFlowTheme.of(context).farmGold,
              icon: FaIcon(
                FaIconData(const IconData(/* solidFileAudio */ 0xf1c7,
                    fontFamily: 'FontAwesomeSolid',
                    fontPackage: 'font_awesome_flutter')),
                color: FlutterFlowTheme.of(context).farmGreen,
                size: 20.0,
              ),
              onPressed: () async {
                context.goNamed(PageLeonsWidget.routeName);
              },
            ),
          ],
        ),
      ),
    );
  }
}
