import 'package:good_will/Core/Class/StatutsRequest.dart';

handlingdata(response) {
  if (response is StatutsRequest) {
    return response; 
  } else {
    return StatutsRequest.success;
  }
}
