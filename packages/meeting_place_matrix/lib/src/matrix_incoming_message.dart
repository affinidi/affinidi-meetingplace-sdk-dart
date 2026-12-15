import 'package:meeting_place_core/meeting_place_core.dart';

/// An [IncomingMessage] received from the Matrix transport.
class MatrixIncomingMessage extends IncomingMessage {
  const MatrixIncomingMessage({
    required super.senderDid,
    required super.timestamp,
    required this.roomId,
    required this.eventId,
    required this.type,
    required this.content,
    this.isFromMe = false,
    this.stateKey,
    this.senderUserId,
  });

  /// Builds the message for transport event [e], sent by [senderDid].
  ///
  /// Keeps the homeserver sender ID (`sender_id` metadata) as
  /// [senderUserId]: the room event router relies on it to tell a member
  /// leaving on their own from a removal by someone else.
  factory MatrixIncomingMessage.fromTransportEvent(
    TransportEvent e, {
    required String senderDid,
  }) => MatrixIncomingMessage(
    senderDid: senderDid,
    timestamp: e.timestamp,
    roomId: e.channelId,
    eventId: e.id,
    type: e.type,
    content: e.content,
    isFromMe: e.isFromMe,
    stateKey: e.metadata?['state_key'] as String?,
    senderUserId: e.metadata?['sender_id'] as String?,
  );

  final String roomId;
  final String eventId;
  final String type;
  final Map<String, dynamic> content;
  final bool isFromMe;

  /// Matrix `state_key` for state events. For `m.room.member` events this is
  /// the Matrix user ID of the user being affected. Null for non-state events.
  final String? stateKey;

  /// Matrix user ID of the sender, as given by the homeserver. Null when the
  /// transport did not provide it.
  final String? senderUserId;
}
