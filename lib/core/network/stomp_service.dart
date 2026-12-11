import 'dart:convert';
import 'package:stomp_dart_client/stomp_dart_client.dart';

class WithusStompService {
  StompClient? _client;

  bool get isConnected => _client?.connected ?? false;

  void connect({
    required String wsUrl,
    required String accessToken,
    required int roomId,
    required void Function(Map<String, dynamic> message) onMessage,
    void Function()? onConnected,
  }) {
    disconnect();
    _client = StompClient(
      config: StompConfig(
        url: wsUrl,
        stompConnectHeaders: {'Authorization': 'Bearer $accessToken'},
        webSocketConnectHeaders: {'Authorization': 'Bearer $accessToken'},
        onConnect: (frame) {
          onConnected?.call();
          _client?.subscribe(
            destination: '/topic/chat/$roomId',
            callback: (stompFrame) {
              if (stompFrame.body != null) {
                final decoded = jsonDecode(stompFrame.body!) as Map<String, dynamic>;
                onMessage(decoded);
              }
            },
          );
        },
      ),
    );
    _client!.activate();
  }

  void sendMessage({
    required int roomId,
    required String content,
  }) {
    if (!isConnected) return;
    _client?.send(
      destination: '/app/chat/$roomId',
      body: jsonEncode({'content': content}),
    );
  }

  void disconnect() {
    _client?.deactivate();
    _client = null;
  }
}
