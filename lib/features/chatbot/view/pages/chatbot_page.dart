import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import '../../model/chat_message.dart';
import '../../viewmodel/chatbot_viewmodel.dart';

class ChatBotPage extends StatelessWidget {
  const ChatBotPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatbotViewModel(),
      child: const _ChatBotView(),
    );
  }
}

class _ChatBotView extends StatefulWidget {
  const _ChatBotView();
  @override
  State<_ChatBotView> createState() => _ChatBotViewState();
}

class _ChatBotViewState extends State<_ChatBotView> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _send(BuildContext context) async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    await Provider.of<ChatbotViewModel>(
      context,
      listen: false,
    ).sendUserMessage(text);
    // Scroll to bottom after sending
    await Future.delayed(const Duration(milliseconds: 100));
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppPallete.textDark : AppPallete.textLight;
    final bgColor = isDark ? AppPallete.bgDark : AppPallete.bgLight;
    final inputBg = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.05);
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Text16(
          text: 'Ask the Bot',
          color: textColor,
          fontWeight: FontWeight.w700,
          fontSize: 22,
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.black.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: textColor, size: 24),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Consumer<ChatbotViewModel>(
        builder: (context, vm, _) {
          return SafeArea(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 70),
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: vm.messages.length,
                    itemBuilder: (context, idx) {
                      final msg = vm.messages[idx];
                      final isUser = msg.sender == ChatSender.user;
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            decoration: BoxDecoration(
                              color: isUser
                                  ? (isDark
                                        ? AppPallete.darkGradient1.withValues(
                                            alpha: 0.15,
                                          )
                                        : AppPallete.darkGradient2.withValues(
                                            alpha: 0.08,
                                          ))
                                  : (isDark
                                        ? Colors.white.withValues(alpha: 0.08)
                                        : Colors.black.withValues(alpha: 0.05)),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Text16(
                              text: msg.text,
                              color: isUser
                                  ? (isDark
                                        ? AppPallete.darkGradient2
                                        : AppPallete.darkGradient1)
                                  : textColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (vm.loading)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 80,
                    child: Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: isDark
                              ? AppPallete.darkGradient2
                              : AppPallete.darkGradient1,
                          strokeWidth: 3,
                        ),
                      ),
                    ),
                  ),
                // Input bar
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 8,
                      bottom: 16,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: inputBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextField(
                              controller: _controller,
                              style: TextStyle(
                                color: textColor,
                                fontFamily: 'JakartaSans',
                                fontSize: 16,
                              ),
                              cursorColor: textColor,
                              decoration: InputDecoration(
                                hintText: 'Ask a question…',
                                hintStyle: TextStyle(
                                  color: textColor.withValues(alpha: 0.7),
                                  fontFamily: 'JakartaSans',
                                  fontSize: 16,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                              ),
                              minLines: 1,
                              maxLines: 3,
                              onSubmitted: (_) => _send(context),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.send,
                              color: isDark
                                  ? AppPallete.darkGradient2
                                  : AppPallete.darkGradient1,
                              size: 28,
                            ),
                            onPressed: vm.loading ? null : () => _send(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
