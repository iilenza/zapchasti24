import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/buyer/c_buyer_navigation_bar/c_buyer_navigation_bar_widget.dart';
import '/buyer/c_buyer_request_take_off/c_buyer_request_take_off_widget.dart';
import '/buyer/c_empty_buyer_request/c_empty_buyer_request_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'p_requests_buyer_widget.dart' show PRequestsBuyerWidget;
import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PRequestsBuyerModel extends FlutterFlowModel<PRequestsBuyerWidget> {
  ///  Local state fields for this page.

  String countApproved = '0-0/0';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Buyer Approved Requests Info)] action in pRequestsBuyer widget.
  ApiCallResponse? apiResultAPP;
  // Model for cBuyerNavigationBar component.
  late CBuyerNavigationBarModel cBuyerNavigationBarModel;

  @override
  void initState(BuildContext context) {
    cBuyerNavigationBarModel =
        createModel(context, () => CBuyerNavigationBarModel());
  }

  @override
  void dispose() {
    cBuyerNavigationBarModel.dispose();
  }
}
