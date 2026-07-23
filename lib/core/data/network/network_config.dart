

import 'package:e_commerce/core/enums/request_type.dart';
import 'package:e_commerce/ui/shared/utils.dart';

class NetworkConfig {
  static Map<String, String> getHeaders({
    bool needAuth = false,
    required RequestType type,
    bool isMultipart = false,
    Map<String, String>? extraHeaders,
  }) {
    return {
      if (needAuth && storage.getTokenInfo().token != null)
        "Authorization": "Bearer ${storage.getTokenInfo().token!}",

      if (type != RequestType.GET && !isMultipart)
        "Content-Type": "application/json",

      "Accept": "application/json",

      if (extraHeaders != null) ...extraHeaders,
      "Accept-Language": storage.getAppLanguge(),
    };
  }
}
