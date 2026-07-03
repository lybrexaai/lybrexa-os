import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../shared/widgets/hud_panel.dart';
import '../avatar/avatar_widget.dart';
import '../../app/theme.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _dio = Dio(BaseOptions(baseUrl: 'http://localhost:4000'));
  final List<_Msg> _messages = [];
  String? _conversationId;
  String _avatarState = 'idle';

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();

    setState(() {
      _messages.add(_Msg('user', text));
      _avatarState = 'thinking';
    });

    try {
      final resp = await _dio.post('/api/chat/send', data: {
        'message': text,
        'conversationId': _conversationId,
      });

      if (resp.data['conversationId'] != null) {
        _conversationId = resp.data['conversationId'];
      }

      setState(() {
        _avatarState = 'speaking';
        _messages.add(_Msg('assistant', resp.data['message']));
      });

      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _avatarState = 'idle');
      });
    } catch (e) {
      setState(() {
        _avatarState = 'idle';
        _messages.add(_Msg('assistant', 'Error: Connection failed. Is backend running?'));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 3, child: HudPanel(title: 'Lybrexa // Channel', child: Column(
          children: [
            Expanded(child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) => _Bubble(msg: _messages[i]),
            )),
            _Composer(controller: _controller, onSend: _send),
          ],
        ))),
        const SizedBox(width: 16),
        SizedBox(width: 280, child: HudPanel(title: 'Core // Presence', child: Center(
          child: AvatarWidget(state: _avatarState, size: 160),
        ))),
      ],
    );
  }
}

class _Msg { String role; String text; _Msg(this.role, this.text); }

class _Bubble extends StatelessWidget {
  final _Msg msg;
  const _Bubble({required this.msg});
  @override
  Widget build(BuildContext context) {
    final isUser = msg.role == 'user';
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 640),
        decoration: BoxDecoration(
          color: isUser ? LybrexaTheme.purple.withOpacity(0.18) : LybrexaTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isUser ? LybrexaTheme.purple : LybrexaTheme.purpleDim),
        ),
        child: Text(msg.text.isEmpty ? '...' : msg.text, style: const TextStyle(color: LybrexaTheme.silver, height: 1.4)),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const _Composer({required this.controller, required this.onSend});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFF2A1A4A)))),
      child: Row(children: [
        Expanded(child: TextField(
          controller: controller,
          style: const TextStyle(color: LybrexaTheme.silver),
          decoration: InputDecoration(
            hintText: 'Speak to Lybrexa…',
            hintStyle: const TextStyle(color: Color(0xFF5A5A70)),
            filled: true, fillColor: LybrexaTheme.bg,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          ),
          onSubmitted: (_) => onSend(),
        )),
        const SizedBox(width: 10),
        IconButton(onPressed: onSend, icon: const Icon(Icons.send, color: LybrexaTheme.purple)),
      ]),
    );
  }
}
