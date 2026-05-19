import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/bot_provider.dart';

class BotScreen extends ConsumerStatefulWidget {
  const BotScreen({super.key});

  @override
  ConsumerState<BotScreen> createState() => _BotScreenState();
}

class _BotScreenState extends ConsumerState<BotScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  static const _orange = Color(0xFFD4A24C);

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    ref.read(botProvider.notifier).send(text);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final botState = ref.watch(botProvider);

    // نتابع الرسائل الجديدة للـ scroll
    ref.listen<BotState>(botProvider, (_, __) => _scrollToBottom());

    return Scaffold(
      appBar: AppBar(
        title: const Text('المساعد القانوني'),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
        actions: [
          if (botState.messages.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => ref.read(botProvider.notifier).clearChat(),
              tooltip: 'مسح المحادثة',
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child:
                botState.messages.isEmpty
                    ? const Center(
                      child: Text(
                        'اسأل المساعد القانوني أي سؤال',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                    : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: botState.messages.length,
                      itemBuilder: (_, i) => _buildBubble(botState.messages[i]),
                    ),
          ),
          if (botState.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: CircularProgressIndicator(color: _orange),
            ),
          _buildInputBar(botState.isLoading),
        ],
      ),
    );
  }

  Widget _buildBubble(ChatMessage msg) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Align(
      alignment: msg.isUser ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color:
              msg.isUser
                  ? _orange
                  : (isDark
                      ? const Color(0xFF2C2C2C)
                      : const Color(0xFFF0F0F0)),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(msg.isUser ? 4 : 16),
            bottomRight: Radius.circular(msg.isUser ? 16 : 4),
          ),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color:
                msg.isUser
                    ? Colors.white
                    : (isDark ? Colors.white : Colors.black87),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar(bool isLoading) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'اكتب سؤالك...',
                filled: true,
                fillColor:
                    isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onSubmitted: (_) => _send(),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: _orange,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: isLoading ? null : _send,
            ),
          ),
        ],
      ),
    );
  }
}
