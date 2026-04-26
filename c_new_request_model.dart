import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/buyer/c_buyer_request_take_off/c_buyer_request_take_off_widget.dart';
import '/components/c_back_components/c_back_components_widget.dart';
import '/components/c_details_check_box_list_tile_false/c_details_check_box_list_tile_false_widget.dart';
import '/components/c_details_check_box_list_tile_true/c_details_check_box_list_tile_true_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:math';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'c_new_request_widget.dart' show CNewRequestWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class CNewRequestModel extends FlutterFlowModel<CNewRequestWidget> {
  ///  Local state fields for this component.

  List<String> allPhotoList = [];
  void addToAllPhotoList(String item) => allPhotoList.add(item);
  void removeFromAllPhotoList(String item) => allPhotoList.remove(item);
  void removeAtIndexFromAllPhotoList(int index) => allPhotoList.removeAt(index);
  void insertAtIndexInAllPhotoList(int index, String item) =>
      allPhotoList.insert(index, item);
  void updateAllPhotoListAtIndex(int index, Function(String) updateFn) =>
      allPhotoList[index] = updateFn(allPhotoList[index]);

  List<String> oldPhotoList = [];
  void addToOldPhotoList(String item) => oldPhotoList.add(item);
  void removeFromOldPhotoList(String item) => oldPhotoList.remove(item);
  void removeAtIndexFromOldPhotoList(int index) => oldPhotoList.removeAt(index);
  void insertAtIndexInOldPhotoList(int index, String item) =>
      oldPhotoList.insert(index, item);
  void updateOldPhotoListAtIndex(int index, Function(String) updateFn) =>
      oldPhotoList[index] = updateFn(oldPhotoList[index]);

  int? reqIDComp;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldDescription widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  bool isDataUploading_uploadData0j8702 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadData0j8702 = [];
  List<String> uploadedFileUrls_uploadData0j8702 = [];

  // State field(s) for CheckboxUsed widget.
  bool? checkboxUsedValue;
  // State field(s) for CheckboxNew widget.
  bool? checkboxNewValue;
  // Stores action output result for [Backend Call - API (Upsert Request Info)] action in ButtonPublic widget.
  ApiCallResponse? apiResultz71;
  // Stores action output result for [Backend Call - API (rebuild links for request)] action in ButtonPublic widget.
  ApiCallResponse? outputRebuild;
  // Model for cBackComponents component.
  late CBackComponentsModel cBackComponentsModel;

  @override
  void initState(BuildContext context) {
    cBackComponentsModel = createModel(context, () => CBackComponentsModel());
  }

  @override
  void dispose() {
    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();

    cBackComponentsModel.dispose();
  }
}
