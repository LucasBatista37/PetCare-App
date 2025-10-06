import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: WebAppWrapper(),
    );
  }
}

class WebAppWrapper extends StatefulWidget {
  const WebAppWrapper({super.key});

  @override
  State<WebAppWrapper> createState() => _WebAppWrapperState();
}

class _WebAppWrapperState extends State<WebAppWrapper> {
  late final WebViewController _controller;
  bool _controllerReady = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse('https://www.petcarezone.shop'));
      _controllerReady = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PetCareZone')),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            if (kIsWeb) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'WebView não é suportado no alvo "web" (navegador).',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Execute o app em um emulador/dispositivo Android ou iOS para usar o WebView,\n' 
                        'ou implemente um fallback (iframe/url_launcher) para a web.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }

            if (!_controllerReady) {
              return const Center(child: CircularProgressIndicator());
            }

            return WebViewWidget(controller: _controller);
          },
        ),
      ),
    );
  }
}
