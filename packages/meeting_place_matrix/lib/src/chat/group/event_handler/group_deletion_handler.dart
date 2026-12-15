import 'package:meeting_place_chat/meeting_place_chat.dart';
import 'package:meeting_place_core/meeting_place_core.dart';

import 'group_event_authorization.dart';

class GroupDeletionHandler implements ChatEventHandler {
  GroupDeletionHandler({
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

  static const String _logKey = 'GroupDeletionHandler';

  @override
  Future<void> handle(IncomingChatEvent event) async {
    final group = _getGroup();
    if (group.isDeleted) return;

    if (!isAuthorizedGroupAdministrator(
      group: group,
      senderDid: event.senderDid,
    )) {
      _logger.warning(
        'Ignoring group deletion from a sender that is not the group owner',
        name: _logKey,
      );
      return;
    }

    group.markAsDeleted();
    await _coreSDK.updateGroup(group);
    _setGroup(group);

    final chatItem = await _chatRepository.createMessage(
      EventMessage.groupDeleted(chatId: _chatId, groupDid: group.did),
    );

    _streamManager.pushData(
      StreamData(
        event: ChatGroupDeletedEvent(groupDid: group.did),
        chatItem: chatItem,
      ),
    );
  }
}
