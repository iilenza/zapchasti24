import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/buyer/c_buyer_navigation_bar/c_buyer_navigation_bar_widget.dart';
import '/components/c_back_components/c_back_components_widget.dart';
import '/components/c_brands_check_box_list_tile_ad/c_brands_check_box_list_tile_ad_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/seller/c_empty_seller_offer/c_empty_seller_offer_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'c_buyer_ads_list_widget.dart' show CBuyerAdsListWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CBuyerAdsListModel extends FlutterFlowModel<CBuyerAdsListWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Hide Filter Info)] action in Container widget.
  ApiCallResponse? apiResultwwyCopy;
  // Stores action output result for [Backend Call - API (deactivate filter links)] action in Container widget.
  ApiCallResponse? outputRebuild;
  // Model for cBackComponents component.
  late CBackComponentsModel cBackComponentsModel;
  // Model for cBuyerNavigationBar component.
  late CBuyerNavigationBarModel cBuyerNavigationBarModel;

  @override
  void initState(BuildContext context) {
    cBackComponentsModel = createModel(context, () => CBackComponentsModel());
    cBuyerNavigationBarModel =
        createModel(context, () => CBuyerNavigationBarModel());
  }

  @override
  void dispose() {
    cBackComponentsModel.dispose();
    cBuyerNavigationBarModel.dispose();
  }
}
