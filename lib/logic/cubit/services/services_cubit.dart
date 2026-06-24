// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:developer';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';
import 'package:ezzalarab/data/models/local_details_actions.dart';
import 'package:ezzalarab/data/models/service_item.dart';
import 'package:ezzalarab/data/models/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:ezzalarab/data/repositories/services.dart';
part 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  ServicesRepository servicesRepository;
  ServicesCubit(this.servicesRepository)
    : super(GetServicesLoadingState(isGettingAll: false));

  final localActions = [
    LocalDetailsActions(
      icon: AppImages.www,
      title: "website",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.messaging,
      title: "messages",
      onPressed: () {},
    ),
    LocalDetailsActions(icon: AppImages.phone, title: "call", onPressed: () {}),
    LocalDetailsActions(
      icon: AppImages.blueLocation,
      title: "direction",
      onPressed: () {},
    ),
    LocalDetailsActions(
      icon: AppImages.share,
      title: "share",
      onPressed: () {},
    ),
  ];

  final servicesIcons = [
    AppImages.healthcare,
    AppImages.retail_shops,
    AppImages.food_dining,
    AppImages.places_worship,
    AppImages.education,
    AppImages.home_services
  ];
  int? lastpage = 5;

  void getServices({
    required int pageNo,
    required int categoryId,
    int? perPage,
    String? keyword,
  }) async {
    try {
      emit(GetServicesLoadingState(isGettingAll: true));
      final response = await servicesRepository.getServices(
        pageNo: pageNo,
        categoryId: categoryId,
        keyword: keyword,
      );
      lastpage = response.meta!.pagination!.totalPages!;
      emit(
        GetServicessuccesState(isGettingAll: false, services: response.items!),
      );
    } on ApiException catch (e) {
      emit(GetServicesFAilureState(message: e.failure.message));
    }
  }

  getMoreServices({
    required int pageNo,
    required int categoryId,
    String? keyword,
  }) async {
    try {
      final moreServices = await servicesRepository.getServices(
        pageNo: pageNo,
        categoryId: categoryId,
        keyword: keyword,
      );
      List<Item> items = (state as GetServicessuccesState).services;
      items.addAll(moreServices.items!);
      log(items.length.toString());
      if (pageNo == lastpage) {
        _drawMarkers(items);
      }

      emit(
        GetServicessuccesState(
          isGettingAll: pageNo == lastpage,
          services: items,
        ),
      );
    } catch (e) {
      emit(GetServicesFAilureState(message: e.toString()));
    }
  }
  //services with classifications
  Future<void> getServicesWithClassifications({
    required int pageNo,
    required String classification,
    int? perPage,
  }) async {
    try {
      emit(GetServicesLoadingState(isGettingAll: true));
      final response = await servicesRepository.getServicesWithClassification(
        pageNo: pageNo,
        classification: classification,
        perPage: perPage
        
      );
      lastpage = response.meta!.pagination!.totalPages!;
      emit(
        GetServicessuccesState(isGettingAll: false, services: response.items!),
      );
    } on ApiException catch (e) {
      emit(GetServicesFAilureState(message: e.failure.message));
    }
  }

  getMoreServicesWithClassification({
     required int pageNo,
    required String classification,
    int? perPage,
  }) async {
    try {
      final moreServices = await servicesRepository.getServicesWithClassification(
        pageNo: pageNo,
        classification: classification,
        perPage: perPage,
      );
      List<Item> items = (state as GetServicessuccesState).services;
      items.addAll(moreServices.items!);
      log(items.length.toString());
      if (pageNo == lastpage) {
        _drawMarkers(items);
      }

      emit(
        GetServicessuccesState(
          isGettingAll: pageNo == lastpage,
          services: items,
        ),
      );
    } catch (e) {
      emit(GetServicesFAilureState(message: e.toString()));
    }
 
}
 Timer? _debounce;
  void debouncedSearch({
  required String keyword,
  required int categoryId,
  int pageNo = 1,
}) {
  // Cancel previous debounce timer
  _debounce?.cancel();

  // Start new debounce timer
  _debounce = Timer(const Duration(milliseconds: 900), () {
    // The actual search function after user stops typing
    getServices(
      pageNo: pageNo,
      categoryId: categoryId,
      keyword: keyword,
    );
  });
}


  Future<Position> _getCurrentPosition() async {
    final currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.best),
    );
    return currentPosition;
  }

  Future<Uint8List> _loadNetworkImage(
    String url, {
    int targetWidth = 100,
  }) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      // throw Exception("Failed to load marker image");
    }

    final bytes = response.bodyBytes;

    // Resize the image to avoid huge marker icons
    final codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: targetWidth,
    );
    final frame = await codec.getNextFrame();
    final data = await frame.image.toByteData(format: ui.ImageByteFormat.png);

    return data!.buffer.asUint8List();
  }

  Future<BitmapDescriptor> createCustomMarkerBitmap(String imageUrl) async {
    const double width = 120.0;
    const double height = 150.0; // Extra height for the tail
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = AppColors.primaryColor;

    // Draw the pin tail
    final Path tailPath = Path()
      ..moveTo(width / 2 - 15, width - 5)
      ..lineTo(width / 2 + 15, width - 5)
      ..lineTo(width / 2, height)
      ..close();
    canvas.drawPath(tailPath, paint);

    // Draw circular background / border
    canvas.drawCircle(Offset(width / 2, width / 2), width / 2, paint);

    // Draw white inner circle
    final Paint whitePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(width / 2, width / 2), width / 2 - 8, whitePaint);

    try {
      final int imageSize = (width - 16).toInt(); 
      final Uint8List imageBytes = await _loadNetworkImage(imageUrl, targetWidth: imageSize);
      final ui.Codec codec = await ui.instantiateImageCodec(imageBytes, targetWidth: imageSize, targetHeight: imageSize);
      final ui.FrameInfo frameInfo = await codec.getNextFrame();
      final ui.Image image = frameInfo.image;

      canvas.save();
      final Path clipPath = Path()..addOval(Rect.fromCircle(center: Offset(width / 2, width / 2), radius: width / 2 - 8));
      canvas.clipPath(clipPath);

      canvas.drawImage(image, Offset((width - image.width) / 2, (width - image.height) / 2), Paint());
      canvas.restore();
    } catch (e) {
      log("Error drawing marker image: $e");
    }

    // Convert to Bitmap
    final ui.Image markerAsImage = await pictureRecorder.endRecording().toImage(width.toInt(), height.toInt());
    final ByteData? byteData = await markerAsImage.toByteData(format: ui.ImageByteFormat.png);
    final Uint8List uint8List = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(uint8List);
  }

  Set<Marker> markers = <Marker>{};
  _drawMarkers(List<Item> items) async {
    final currentPosition = await _getCurrentPosition();
    markers.add(
      Marker(
        markerId: MarkerId((1).toString()),
        position: LatLng(currentPosition.latitude, currentPosition.longitude),

        icon: await widgetToBitmapDescriptor(buildMarkerWidget()),
      ),
    );

    // for (var i = 0; i < items.length; i++) {
    //   if (i >= 10) {
    //     break;
    //   }
    //   final Uint8List markerIcon = await _loadNetworkImage(items[i].logo ?? '');
    //   markers.add(
    //     Marker(
    //       markerId: MarkerId((i + 1).toString()),
    //       position: LatLng(
    //         double.parse(items[i].location!.lat ?? ''),
    //         double.parse(items[i].location!.lng ?? ''),
    //       ),
    //       icon: await BitmapDescriptor.bytes(markerIcon),
    //       infoWindow: InfoWindow(
    //         title: items[i].businessName,
    //         snippet: items[i].state,
    //       ),
    //     ),
    //   );
    // }
  }

  Widget buildMarkerWidget() {
    return Column(
      children: [
        Container(
          height: 40.0,
          width: 40.0,
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage("assets/test/resturant.png"),
            ),
          ),
          //child: Image.asset(name),
        ),
      ],
    );
  }

  Future<BitmapDescriptor> widgetToBitmapDescriptor(
    Widget widget, {
    double width = 40,
    double height = 40,
  }) async {
    // Step 1: Create a RepaintBoundary and attach the widget
    final repaintBoundary = RenderRepaintBoundary();

    // Step 2: Create a fake pipeline to render offscreen
    final renderView = RenderView(
      view: WidgetsBinding.instance.platformDispatcher.views.first,
      child: RenderPositionedBox(
        alignment: Alignment.center,
        child: repaintBoundary,
      ),
      configuration: ViewConfiguration(
        physicalConstraints: BoxConstraints(maxHeight: height, maxWidth: width),
        devicePixelRatio: ui.window.devicePixelRatio,
      ),
    );

    final pipelineOwner = PipelineOwner();
    pipelineOwner.rootNode = renderView;
    renderView.attach(pipelineOwner);
    final buildOwner = BuildOwner(focusManager: FocusManager());
    final renderElement = RenderObjectToWidgetAdapter<RenderBox>(
      container: repaintBoundary,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(width: width, height: height, child: widget),
      ),
    ).attachToRenderTree(buildOwner);

    buildOwner.buildScope(renderElement);
    buildOwner.finalizeTree();
    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();

    // Step 3: Convert to image
    final image = await repaintBoundary.toImage(
      // ignore: deprecated_member_use
      pixelRatio: ui.window.devicePixelRatio,
    );
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(bytes);
  }

  void getServiceItem(int itemNo) async {
    try {
      emit(GetServiceItemLoadingState());

      final result = await servicesRepository.getServiceItem(itemNo);

      emit(GetServiceItemSuccessState(vendor: result.vendor!));
    } on ApiException catch (e) {
      emit(GetServiceItemErrorState(message: e.failure.message));
    }
  }

  //Filter Lists
  final states = List<States>.empty(growable: true);
  final categories = List<Items>.empty(growable: true);
  final rates = [1, 2, 3, 4, 5];

  void getStates() async {
    try {
      // emit(GetStatesLoadingState());
      final result = await servicesRepository.getStates();
      states.addAll(result.states);
      //emit(GetStatesSuccessState(states: result.states));
    } on ApiException {
      //emit(GetStatesFailureState(message: e.failure.message));
    }
  }

  void getCategories() async {
    try {
      // emit(GetStatesLoadingState());
      final result = await servicesRepository.getCategories();
      result.categories.forEach((cat) {
        categories.addAll(cat.items!);
      });
      //emit(GetStatesSuccessState(states: result.states));
    } on ApiException {
      //emit(GetStatesFailureState(message: e.failure.message));
    }
  }

  final classifications = List<String>.empty(growable: true);
  void getClassifications() async {
    try {
      // emit(GetStatesLoadingState());
      final result = await servicesRepository.getClassifications();
      classifications.addAll(result);
      //emit(GetStatesSuccessState(states: result.states));
    } on ApiException {
      //emit(GetStatesFailureState(message: e.failure.message));
    }
  }

  int? chosenCategory;

  void changeCategory(Items category) {
    chosenCategory = category.id!;
    emit(
      GetServicessuccesState(
        services: (state as GetServicessuccesState).services,
      ),
    );
  }

  int? chosenState;
  void changeState(int? id) {
    chosenState = id;
    emit(
      GetServicessuccesState(
        services: (state as GetServicessuccesState).services,
      ),
    );
  }

  int? chosenRating;
  void changeRating(int rating) {
    chosenRating = rating;
    emit(
      GetServicessuccesState(
        services: (state as GetServicessuccesState).services,
      ),
    );
  }
}
