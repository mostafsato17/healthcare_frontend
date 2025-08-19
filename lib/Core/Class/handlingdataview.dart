import 'package:flutter/widgets.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';

class handlingdataclass extends StatelessWidget {
  final StatutsRequest statutsRequest;
  final Widget widget;
  const handlingdataclass(
      {super.key, required this.statutsRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statutsRequest == StatutsRequest.loading
        ? const Center(child: Text("Loading ..."))
        : statutsRequest == StatutsRequest.offlinefailure
            ? const Center(child: Text("offlinefailure"))
            : statutsRequest == StatutsRequest.serverfailure
                ? const Center(child: Text("serverfailure"))
                : widget;
  }
}

class handlingdatarequast extends StatelessWidget {
  final StatutsRequest statutsRequest;
  final Widget widget;
  const handlingdatarequast(
      {super.key, required this.statutsRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statutsRequest == StatutsRequest.loading
        ? const Center(child: Text("Loading ..."))
        : statutsRequest == StatutsRequest.offlinefailure
            ? const Center(child: Text("offlinefailure"))
            : widget;
  }
}
