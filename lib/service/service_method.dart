import 'package:dio/dio.dart';
import '../config/service_url.dart';
import '../config/httpHeaders.dart';

/// 统一请求方法。接口异常时不抛错，返回 null，调用方根据 null 显示错误即可。
Future<dynamic> request(url, {defaultFormData}) async {
  try {
    Dio dio = Dio();
    dio.options.headers = HttpHeaders;
    dio.options.contentType = 'application/x-www-form-urlencoded';
    dio.options.validateStatus = (_) => true; // 任何状态码都不抛错，由后续逻辑处理
    var serviceUrl = url is String && url.startsWith('http') ? url : (servicePath[url] ?? '');
    if (serviceUrl.isEmpty) {
      print('请求异常：未找到接口地址 $url');
      return null;
    }
    Response response = defaultFormData == null
        ? await dio.post(serviceUrl)
        : await dio.post(serviceUrl, data: defaultFormData);
    if (response.statusCode == 200) {
      return response.data;
    } else {
      print('接口异常：statusCode=${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('接口异常：$e');
    return null;
  }
}
