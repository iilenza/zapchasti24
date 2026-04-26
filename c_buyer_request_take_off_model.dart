import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/buyer/c_about_seller_card_req/c_about_seller_card_req_widget.dart';
import '/buyer/c_empty_buyer_offer/c_empty_buyer_offer_widget.dart';
import '/components/c_back_components/c_back_components_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'c_buyer_request_take_off_widget.dart' show CBuyerRequestTakeOffWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class CBuyerRequestTakeOffModel
    extends FlutterFlowModel<CBuyerRequestTakeOffWidget> {
  ///  Local state fields for this component.

  String activeRequestsByOffer = '0-0/0';

  int? selectedCountryId;

  int? selectedCityId;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Buyer Orders By Request Info)] action in ButtonAlive widget.
  ApiCallResponse? resultActiveRequestsByOffer;
  // Stores action output result for [Backend Call - API (Died Request Info)] action in ButtonAlive widget.
  ApiCallResponse? apiResultDEAD;
  // Stores action output result for [Backend Call - API (Complete Offer Info)] action in ButtonAlive widget.
  ApiCallResponse? apiResultCOMPL;
  // Stores action output result for [Backend Call - API (deactivate request links)] action in ButtonAlive widget.
  ApiCallResponse? outputRebuild;
  // State field(s) for DropDownCountry widget.
  int? dropDownCountryValue;
  FormFieldController<int>? dropDownCountryValueController;
  // State field(s) for DropDownCity widget.
  int? dropDownCityValue;
  FormFieldController<int>? dropDownCityValueController;
  // Model for cBackComponents component.
  late CBackComponentsModel cBackComponentsModel;

  @override
  void initState(BuildContext context) {
    cBackComponentsModel = createModel(context, () => CBackComponentsModel());
  }

  @override
  void dispose() {
    cBackComponentsModel.dispose();
  }
}
