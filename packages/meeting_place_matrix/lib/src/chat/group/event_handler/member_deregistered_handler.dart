import 'package:meeting_place_chat/meeting_place_chat.dart';
import 'package:meeting_place_core/meeting_place_core.dart';

import 'group_event_authorization.dart';

/// Applies a member leaving or being removed from the group.
///
/// A member may always leave on their own (the sender is the member). Removing
/// another member is accepted only from the group owner (see
/// [isAuthorizedGroupAdministrator]); any other sender is ignored and logged.
class MemberDeregisteredHandler implements ChatEventHandler {
  MemberDeregisteredHandler({
    required MeetingPlaceCoreSDK coreSDK,
    required ChatRepository chatRepository,
    required ChatStream streamManager,
    required String chatId,
    required Group Function() getGroup,
    required void Function(Group) setGroup,
    required MeetingPlaceChatSDKLogger logger,
  }) : _coreSDK = coreSDK,
       _chatRepository = chatRepository,
       _streamManager = streamManager,
       _chatId = chatId,
       _getGroup = getGroup,
       _setGroup = setGroup,
       _logger = logger;

  final MeetingPlaceCoreSDK _coreSDK;
  final ChatRepository _chatRepository;
  final ChatStream _streamManager;
  final String _chatId;
  final Group Function() _getGroup;
  final void Function(Group) _setGroup;
  final MeetingPlaceChatSDKLogger _logger;

  static const String _logKey = 'MemberDeregisteredHandler';

  @override
  Future<void> handle(IncomingChatEvent event) async {
    final group = _getGroup();
    final memberDid = event.targetDid ?? event.senderDid;
    if (memberDid == null) return;

    // A removal with no known sender is treated as one by someone else, so
    // it needs the owner like any other removal: it fails closed.
    final senderDid = event.senderDid;
    final isRemovalByAnother = senderDid != memberDid;
    if (isRemovalByAnother &&
        !isAuthorizedGroupAdministrator(group: group, senderDid: senderDid)) {
      _logger.warning(
        'Ignoring member removal from a sender that is not the group owner',
        name: _logKey,
      );
      return;
    }

    final member = group.members.firstWhere(
      (member) => member.did == memberDid,
      orElse: () => throw Exception('Member not found in group'),
    );

    if (member.status == GroupMemberStatus.deleted) return;

    member.status = GroupMemberStatus.deleted;
    await _coreSDK.updateGroup(group);
    _setGroup(group);

    final chatItem = await _chatRepository.createMessage(
      EventMessage.groupMemberLeft(
        chatId: _chatId,
        groupDid: group.did,
        memberDid: memberDid,
        memberCard: member.contactCard.toJson(),
        reason: _leaveReasonFor(event, memberDid),
      ),
    );

    _streamManager.pushData(
      StreamData(
        event: ChatMemberDeregisteredEvent(
          groupDid: group.did,
          memberDid: memberDid,
        ),
        chatItem: chatItem,
      ),
    );
  }

  GroupMemberLeaveReason _leaveReasonFor(
    IncomingChatEvent event,
    String memberDid,
  ) {
    final senderDid = event.senderDid;
    if (senderDid != null && senderDid != memberDid) {
      return GroupMemberLeaveReason.kick;
    }
    return GroupMemberLeaveReason.leave;
  }
}
