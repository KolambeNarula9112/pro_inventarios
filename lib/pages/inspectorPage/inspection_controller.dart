import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/case.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

import '../../clean_architecture/core/utils/generic_remote_datasource.dart';
import '../../utility/constants.dart';

class InspectorController extends GetxController {
  // TextEditController
  TextEditingController propertyIdController = TextEditingController();
  TextEditingController surveyorNameController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController purposeController = TextEditingController();
  TextEditingController areaController = TextEditingController();
  TextEditingController furnishedController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController realTimeController = TextEditingController();
  TextEditingController cepController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController streetNumberController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController complementController = TextEditingController();
  TextEditingController dependencyDescriptionController =
      TextEditingController();

  // basicController
  TextEditingController fadeDescriptionsController = TextEditingController();

  InspectionModels? _inspectionData;
  String? inspectionModelError;
  bool inspectionModelLoading = true;

  String? _selectedInspection;

  String? get selectedInspection => _selectedInspection;

  String? _searchQuery;

  String get searchQuery => _searchQuery ?? "";

  set searchQuery(String query) {
    _searchQuery = query;
    update();
  }

  void setCurrentInspection(String? s) => _selectedInspection = s;
  List<Inspection> filteredItems = [];
  List<Inspection> inspections = [];
  List<TemplateModel> templateFilteredItems = [];

  void filterSearchResults(String query) {
    List<Inspection> searchList = [];
    List<TemplateModel> templateSearchList = [];
    searchList = inspections;
    templateSearchList = templates ?? [];
    if (query.isNotEmpty) {
      List<Inspection> tempList = [];
      List<TemplateModel> templateTempList = [];
      for (Inspection item in searchList) {
        if (item.uniqueId!.toLowerCase().contains(query.toLowerCase())) {
          tempList.add(item);
        }
      }
      for (TemplateModel item in templateSearchList) {
        if (item.name!.toLowerCase().contains(query.toLowerCase())) {
          templateTempList.add(item);
        }
      }
      templateFilteredItems.clear();
      templateFilteredItems.addAll(templateTempList);

      filteredItems.clear();
      filteredItems.addAll(tempList);
    } else {
      templateFilteredItems.clear();
      templateFilteredItems.addAll(templates ?? []);

      filteredItems.clear();
      filteredItems.addAll(inspections);
    }
    //update();
  }

  @override
  void onInit() {
    requestNotificationPermission().then((AuthorizationStatus value) {
      if (AuthorizationStatus.authorized == value) {
        final authService = Get.find<AuthService>();
        Debug("auth_user_id", authService.authUserId.value);
        FirebaseMessaging.instance
            .subscribeToTopic(authService.authUserId.value)
            // .then((value) => FirebaseMessaging.onBackgroundMessage(
            //     _firebaseMessagingBackgroundHandler))
            .onError((error, stackTrace) {
          Debug("subscribeToTopic_error", [error, stackTrace]);
        });
        FirebaseMessaging.onMessage.listen((RemoteMessage message) {
          Debug.info('Got a message whilst in the foreground!');
          Debug.info('Message data: ${message.data}');

          if (message.notification != null) {
            Debug.info(
                'Message also contained a notification: ${message.notification}');
          }
        });
      }
    }).onError((error, stackTrace) {
      Debug("requestNotificationPermission_error", [error, stackTrace]);
    });

    super.onInit();
  }

  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    Debug('Handling a background message', message);
  }

  void _firebaseMessagingForegroundHandler(RemoteMessage message) async {
    Debug("Got a message while in foreground");
    Debug("Message Data", message.data);
    if (message.notification != null) {
      Debug("Message contains a notification", message.notification);
    }
  }

  Future<void> setupInteractedMessage() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageOpenTerminated(initialMessage);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenBackground);
  }

  void _handleMessageOpenTerminated(RemoteMessage message) =>
      _handleMessageOpen(message);

  void _handleMessageOpenBackground(RemoteMessage message) =>
      _handleMessageOpen(message);

  void _handleMessageOpen(RemoteMessage message) {
    Debug(message.toString());
  }

  Future<AuthorizationStatus> requestNotificationPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    Debug('User granted permission: ', settings.authorizationStatus);
    return settings.authorizationStatus;
  }

  int? get selectedInspectionIndex {
    if (_selectedInspection == null) {
      return null;
    }
    for (int i = 0; i < (_inspectionData?.inspection?.length ?? 0); i++) {
      if (_inspectionData!.inspection![i].sId == _selectedInspection) {
        return i;
      }
    }
    return null;
  }

  String? _selectedBasicInfo;

  String? get selectedBasicInfo => _selectedBasicInfo;

  void setSelectedBasicInfo(String? s) => _selectedBasicInfo = s;

  int? get selectedBasicInfoIndex {
    if (_selectedInspection == null ||
        _selectedBasicInfo == null ||
        selectedInspectionIndex == null) {
      return null;
    }
    for (int i = 0;
        i <
            (_inspectionData!.inspection![selectedInspectionIndex!]
                        .basicInformation ??
                    [])
                .length;
        i++) {
      if (_inspectionData!
              .inspection![selectedInspectionIndex!].basicInformation?[i].sId ==
          _selectedBasicInfo) {
        return i;
      }
    }
    return null;
  }

  int _tabIndex = 0;

  int get tabIndex => _tabIndex;

  void setTabIndex(int i) {
    _tabIndex = i;
    update();
  }

  List<Inspection>? get inProgressInspections {
    return _inspectionData?.inspection
        ?.where((element) =>
            element.status == 'Assigned' ||
            element.status == 'Accepted' ||
            element.status == 'Created')
        .toList();
  }

  List<Inspection>? get finalizedInspections {
    // Debug(
    //     "inspection_data",
    //     _inspectionData?.inspection
    //         ?.where((toElement) => toElement.status == 'Finalized')
    //         .toList()
    //         .first
    //         .uniqueId);
    return _inspectionData?.inspection
        ?.where((element) => element.status == 'Finalized')
        .toList();
  }

  List<Inspection>? get allInspections {
    return _inspectionData?.inspection;
  }

  List<TemplateModel>? templates = [];

  List<Inspection>? getInspections() {
    if (_tabIndex == 0) {
      inspections = inProgressInspections ?? [];
      //edItems = inProgressInspections ?? [];
      filterSearchResults(searchQuery);
      return inProgressInspections;
    } else if (_tabIndex == 1) {
      inspections = finalizedInspections ?? [];
      //filteredItems = finalizedInspections ?? [];
      filterSearchResults(searchQuery);
      return finalizedInspections;
    } else if (_tabIndex == 2) {
      return templates;
    } else {
      return allInspections;
    }
  }

  /// *******************abhi********************

  var selectedLanguage = Get.locale?.languageCode.obs;

  set changeLanguage(String lang) {
    Locale locale = Locale(lang);
    Get.updateLocale(locale);
    selectedLanguage?.value = lang;
  }

  List<TemplateModel>? get getTemplates {
    filterSearchResults(searchQuery);
    return templates;
  }

  deleteInspection(
      context,
      id
      ) async {
    APICalls apiCalls = APICalls(
        path: '${APIPath.deleteInspection}/$id',body: {});
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.deleteData(withHeader: true);
    print(('deleteME@@ ${response}'));
    if (response["status"] == "success") {
      // showSnackbar(context, response['message']);
      print('INSPECTION DELETE: CALLING GETINSPECTIONS()');
      await fetchInspections().then((value) {
        inspections = getInspections()!;
        filteredItems = getInspections()!;
        inspectionModelError = null;
        inspectionModelLoading = false;
        update();
      });
    } else {
      print('ERROR:');
      inspectionModelError = 'ERROR';
      inspectionModelLoading = false;
      update();
    }
  }

  Future<bool> deleteAllTemplate() {
    final caseHand = Hand.box();
    templates = [];
    return caseHand.del("template_list");
  }

  Future<bool> deleteTemplate(String templateId) async {
    final caseHand = Hand.box();
    dynamic templateListSource = caseHand.get("template_list");
    if (templateListSource != null) {
      if (templateListSource is List && templateListSource.length == 1) {
        update();
        return deleteAllTemplate();
      }
      List<dynamic> templatesMap = jsonDecode(templateListSource);
      templatesMap.removeWhere((item) => item['id'] == templateId);
      templates?.removeWhere((element) => element.id == templateId);
      update();
      return await caseHand.put("template_list", jsonEncode(templatesMap));
    }
    return false;
  }

  List<TemplateModel> fetchTemplate() {
    final caseHand = Hand.box();
    dynamic templateListSource = caseHand.get("template_list");
    Debug("template_list_json", templateListSource);
    List<TemplateModel> temp = [];
    if (templateListSource != null) {
      List<dynamic> templatesMap = jsonDecode(templateListSource);

      templatesMap
          .map((e) => temp.add(TemplateModel.fromMap({
                'id': e['id'],
                'name': e['name'],
                'addedAt': DateTime.parse(e['addedAt'])
              })))
          .toList();

      return temp;
    }
    return temp;
  }

  Future<bool> persistTemplate(DataMap map) async {
    final caseHand = Hand.box();
    dynamic templateListSource = caseHand.get("template_list");

    List<dynamic> templates =
        templateListSource == null ? [] : jsonDecode(templateListSource);

    templates.add(map);
    return await caseHand.put("template_list", jsonEncode(templates));
  }

  List<TemplateModel>? createTemplate(
      String templateName, DateTime dateCreated) {
    Map<String, dynamic> map = {
      'id': const Uuid().v1(),
      'name': templateName,
      'addedAt': dateCreated
    };
    TemplateModel template = TemplateModel.fromMap(map);
    map['addedAt'] = map['addedAt'].toString();
    persistTemplate(map);

    templates?.add(template);
    templateFilteredItems.add(template);
    Debug("template_list", templates);
    update();
    return templates;
  }

  Future<Inspection> createInspection() async {
    final authService = Get.find<AuthService>();
    const String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.createInspection}';
    http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    final inspection = await dto.createRequest<Inspection>({
      'type': 'check-in',
      'status': 'Created',
      'entityId': authService.authEntityId.value,
      'approvalstatus': 'Pending',
      'surveyor': {
        'userId': authService.authUserId.value,
        'surveyordate': DateFormat("yyyy-MM-dd").format(DateTime.now())
      }
    }, endpoint,
        authToken: authService.authToken.value, responseDataKey: 'inspection');
    // inspections.add(inspection);
    // filteredItems.add(inspection);
    return inspection;
  }

  /// *******************abhi********************
  ///
  ///

  Future<void> fetchInspections() async {
    final authService = Get.find<AuthService>();

    APICalls apiCalls = APICalls(
        path: "${APIPath.getInspections}/${authService.authUserId}", body: {});

    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.getData(withHeader: true);

    if (response != null) {
      _inspectionData = InspectionModels.fromJson(response);
      // Debug(
      //     "inspection_created",
      //     _inspectionData?.inspection
      //         ?.firstWhere((e) => e.uniqueId == "INV0125")
      //         .sId);
      inspectionModelError = null;
      inspectionModelLoading = false;
      update();
    } else {
      inspectionModelError = 'Error';
      inspectionModelLoading = false;
      update();
      print('=====Error while fetching Inspections');
    }
  }

  inspectionStatusUpdate(
    context,
    id,
    jsonUpdateData,
  ) async {
    APICalls apiCalls = APICalls(
        path: '${APIPath.updateInspections}/$id', body: jsonUpdateData);
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.putData(withHeader: true);
    print(('updateME@@ ${response}'));
    if (response["status"] == "success") {
      // showSnackbar(context, response['message']);
      print('INSPECTION UPDATED: CALLING GETINSPECTIONS()');
      await fetchInspections().then((value) {
        inspections = getInspections()!;
        filteredItems = getInspections()!;
        inspectionModelError = null;
        inspectionModelLoading = false;
        update();
      });
    } else {
      print('ERROR:');
      inspectionModelError = 'ERROR';
      inspectionModelLoading = false;
      update();
    }
  }

  updateInspectionsAllDetails(context, id, jsonUpdateData, {filePath}) async {
    APICalls apiCalls = APICalls(
        path: '${APIPath.updateInspectionsDetails}/$id', listFile: filePath);
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.multipartPutListData(
        withHeader: true, multipartBody: jsonUpdateData);
    print(('updateME@@ ${response}'));
    if (response["status"] == "success") {
      await fetchInspections().then((value) {
        inspectionModelError = null;
        inspectionModelLoading = false;
        update();
      });
    } else {
      print('ERROR:');
      inspectionModelError = 'ERROR';
      inspectionModelLoading = false;
      update();
    }
  }

  bool updateBasicInfo(
      {required BasicInformation basicInfoData, String? basicInfoId}) {
    bool updated = false;
    if (_inspectionData != null &&
        _inspectionData!.inspection != null &&
        selectedInspectionIndex != null) {
      if (_inspectionData!
              .inspection![selectedInspectionIndex!].basicInformation ==
          null) {
        _inspectionData!.inspection![selectedInspectionIndex!]
            .basicInformation = <BasicInformation>[basicInfoData];
        updated = true;
      }

      if (!updated) {
        if (selectedBasicInfoIndex != null) {
          _inspectionData!.inspection![selectedInspectionIndex!]
              .basicInformation?[selectedBasicInfoIndex!] = basicInfoData;
        } else {
          _inspectionData!
              .inspection![selectedInspectionIndex!].basicInformation
              ?.add(basicInfoData);
        }
        updated = true;
      }
    }
    return updated;
  }
}
