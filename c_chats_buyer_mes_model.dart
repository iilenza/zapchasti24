import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/c_back_components/c_back_components_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_audio_player.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'c_chats_buyer_mes_widget.dart' show CChatsBuyerMesWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';

class CChatsBuyerMesModel extends FlutterFlowModel<CChatsBuyerMesWidget> {
  ///  Local state fields for this component.

  List<dynamic> myChatsMes = [];
  void addToMyChatsMes(dynamic item) => myChatsMes.add(item);
  void removeFromMyChatsMes(dynamic item) => myChatsMes.remove(item);
  void removeAtIndexFromMyChatsMes(int index) => myChatsMes.removeAt(index);
  void insertAtIndexInMyChatsMes(int index, dynamic item) =>
      myChatsMes.insert(index, item);
  void updateMyChatsMesAtIndex(int index, Function(dynamic) updateFn) =>
      myChatsMes[index] = updateFn(myChatsMes[index]);

  int offset = 0;

  bool isLoadingMore = true;

  int myChatsMesCount = 0;

  String? photoUrl;

  String? filePath;

  String? videoUrl;

  String? audioUrl;

  bool isRecording = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Chats Messages Buyer Info)] action in cChatsBuyerMes widget.
  ApiCallResponse? messagesInit;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in cChatsBuyerMes widget.
  List<dynamic>? mergeMessageListsAscOutput;
  // Stores action output result for [Backend Call - API (ch mark chat read)] action in cChatsBuyerMes widget.
  ApiCallResponse? chatReadOutputI;
  // Stores action output result for [Backend Call - API (ch presence open)] action in cChatsBuyerMes widget.
  ApiCallResponse? presenceOpenOutput;
  // Stores action output result for [Backend Call - API (ch presence close)] action in cChatsBuyerMes widget.
  ApiCallResponse? presenceCloseOutput;
  // State field(s) for ColumnMain widget.
  ScrollController? columnMainScrollController;
  // State field(s) for ColumnChat widget.
  ScrollController? columnChatScrollController;
  // Stores action output result for [Backend Call - API (Chats Messages Buyer Info)] action in Row widget.
  ApiCallResponse? messagesPagin;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in Row widget.
  List<dynamic>? mergeMessageListsAscPagin;
  // State field(s) for ListViewOld widget.
  ScrollController? listViewOldScrollController;
  // Stores action output result for [Backend Call - API (ch delete own message)] action in RowMy widget.
  ApiCallResponse? messageDeleteOutput;
  // Stores action output result for [Backend Call - Update Row(s)] action in RowMy widget.
  List<MessagesRow>? updateDeleteMessageRow;
  // State field(s) for ListViewNewReceived widget.
  ScrollController? listViewNewReceivedScrollController;
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Stores action output result for [Backend Call - API (ch send message)] action in IconButtonVideoSent widget.
  ApiCallResponse? apiResultSendMesVideo;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in IconButtonVideoSent widget.
  List<dynamic>? mergeMessageListsAscOut4;
  // Stores action output result for [Backend Call - API (ch mark chat read)] action in IconButtonVideoSent widget.
  ApiCallResponse? chatReadOutputV;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // Stores action output result for [Backend Call - API (ch send message)] action in IconButtonPhotoSent widget.
  ApiCallResponse? apiResultSendMesPhoto;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in IconButtonPhotoSent widget.
  List<dynamic>? mergeMessageListsAscOut3;
  // Stores action output result for [Backend Call - API (ch mark chat read)] action in IconButtonPhotoSent widget.
  ApiCallResponse? chatReadOutputP;
  bool isDataUploading_uploadDataAudioS = false;
  FFUploadedFile uploadedLocalFile_uploadDataAudioS =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataAudioS = '';

  // Stores action output result for [Backend Call - API (ch send message)] action in IconButtonAudioSent widget.
  ApiCallResponse? apiResultSendMesAudio;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in IconButtonAudioSent widget.
  List<dynamic>? mergeMessageListsAscOut5;
  // Stores action output result for [Backend Call - API (ch mark chat read)] action in IconButtonAudioSent widget.
  ApiCallResponse? chatReadOutputA;
  bool isDataUploading_uploadDataVideoS = false;
  FFUploadedFile uploadedLocalFile_uploadDataVideoS =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataVideoS = '';

  bool isDataUploading_uploadDataPhotoS = false;
  FFUploadedFile uploadedLocalFile_uploadDataPhotoS =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataPhotoS = '';

  // State field(s) for Column widget.
  ScrollController? columnController4;
  // State field(s) for TextFieldMessage widget.
  FocusNode? textFieldMessageFocusNode;
  TextEditingController? textFieldMessageTextController;
  String? Function(BuildContext, String?)?
      textFieldMessageTextControllerValidator;
  AudioRecorder? audioRecorder;
  String? audioRecordOutput;
  FFUploadedFile recordedFileBytes =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  // Stores action output result for [Backend Call - API (ch send message)] action in IconButtonTextSent widget.
  ApiCallResponse? apiResultSendMesText;
  // Stores action output result for [Custom Action - mergeMessageListsAsc] action in IconButtonTextSent widget.
  List<dynamic>? mergeMessageListsAscOut2;
  // Stores action output result for [Backend Call - API (ch mark chat read)] action in IconButtonTextSent widget.
  ApiCallResponse? chatReadOutputT;
  // Model for cBackComponents component.
  late CBackComponentsModel cBackComponentsModel;

  @override
  void initState(BuildContext context) {
    columnMainScrollController = ScrollController();
    columnChatScrollController = ScrollController();
    listViewOldScrollController = ScrollController();
    listViewNewReceivedScrollController = ScrollController();
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    cBackComponentsModel = createModel(context, () => CBackComponentsModel());
  }

  @override
  void dispose() {
    columnMainScrollController?.dispose();
    columnChatScrollController?.dispose();
    listViewOldScrollController?.dispose();
    listViewNewReceivedScrollController?.dispose();
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    columnController4?.dispose();
    textFieldMessageFocusNode?.dispose();
    textFieldMessageTextController?.dispose();

    cBackComponentsModel.dispose();
  }
}
