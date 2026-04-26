import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/buyer/c_buyer_ads_list/c_buyer_ads_list_widget.dart';
import '/buyer/c_buyer_navigation_bar/c_buyer_navigation_bar_widget.dart';
import '/buyer/c_buyer_specialization_detail/c_buyer_specialization_detail_widget.dart';
import '/buyer/c_chats_buyer/c_chats_buyer_widget.dart';
import '/components/c_brands_check_box_list_tile_car/c_brands_check_box_list_tile_car_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'p_main_buyer_widget.dart' show PMainBuyerWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PMainBuyerModel extends FlutterFlowModel<PMainBuyerWidget> {
  ///  Local state fields for this page.

  int? carIdPage;

  int? yearIdBegin;

  int? yearIdEnd;

  String? uploadedMediaAddCarPage;

  String countVehicle = '0-0/0';

  int? vehicle;

  int? appLastBuild;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in pMainBuyer widget.
  List<AppVersionsRow>? apiAppLastBuild;
  // Stores action output result for [Backend Call - API (VehicleUser Info)] action in pMainBuyer widget.
  ApiCallResponse? apiResult1l8;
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
