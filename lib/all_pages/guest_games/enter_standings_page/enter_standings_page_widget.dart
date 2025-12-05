import '/all_pages/guest_games/components/player_standing_input/player_standing_input_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'enter_standings_page_model.dart';
export 'enter_standings_page_model.dart';

class EnterStandingsPageWidget extends StatefulWidget {
  const EnterStandingsPageWidget({
    super.key,
    required this.gameId,
    required this.buyInAmount,
    int? totalAmountOnTable,
    required this.totalBuyInMultiple,
  }) : this.totalAmountOnTable = totalAmountOnTable ?? -1;

  final String? gameId;
  final int? buyInAmount;
  final int totalAmountOnTable;
  final int? totalBuyInMultiple;

  static String routeName = 'EnterStandingsPage';
  static String routePath = 'enterStandingsPage';

  @override
  State<EnterStandingsPageWidget> createState() =>
      _EnterStandingsPageWidgetState();
}

class _EnterStandingsPageWidgetState extends State<EnterStandingsPageWidget> {
  late EnterStandingsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EnterStandingsPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // Clear app variable final standings
      FFAppState().finalStandingsGlobalStateVariable = [];
      safeSetState(() {});
      // Clear Current Sum
      FFAppState().CurrentSumFinalGuest = 0;
      safeSetState(() {});
      // Query all players of this game
      _model.guestPlayerList = await PlayersGuestTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'game_id',
              widget!.gameId,
            )
            .order('created_at', ascending: true),
      );
      for (int loop1Index = 0;
          loop1Index < _model.guestPlayerList!.length;
          loop1Index++) {
        final currentLoop1Item = _model.guestPlayerList![loop1Index];
        // Add row in the array
        FFAppState().addToFinalStandingsGlobalStateVariable(
            PlayerStandingDataTypeStruct(
          playerID: currentLoop1Item.id,
          name: currentLoop1Item.guestPlayerName,
        ));
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return FutureBuilder<List<PlayersGuestRow>>(
      future: PlayersGuestTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'game_id',
              widget!.gameId,
            )
            .order('created_at', ascending: true),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<PlayersGuestRow> enterStandingsPagePlayersGuestRowList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                buttonSize: 60.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              title: Text(
                'Enter Final Standings',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.montserrat(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: Colors.white,
                      fontSize: 22.0,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: true,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 50.0, 10.0, 0.0),
                            child: Text(
                              'Total Amount on Table: ₹${valueOrDefault<String>(
                                widget!.totalAmountOnTable.toString(),
                                '-2',
                              )}',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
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
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 40.0, 0.0, 0.0),
                            child: Text(
                              'Balance: ₹${(widget!.totalAmountOnTable - FFAppState().CurrentSumFinalGuest).toString()}',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FFAppState().CurrentSumFinalGuest <=
                                            widget!.totalAmountOnTable
                                        ? FlutterFlowTheme.of(context).secondary
                                        : Color(0xFFFF0000),
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              10.0, 30.0, 10.0, 0.0),
                          child: Builder(
                            builder: (context) {
                              final listViewPlayerChildren =
                                  enterStandingsPagePlayersGuestRowList
                                      .toList();

                              return ListView.separated(
                                padding: EdgeInsets.symmetric(vertical: 5.0),
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listViewPlayerChildren.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 5.0),
                                itemBuilder:
                                    (context, listViewPlayerChildrenIndex) {
                                  final listViewPlayerChildrenItem =
                                      listViewPlayerChildren[
                                          listViewPlayerChildrenIndex];
                                  return Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: wrapWithModel(
                                      model: _model.playerStandingInputModels
                                          .getModel(
                                        listViewPlayerChildrenIndex.toString(),
                                        listViewPlayerChildrenIndex,
                                      ),
                                      updateCallback: () => safeSetState(() {}),
                                      updateOnChange: true,
                                      child: PlayerStandingInputWidget(
                                        key: Key(
                                          'Keyfkc_${listViewPlayerChildrenIndex.toString()}',
                                        ),
                                        playerName: listViewPlayerChildrenItem
                                            .guestPlayerName,
                                        rowIndex: listViewPlayerChildrenIndex,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Opacity(
                          opacity: 0.0,
                          child: Divider(
                            thickness: 4.0,
                            color: FlutterFlowTheme.of(context).alternate,
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: FFButtonWidget(
                              onPressed: (widget!.totalAmountOnTable !=
                                      FFAppState().CurrentSumFinalGuest)
                                  ? null
                                  : () async {
                                      for (int loop1Index = 0;
                                          loop1Index <
                                              FFAppState()
                                                  .finalStandingsGlobalStateVariable
                                                  .length;
                                          loop1Index++) {
                                        final currentLoop1Item = FFAppState()
                                                .finalStandingsGlobalStateVariable[
                                            loop1Index];
                                        // Update each player row
                                        await PlayersGuestTable().update(
                                          data: {
                                            'final_stack':
                                                currentLoop1Item.finalChips,
                                            'player_status': 'left',
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'id',
                                            currentLoop1Item.playerID,
                                          ),
                                        );
                                      }
                                      // Update game status to ended
                                      await GamesGuestTable().update(
                                        data: {
                                          'guest_game_status': 'ended',
                                        },
                                        matchingRows: (rows) => rows.eqOrNull(
                                          'id',
                                          widget!.gameId,
                                        ),
                                      );
                                      await CalculateNetWinningsGuestCall.call(
                                        gameId: widget!.gameId,
                                      );

                                      context.pushNamed(
                                        WinningsPageWidget.routeName,
                                        queryParameters: {
                                          'gameId': serializeParam(
                                            widget!.gameId,
                                            ParamType.String,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                              text: 'Show Winnings',
                              icon: FaIcon(
                                FontAwesomeIcons.arrowRight,
                                size: 14.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconAlignment: IconAlignment.end,
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.montserrat(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                                disabledColor:
                                    FlutterFlowTheme.of(context).alternate,
                                disabledTextColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
