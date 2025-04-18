import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/constant.dart';
import '../core/helper.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  late GenerativeModel _model;
  late ChatSession _chatSession;
  late DatabaseReference _chatRef;
  late String _userId;

  @override
  void initState() {
    super.initState();
    _userId = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';
    _chatRef = FirebaseDatabase.instance.ref().child('chats').child(_userId);

    // Initialize Gemini model (formerly Bard)
    _model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: 'API KEY ', // Store this securely
    );

    _chatSession = _model.startChat(
      history: [
        Content.text(
            'You are a friendly fitness assistant named Fitness Buddy. Provide concise, helpful fitness advice, workout guidance, and motivational tips. Keep responses short and focused on fitness topics.'
        )
      ],
    );

    // Load chat history from Firebase
    _loadChatHistory();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Load chat history from Firebase
  Future<void> _loadChatHistory() async {
    setState(() => _isTyping = true);

    try {
      final snapshot = await _chatRef.get();
      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;

        List<ChatMessage> loadedMessages = [];
        data.forEach((key, value) {
          final message = ChatMessage(
            text: value['text'],
            isUser: value['isUser'],
            timestamp: DateTime.fromMillisecondsSinceEpoch(value['timestamp']),
          );
          loadedMessages.add(message);
        });

        // Sort messages by timestamp
        loadedMessages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

        setState(() {
          _messages.addAll(loadedMessages);
        });
      }
    } catch (e) {
      Helper.showSnackBar(context, "Failed to load chat history: $e");
    } finally {
      setState(() => _isTyping = false);
    }
  }

  // Send message to Gemini and store in Firebase
  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = ChatMessage(
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMessage);
      _isTyping = true;
      _messageController.clear();
    });

    _saveMessageToFirebase(userMessage);
    _scrollToBottom();

    try {
      final response = await _chatSession.sendMessage(
        Content.text(text),
      );

      final botMessage = ChatMessage(
        text: response.text ?? "Sorry, I couldn't process that request.",
        isUser: false,
        timestamp: DateTime.now(),
      );

      setState(() {
        _messages.add(botMessage);
        _isTyping = false;
      });

      _saveMessageToFirebase(botMessage);
      _scrollToBottom();
    } catch (e) {
      setState(() => _isTyping = false);
      Helper.showSnackBar(context, "Failed to get response: $e");
    }
  }

  // Save message to Firebase Realtime Database
  Future<void> _saveMessageToFirebase(ChatMessage message) async {
    try {
      // Create a new entry with a unique key
      final newMessageRef = _chatRef.push();
      await newMessageRef.set({
        'text': message.text,
        'isUser': message.isUser,
        'timestamp': message.timestamp.millisecondsSinceEpoch,
      });
    } catch (e) {
      Helper.showSnackBar(context, "Failed to save message: $e");
    }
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
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF121212),
              Color(0xFF1E1E2E),
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? _buildWelcomeMessage()
                  : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  return _buildMessageBubble(_messages[index]);
                },
              ),
            ),
            if (_isTyping)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.darkCard,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentPink),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Typing...',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeMessage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.darkCard,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryPurple.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                "assets/icons/logo.png",
                fit: BoxFit.cover,
                width: 90,
                height: 90,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Your Fitness Coach',
            style: GoogleFonts.josefinSans(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Ask me anything about workouts, nutrition, or fitness goals. I\'m here to guide you!',
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 32),
          _buildSuggestionChips(),
        ],
      ),
    );
  }

  Widget _buildSuggestionChips() {
    final suggestions = [
      "Recommend a quick workout",
      "How to improve my form?",
      "Nutrition tips for recovery",
      "Help me stay motivated"
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: suggestions.map((suggestion) {
        return ActionChip(
          backgroundColor: AppColors.darkCard,
          side: BorderSide(color: AppColors.primaryPurple),
          label: Text(
            suggestion,
            style: GoogleFonts.montserrat(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          onPressed: () => _sendMessage(suggestion),
        );
      }).toList(),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: message.isUser
              ? AppColors.primaryPurple
              : AppColors.darkCard,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: GoogleFonts.montserrat(
                color: message.isUser
                    ? Colors.white
                    : AppColors.textPrimary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formatTimestamp(message.timestamp),
              style: GoogleFonts.montserrat(
                color: message.isUser
                    ? Colors.white70
                    : AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    return '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.darkBackground,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Ask your fitness coach...',
                  hintStyle: TextStyle(color: AppColors.textSecondary),
                  border: InputBorder.none,
                ),
                style: TextStyle(color: AppColors.textPrimary),
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: _isTyping ? null : _sendMessage,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.purpleGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: IconButton(
              onPressed: _isTyping
                  ? null
                  : () => _sendMessage(_messageController.text),
              icon: Icon(
                Icons.send_rounded,
                color: Colors.white,
              ),
              tooltip: 'Send message',
            ),
          ),
        ],
      ),
    );
  }
}

// Model for chat messages
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}