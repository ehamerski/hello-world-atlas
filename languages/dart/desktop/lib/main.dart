// main.dart - the whole app: one window that shows "Hello, World!".
//
// Flutter apps are written in Dart. This file builds into a native macOS
// app. The same Dart code can build for Linux and Windows too, once their
// platform folders are added (see ../README.md). Flutter draws every widget
// itself with its own rendering engine; it does not use the operating
// system's buttons or labels. See "Flutter's rendering model" in
// https://docs.flutter.dev/resources/architectural-overview

// dart:io gives access to the operating system: environment variables and
// exit(). It is not available in a browser, but a desktop app has it.
import 'dart:io';

// The Material library: Google's Material Design widgets (pages, text).
// In Dart an import names a package ('package:flutter/...'), not a folder.
import 'package:flutter/material.dart';

// main() is the entry point. Dart calls it when the app starts.
void main() {
  // The self-check used by run.sh --verify. The variable TF_VERIFY=1 asks the
  // app to print the greeting and close by itself after about 2 seconds, so a
  // script can run it without a person closing the window. A student who runs
  // ./run.sh does not set it, so the window stays open.
  if (Platform.environment['TF_VERIFY'] == '1') {
    // print() writes a line to standard output.
    print('Hello, World!');
    // Future.delayed runs the callback later without blocking the UI.
    // exit(0) ends the process with status 0 ("success").
    Future.delayed(const Duration(seconds: 2), () => exit(0));
  }

  // runApp() makes HelloApp the root of the widget tree and draws it.
  runApp(const HelloApp());
}

// A widget is an object that describes part of the screen. StatelessWidget
// means this widget holds no changing state.
class HelloApp extends StatelessWidget {
  // `const` creates the object once at compile time. `super.key` passes an
  // optional identifier to the parent class.
  const HelloApp({super.key});

  // build() describes what this widget shows. Flutter calls it whenever the
  // window must be redrawn.
  @override
  Widget build(BuildContext context) {
    // MaterialApp sets up the theme and the default text style.
    return const MaterialApp(
      // Scaffold is the basic page layout; this page has only a body.
      home: Scaffold(
        // Center places its child in the middle of the window.
        body: Center(
          // Text shows a string. Its font and color come from the theme.
          child: Text('Hello, World!'),
        ),
      ),
    );
  }
}
