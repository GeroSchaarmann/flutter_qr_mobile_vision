import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:qr_mobile_vision/qr_camera.dart';

void main() {
  debugPaintSizeEnabled = false;
  runApp(HomePage());
}

class HomePage extends StatefulWidget {
  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyApp());
  }
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String qr;
  bool camState = false;
  GlobalKey<QrCameraState> qrCameraWidget = GlobalKey();

  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plugin example app'),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Expanded(
                child: camState
                    ? Center(
                        child: SizedBox(
                          width: 300.0,
                          height: 600.0,
                          child: QrCamera(
                            key: qrCameraWidget,
                            onError: (context, error) => Text(
                              error.toString(),
                              style: TextStyle(color: Colors.red),
                            ),
                            qrCodeCallback: (code) {
                              setState(() {
                                qr = code;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                border: Border.all(
                                    color: Colors.orange,
                                    width: 10.0,
                                    style: BorderStyle.solid),
                              ),
                            ),
                          ),
                        ),
                      )
                    : Center(child: Text("Camera inactive"))),
            Text("QRCODE: $qr"),
          ],
        ),
      ),
      floatingActionButton: Container(
        padding: EdgeInsets.symmetric(horizontal: 30.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            camState
                ? FloatingActionButton(
                    child: Text(
                      "zoom in",
                      textAlign: TextAlign.center,
                    ),
                    onPressed: () {
                      qrCameraWidget.currentState.zoomDevice(zoomOut: false);
                    })
                : SizedBox(),
            SizedBox(
              width: 30,
            ),
            camState
                ? FloatingActionButton(
                    child: Text(
                      "zoom out",
                      textAlign: TextAlign.center,
                    ),
                    onPressed: () {
                      qrCameraWidget.currentState.zoomDevice(zoomOut: true);
                    })
                : SizedBox(),
            SizedBox(
              width: 30,
            ),
            FloatingActionButton(
                child: Text(
                  "press me",
                  textAlign: TextAlign.center,
                ),
                onPressed: () {
                  setState(() {
                    camState = !camState;
                  });
                }),
          ],
        ),
      ),
    );
  }
}
