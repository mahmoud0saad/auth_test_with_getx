import 'package:face_recognition_auth/face_recognition_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FaceRegistrationScreen extends StatefulWidget {
  @override
  _FaceRegistrationScreenState createState() => _FaceRegistrationScreenState();
}

class _FaceRegistrationScreenState extends State<FaceRegistrationScreen> {
  final FaceAuthController _controller = FaceAuthController();
  String _status = "Initializing...";

  @override
  void initState() {
    super.initState();
    _startRegistration();
  }

  Future<void> _startRegistration() async {
    await _controller.initialize();

    _controller.register(
      samples: 4,
      userId: "user_123", // Unique user identifier
      onProgress: (state) {
        setState(() {
          switch (state) {
            case FaceAuthState.cameraOpened:
              _status = "Camera Ready";
              break;
            case FaceAuthState.detectingFace:
              _status = "Looking for Face";
              break;
            case FaceAuthState.collectingSamples:
              _status = "Registering Face Data";
              break;
            case FaceAuthState.success:
              _status = "Registration Complete!";
              break;
            case FaceAuthState.failed:
              _status = "Registration Failed";
              break;
            case FaceAuthState.matching:
            // TODO: Handle this case.
            case FaceAuthState.timeout:
            // TODO: Handle this case.
          }
        });
      },
      onDone: (user) {
        if (user != null) {
          print("User registered: ${user.id}");
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FaceAuthView(controller: _controller),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: Colors.black54,
              padding: EdgeInsets.all(16),
              child: Text(
                _status,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
