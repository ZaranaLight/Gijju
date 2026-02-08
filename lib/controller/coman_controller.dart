import 'package:carousel_slider/carousel_controller.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:gijuu/helper/coman_repo.dart';
import 'package:gijuu/utills/response_model.dart';

var app;

class ComanController extends GetxController implements GetxService {
  final ComanRepo authRepo;
  ComanController({required this.authRepo});

  bool _isLoading = false;
  Map<String, dynamic> _appsettingdata = { };
  List< dynamic> _likearray = [];
  Map<String, dynamic> _postcategory = {};
  List< dynamic> _getpostlike = [ ];
  String _likepost = "";

  bool get isLoading => _isLoading;
  Map<String, dynamic> get appsettingdata => _appsettingdata;
  List< dynamic>get likearray =>_likearray;
  Map<String, dynamic> get postcategory => _postcategory;
  List< dynamic> get getpostlike => _getpostlike;
  String get likepost => _likepost;


  Future<ResponseModel> getAppSetting(String device) async {
    _isLoading = true;
    update();
    Response response = await authRepo.getAppSetting(device);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      print("====app setting====");
      // authRepo.saveUserToken(response.body['token']);
      _appsettingdata = response.body['data'];
      app=_appsettingdata["app_details"]["id"];
      print(app);
      _likearray = appsettingdata["postLiked"];
       print(_likearray);
      responseModel = ResponseModel(true, response.body['message'],response.body);
    } else {
      responseModel = ResponseModel(false, response.statusText!,{});
    }
    _isLoading = false;
    update();
    return responseModel;
  }


  Future<Response> getPostCategory(int category, limit, offset) async {
    _isLoading = true;
    update();
    Response response = await authRepo.getPostCategory(category, limit, offset);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      print("====Postcategory====");
      if(offset == 0){
        _postcategory[category.toString()] = response.body['data'];
      }
      else{
        _postcategory[category.toString()].addAll(response.body['data']);
      }
      responseModel = ResponseModel(true, response.body['message'],response.body);
    } else {
      responseModel = ResponseModel(false, response.statusText!,{});
    }
    _isLoading = false;
    update();
    return response;
  }



  Future<Response> getlikepost(String device,int post, int category,int app,) async {
    _isLoading = true;
    update();
    Response response = await authRepo.getlikepost(device,post,category,app,);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      print("====_likepost====");
      _likepost = response.body['message'];
      responseModel = ResponseModel(true, response.body['message'],response.body);
    } else {
      responseModel = ResponseModel(false, response.statusText!,{});
    }
    _isLoading = false;
    update();
    return response;
  }

  Future<ResponseModel> likegetpost(String device) async {
    _isLoading = true;
    update();
    Response response = await authRepo.likegetpost(device);
    ResponseModel responseModel;
    if (response.statusCode == 200) {
      print("====get like post====");
      _getpostlike = response.body['data'];
      responseModel = ResponseModel(true, response.body['message'],response.body);
    } else {
      responseModel = ResponseModel(false, response.statusText!,{});
    }
    _isLoading = false;
    update();
    return responseModel;
  }
}
