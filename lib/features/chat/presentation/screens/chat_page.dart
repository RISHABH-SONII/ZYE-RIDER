// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Components/custom_appbar.dart';
// import 'package:zye_rides/Components/entry_field.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:zye_rides/Themes/style.dart';
// import 'package:flutter/material.dart';

// class ChatPage extends StatelessWidget {
//   const ChatPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const ChatWidget();
//   }
// }

// class ChatWidget extends StatefulWidget {
//   const ChatWidget({super.key});

//   @override
//   ChatWidgetState createState() => ChatWidgetState();
// }

// class ChatWidgetState extends State<ChatWidget> {
//   final TextEditingController _messageController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(124.0),
//           child: CustomAppBar(
//             leading: IconButton(
//               icon: const Hero(
//                 tag: 'arrow',
//                 child: Icon(Icons.keyboard_arrow_down),
//               ),
//               onPressed: () => Navigator.pop(context),
//             ),
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(0.0),
//               child: Hero(
//                 tag: 'Delivery Boy',
//                 child: Container(
//                   color: Theme.of(context).scaffoldBackgroundColor,
//                   padding: const EdgeInsets.symmetric(vertical: 12.0),
//                   child: ListTile(
//                     leading: const CircleAvatar(
//                       radius: 22.0,
//                       backgroundImage: AssetImage('images/profile.png'),
//                     ),
//                     title: Text(
//                       'George Anderson',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                     ),
//                     subtitle: Text(
//                       '\nDelivery Partner',
//                       style: Theme.of(context).textTheme.titleLarge,
//                     ),
//                     trailing: IconButton(
//                       icon: Icon(Icons.phone, color: kMainColor),
//                       onPressed: () {
//                         /*.........*/
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           )),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: DecoratedBox(
//           position: DecorationPosition.background,
//           decoration: const BoxDecoration(
//             image: DecorationImage(image: AssetImage('images/chat_bg.png'), fit: BoxFit.cover),
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: <Widget>[
//               const MessageStream(),
//               Container(
//                 color: Theme.of(context).scaffoldBackgroundColor,
//                 padding: const EdgeInsets.only(left: 12.0),
//                 child: EntryField(
//                   controller: _messageController,
//                   hint: AppLocalizations.of(context)!.enterMessage,
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       Icons.send,
//                       color: kMainColor,
//                     ),
//                     onPressed: () {
//                       _messageController.clear();
//                     },
//                   ),
//                   border: InputBorder.none,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class MessageStream extends StatelessWidget {
//   const MessageStream({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<MessageBubble> messageBubbles = [
//       MessageBubble(
//         sender: 'user',
//         text: AppLocalizations.of(context)!.heyThere,
//         time: '11:58 am',
//         isDelivered: false,
//         isMe: false,
//       ),
//       MessageBubble(
//         sender: 'delivery_partner',
//         text: AppLocalizations.of(context)!.onMyWay,
//         time: '11:59 am',
//         isDelivered: false,
//         isMe: true,
//       ),
//     ];
//     return Expanded(
//       child: ListView(
//         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
//         children: messageBubbles,
//       ),
//     );
//   }
// }

// class MessageBubble extends StatelessWidget {
//   final bool? isMe;
//   final String? text;
//   final String? sender;
//   final String? time;
//   final bool? isDelivered;

//   const MessageBubble({super.key, this.sender, this.text, this.time, this.isMe, this.isDelivered});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Column(
//         crossAxisAlignment: isMe! ? CrossAxisAlignment.end : CrossAxisAlignment.start,
//         children: <Widget>[
//           Material(
//             elevation: 4.0,
//             color: isMe! ? kMainColor : Theme.of(context).scaffoldBackgroundColor,
//             borderRadius: BorderRadius.circular(6.0),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
//               child: Column(
//                 crossAxisAlignment: isMe! ? CrossAxisAlignment.end : CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Text(
//                     text!,
//                     style: isMe!
//                         ? bottomBarTextStyle
//                         : Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 15.0),
//                   ),
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: <Widget>[
//                       Text(
//                         time!,
//                         style: TextStyle(
//                           fontSize: 10.0,
//                           color: isMe! ? kWhiteColor.withOpacity(0.75) : kLightTextColor,
//                         ),
//                       ),
//                       isMe!
//                           ? Icon(
//                               Icons.check_circle,
//                               color: isDelivered! ? Colors.blue : kDisabledColor,
//                               size: 12.0,
//                             )
//                           : const SizedBox.shrink(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ChatWidget();
  }
}

class ChatWidget extends StatefulWidget {
  const ChatWidget({super.key});

  @override
  ChatWidgetState createState() => ChatWidgetState();
}

class ChatWidgetState extends State<ChatWidget> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Demo messages - In a real app, these would come from a database or API
  final List<MessageModel> _messages = [
    MessageModel(
      id: '1',
      senderId: 'customer',
      text: 'Hey there! Is my order on the way?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      isDelivered: true,
      isRead: true,
    ),
    MessageModel(
      id: '2',
      senderId: 'delivery_partner',
      text: 'Yes, I\'m on my way. Will be there in 10 minutes.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
      isDelivered: true,
      isRead: true,
    ),
    MessageModel(
      id: '3',
      senderId: 'customer',
      text: 'Great! Can you please leave it at the door?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isDelivered: true,
      isRead: true,
    ),
    MessageModel(
      id: '4',
      senderId: 'delivery_partner',
      text: 'Sure, no problem. I\'ll let you know when I arrive.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      isDelivered: true,
      isRead: false,
    ),
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(MessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        senderId: 'delivery_partner', // Current user is the delivery partner
        text: _messageController.text.trim(),
        timestamp: DateTime.now(),
        isDelivered: true,
        isRead: false,
      ));
      _messageController.clear();
    });

    // Scroll to the bottom after sending a message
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

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.grey[50]!,
              Colors.white,
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 1,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black87),
              onPressed: () => context.pop(),
            ),
            titleSpacing: 0,
            title: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: const AssetImage(AppImages.profile),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'George Anderson',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Customer',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.phone, color: kMainColor),
                onPressed: () {
                  // Make a call
                },
              ),
              IconButton(
                icon: Icon(Icons.info_outline, color: Colors.grey[700]),
                onPressed: () {
                  // Show customer details
                },
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Date header
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  alignment: Alignment.center,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          kMainColor.withOpacity(0.1),
                          kMainColor.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: kMainColor.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Today',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: kMainColor,
                      ),
                    ),
                  ),
                ),

                // Message list
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final isMe = message.senderId == 'delivery_partner';

                      // Show time header if needed
                      final showTimeHeader = index == 0 ||
                          _messages[index]
                                  .timestamp
                                  .difference(_messages[index - 1].timestamp)
                                  .inMinutes >
                              30;

                      return Column(
                        children: [
                          if (showTimeHeader)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                _formatTimeHeader(message.timestamp),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),
                          MessageBubble(
                            message: message,
                            isMe: isMe,
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Message composer
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, -1),
                      ),
                    ],
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.add_circle_outline,
                            color: Colors.grey[600]),
                        onPressed: () {
                          // Show attachment options
                        },
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white,
                                kMainColor.withOpacity(0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: kMainColor.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                            border: Border.all(
                              color: kMainColor.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: TextField(
                            controller: _messageController,
                            decoration: InputDecoration(
                              hintText:
                                  AppLocalizations.of(context)?.enterMessage ??
                                      'Type a message',
                              hintStyle: TextStyle(color: Colors.grey[500]),
                              border: InputBorder.none,
                            ),
                            textCapitalization: TextCapitalization.sentences,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.send, color: kMainColor),
                        onPressed: _sendMessage,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTimeHeader(DateTime timestamp) {
    final now = DateTime.now();
    if (timestamp.day == now.day &&
        timestamp.month == now.month &&
        timestamp.year == now.year) {
      return 'Today';
    } else if (timestamp.day == now.day - 1 &&
        timestamp.month == now.month &&
        timestamp.year == now.year) {
      return 'Yesterday';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[300],
              backgroundImage: const AssetImage(AppImages.profile),
            ),
            const SizedBox(width: 8),
          ],
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: isMe
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [kMainColor, kMainColor.withOpacity(0.8)],
                      )
                    : LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.white, Colors.grey[50]!],
                      ),
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: !isMe ? const Radius.circular(4) : null,
                  bottomRight: isMe ? const Radius.circular(4) : null,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isMe
                        ? kMainColor.withOpacity(0.2)
                        : Colors.black.withOpacity(0.05),
                    blurRadius: isMe ? 8 : 2,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: isMe
                    ? null
                    : Border.all(
                        color: kMainColor.withOpacity(0.1),
                        width: 1,
                      ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 15,
                      color: isMe ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTime(message.timestamp),
                        style: TextStyle(
                          fontSize: 10,
                          color: isMe
                              ? Colors.white.withOpacity(0.8)
                              : Colors.grey[600],
                        ),
                      ),
                      if (isMe) ...[
                        const SizedBox(width: 4),
                        Icon(
                          message.isRead ? Icons.done_all : Icons.done,
                          size: 12,
                          color: message.isRead
                              ? Colors.blue[300]
                              : Colors.white.withOpacity(0.8),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isMe) const SizedBox(width: 24),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final hour = timestamp.hour.toString().padLeft(2, '0');
    final minute = timestamp.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class MessageModel {
  final String id;
  final String senderId;
  final String text;
  final DateTime timestamp;
  final bool isDelivered;
  final bool isRead;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.text,
    required this.timestamp,
    required this.isDelivered,
    required this.isRead,
  });
}
