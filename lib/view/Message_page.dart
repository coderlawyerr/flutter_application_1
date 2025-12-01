
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MessagaPage extends StatefulWidget {
  final String chatWithUserId;
  final String ilanId;

  const MessagaPage({super.key, required this.chatWithUserId, required this.ilanId});

  @override
  State<MessagaPage> createState() => _MessagaPageState();
}

class _MessagaPageState extends State<MessagaPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String? _chatId;
  String? _currentUserId;
  bool _isValidChat = false;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || widget.ilanId.isEmpty || widget.chatWithUserId.isEmpty) return;

    _currentUserId = user.uid;

    // 🔹 Chat ID: ilanId + alfabetik sıralı kullanıcı ID’leri
    _chatId = _getChatId();
    _isValidChat = true;

    _ensureChatRoomExists();
  }

  String _getChatId() {
    final uids = [_currentUserId!, widget.chatWithUserId];
    uids.sort(); // Alfabetik sıraya göre sıralar
    return "${widget.ilanId}_${uids.join('_')}";
  }

  Future<void> _ensureChatRoomExists() async {
    if (_chatId == null) return;

    final chatRef = FirebaseFirestore.instance.collection('ilanlar').doc(widget.ilanId).collection('chats').doc(_chatId!);

    final doc = await chatRef.get();
    if (!doc.exists) {
      await chatRef.set({
        'users': [_currentUserId, widget.chatWithUserId],
        'ilanId': widget.ilanId,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageAt': FieldValue.serverTimestamp(),
      });
    }
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty || !_isValidChat) return;

    final chatDocRef = FirebaseFirestore.instance.collection('ilanlar').doc(widget.ilanId).collection('chats').doc(_chatId!);

    await chatDocRef.collection('messages').add({
      'text': _messageController.text.trim(),
      'senderId': _currentUserId,
      'timestamp': FieldValue.serverTimestamp(),
    });

    await chatDocRef.update({
      'lastMessage': _messageController.text.trim(),
      'lastMessageAt': FieldValue.serverTimestamp(),
    });

    _messageController.clear();

    // Son mesaja otomatik kaydır
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildMessage(Map<String, dynamic> message) {
    final bool isMe = message["isMe"];
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
        decoration: BoxDecoration(
          gradient: isMe ? const LinearGradient(colors: [Colors.blueAccent, Colors.lightBlue]) : const LinearGradient(colors: [Colors.grey, Colors.grey]),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: isMe ? const Radius.circular(20) : const Radius.circular(0),
            bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(20),
          ),
        ),
        child: Text(
          message["text"],
          style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_isValidChat) {
      return Scaffold(
        appBar: AppBar(title: const Text("Hata")),
        body: const Center(child: Text("Sohbet bilgileri eksik veya kullanıcı giriş yapmamış.")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Mesajlaşma")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('ilanlar')
                  .doc(widget.ilanId)
                  .collection('chats')
                  .doc(_chatId!)
                  .collection('messages')
                  .orderBy('timestamp')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("Henüz mesaj yok, ilk mesajı siz gönderin."));
                }

                final messages = snapshot.data!.docs;

                return ListView.builder(
                  controller: _scrollController,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isMe = msg['senderId'] == _currentUserId; // 🔹 Kendi mesajımız mı
                    return _buildMessage({"text": msg['text'], "isMe": isMe});
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: "Mesaj yaz...",
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle),
                  child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _sendMessage),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
