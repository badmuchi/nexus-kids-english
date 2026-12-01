import 'dart:js_interop';

@JS('nexusForceReload')
external void _nexusForceReload();

void triggerWebForceReload() {
  _nexusForceReload();
}
