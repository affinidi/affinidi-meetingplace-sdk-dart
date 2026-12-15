import 'package:matrix/matrix.dart' as matrix;
import 'package:meeting_place_chat/meeting_place_chat.dart';
import 'package:meeting_place_core/meeting_place_core.dart';
import 'package:meeting_place_matrix/src/call/mpx_call_event_type.dart';
import 'package:meeting_place_matrix/src/chat/meeting_place_matrix_chat_sdk.dart';
import 'package:meeting_place_matrix/src/entity/call_outcome_record.dart';
import 'package:meeting_place_matrix/src/matrix_incoming_message.dart';
import 'package:meeting_place_matrix/src/transport/matrix/incoming/incoming_room_event_router.dart';
import 'package:meeting_place_matrix/src/transport/matrix/matrix_media_attachment.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../meeting_place_matrix.dart';
import '../../../mocks/mocks.dart';

class _MockChatEventHandler extends Mock implements ChatEventHandler {}

class _MockMeetingPlaceMatrixChatSDK extends Mock
    implements MeetingPlaceMatrixChatSDK {}

class _TestRouter extends IncomingRoomEventRouter {
  _TestRouter({
    required super.matrixHandlers,
    required super.chatHandlers,
    super.chatStream,
    this.targetDidResolver,
    // ignore: invalid_use_of_protected_member
  }) : super.withHandlers();

  final String? Function(MatrixRoomEvent)? targetDidResolver;

  @override
  Future<String?> resolveTargetDid(MatrixRoomEvent event) async =>
      targetDidResolver?.call(event);
}

MatrixRoomEvent _event({
  required String type,
  Map<String, dynamic> content = const {},
  String senderDid = 'did:test:alice',
}) => MatrixRoomEvent(
  id: 'evt-1',
  type: type,
  senderDid: senderDid,
  roomId: '!room:server',
  content: content,
  timestamp: DateTime.utc(2026, 1, 1),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      IncomingChatEvent(type: '', senderDid: null, content: const {}),
    );
  });

  group('IncomingRoomEventRouter._translate via route()', () {
    late _MockChatEventHandler memberJoinedHandler;
    late _MockChatEventHandler memberLeftHandler;
    late _MockChatEventHandler groupDeletionHandler;
    late _MockChatEventHandler groupDetailsHandler;
    late _MockChatEventHandler contactDetailsHandler;
    late _MockChatEventHandler chatEffectHandler;
    late _MockChatEventHandler fallthroughHandler;
    late _TestRouter router;

    setUp(() {
      memberJoinedHandler = _MockChatEventHandler();
      memberLeftHandler = _MockChatEventHandler();
      groupDeletionHandler = _MockChatEventHandler();
      groupDetailsHandler = _MockChatEventHandler();
      contactDetailsHandler = _MockChatEventHandler();
      chatEffectHandler = _MockChatEventHandler();
      fallthroughHandler = _MockChatEventHandler();

      for (final h in [
        memberJoinedHandler,
        memberLeftHandler,
        groupDeletionHandler,
        groupDetailsHandler,
        contactDetailsHandler,
        chatEffectHandler,
        fallthroughHandler,
      ]) {
        when(() => h.handle(any())).thenAnswer((_) async {});
      }

      router = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {
          ChatEventTypes.memberJoined: memberJoinedHandler,
          ChatEventTypes.memberLeft: memberLeftHandler,
          ChatEventTypes.groupDeletion: groupDeletionHandler,
          ChatEventTypes.groupDetailsUpdate: groupDetailsHandler,
          ChatEventTypes.contactDetailsUpdate: contactDetailsHandler,
          ChatEventTypes.chatEffect: chatEffectHandler,
          'm.custom.thing': fallthroughHandler,
        },
      );
    });

    test('m.room.member with membership=join → memberJoined', () async {
      await router.route(
        _event(
          type: matrix.EventTypes.RoomMember,
          content: const {'membership': 'join'},
        ),
      );
      verify(() => memberJoinedHandler.handle(any())).called(1);
      verifyNever(() => memberLeftHandler.handle(any()));
    });

    test('m.room.member with membership=leave → memberLeft', () async {
      await router.route(
        _event(
          type: matrix.EventTypes.RoomMember,
          content: const {'membership': 'leave'},
        ),
      );
      verify(() => memberLeftHandler.handle(any())).called(1);
    });

    test('m.room.member with unknown membership → silently ignored', () async {
      await router.route(
        _event(
          type: matrix.EventTypes.RoomMember,
          content: const {'membership': 'invite'},
        ),
      );
      verifyNever(() => memberJoinedHandler.handle(any()));
      verifyNever(() => memberLeftHandler.handle(any()));
    });

    test('com.affinidi.chat.group-deletion → groupDeletion', () async {
      await router.route(_event(type: 'com.affinidi.chat.group-deletion'));
      verify(() => groupDeletionHandler.handle(any())).called(1);
    });

    test(
      'com.affinidi.chat.group-details-update → groupDetailsUpdate',
      () async {
        await router.route(
          _event(type: 'com.affinidi.chat.group-details-update'),
        );
        verify(() => groupDetailsHandler.handle(any())).called(1);
      },
    );

    test(
      'com.affinidi.chat.contact-details-update → contactDetailsUpdate',
      () async {
        await router.route(
          _event(type: 'com.affinidi.chat.contact-details-update'),
        );
        verify(() => contactDetailsHandler.handle(any())).called(1);
      },
    );

    test('com.affinidi.chat.effect → chatEffect', () async {
      await router.route(_event(type: 'com.affinidi.chat.effect'));
      verify(() => chatEffectHandler.handle(any())).called(1);
    });

    test('unknown type passes through unchanged (fallthrough)', () async {
      await router.route(_event(type: 'm.custom.thing'));
      verify(() => fallthroughHandler.handle(any())).called(1);
    });

    test(
      'unrouted type pushes UnhandledChatEvent to the chat stream',
      () async {
        final stream = ChatStream();
        final emitted = <StreamData>[];
        stream.listen(emitted.add);

        final unhandledRouter = _TestRouter(
          matrixHandlers: const {},
          chatHandlers: const {},
          chatStream: stream,
        );

        await unhandledRouter.route(
          _event(type: 'm.totally.unmapped', content: const {'k': 'v'}),
        );
        await Future<void>.delayed(Duration.zero);

        verifyNever(() => chatEffectHandler.handle(any()));
        expect(emitted.length, 1);
        final event = emitted.single.event;
        expect(event, isA<UnhandledChatEvent>());
        event as UnhandledChatEvent;
        expect(event.type, 'm.totally.unmapped');
        expect(event.body, {'k': 'v'});
      },
    );

    test('IncomingChatEvent.senderDid is taken from event.senderDid', () async {
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.chatEffect: chatEffectHandler},
      );

      await captureRouter.route(
        _event(
          type: 'com.affinidi.chat.effect',
          senderDid: 'did:test:alice',
          content: const {'effect': 'confetti'},
        ),
      );

      final captured =
          verify(() => chatEffectHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.senderDid, 'did:test:alice');
      expect(captured.type, ChatEventTypes.chatEffect);
      expect(captured.content, {'effect': 'confetti'});
    });

    test('IncomingChatEvent.targetDid is populated from '
        'resolveTargetDid', () async {
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.memberLeft: memberLeftHandler},
        targetDidResolver: (_) => 'did:test:bob',
      );

      await captureRouter.route(
        _event(
          type: matrix.EventTypes.RoomMember,
          senderDid: 'did:test:alice',
          content: const {'membership': 'leave'},
        ),
      );

      final captured =
          verify(() => memberLeftHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.senderDid, 'did:test:alice');
      expect(captured.targetDid, 'did:test:bob');
    });

    test('IncomingChatEvent.targetDid defaults to null when the base '
        'router has no resolver', () async {
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.memberLeft: memberLeftHandler},
      );

      await captureRouter.route(
        _event(
          type: matrix.EventTypes.RoomMember,
          content: const {'membership': 'leave'},
        ),
      );

      final captured =
          verify(() => memberLeftHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.targetDid, isNull);
    });

    test('a member leaving on their own is sent as the resolved member DID '
        'when the transport knows only their Matrix user ID', () async {
      // A member who joined after the subscription started: the transport
      // could not resolve their DID and passes the raw Matrix user ID.
      const bobMatrixId = '@did_bob:server';
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.memberLeft: memberLeftHandler},
        targetDidResolver: (_) => 'did:test:bob',
      );

      await captureRouter.route(
        MatrixRoomEvent(
          id: 'evt-self-leave',
          type: matrix.EventTypes.RoomMember,
          senderDid: bobMatrixId,
          userId: bobMatrixId,
          roomId: '!room:server',
          content: const {'membership': 'leave'},
          timestamp: DateTime.utc(2026, 1, 1),
          stateKey: bobMatrixId,
        ),
      );

      final captured =
          verify(() => memberLeftHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.senderDid, 'did:test:bob');
      expect(captured.targetDid, 'did:test:bob');
    });

    test('a late joiner leaving through the transport mapping reaches the '
        'handler with their own DID as sender', () async {
      // What the Matrix transport emits for a member missing from the
      // subscription's participant snapshot: the raw Matrix user ID as
      // sender, plus the homeserver sender and state key as metadata.
      const bobMatrixId = '@did_bob:server';
      final transportEvent = TransportEvent(
        id: 'evt-late-leave',
        type: matrix.EventTypes.RoomMember,
        content: const {'membership': 'leave'},
        channelId: '!room:server',
        timestamp: DateTime.utc(2026, 1, 1),
        senderDid: bobMatrixId,
        metadata: const {'state_key': bobMatrixId, 'sender_id': bobMatrixId},
      );
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.memberLeft: memberLeftHandler},
        targetDidResolver: (_) => 'did:test:bob',
      );

      await captureRouter.route(
        MatrixRoomEvent.fromIncoming(
          MatrixIncomingMessage.fromTransportEvent(
            transportEvent,
            senderDid: transportEvent.senderDid!,
          ),
        ),
      );

      final captured =
          verify(() => memberLeftHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.senderDid, 'did:test:bob');
    });

    test('a removal by another user keeps that user as the sender', () async {
      const eveMatrixId = '@did_eve:server';
      final captureRouter = _TestRouter(
        matrixHandlers: const {},
        chatHandlers: {ChatEventTypes.memberLeft: memberLeftHandler},
        targetDidResolver: (_) => 'did:test:bob',
      );

      await captureRouter.route(
        MatrixRoomEvent(
          id: 'evt-kick',
          type: matrix.EventTypes.RoomMember,
          senderDid: eveMatrixId,
          userId: eveMatrixId,
          roomId: '!room:server',
          content: const {'membership': 'leave'},
          timestamp: DateTime.utc(2026, 1, 1),
          stateKey: '@did_bob:server',
        ),
      );

      final captured =
          verify(() => memberLeftHandler.handle(captureAny())).captured.single
              as IncomingChatEvent;
      expect(captured.senderDid, eveMatrixId);
      expect(captured.targetDid, 'did:test:bob');
    });
  });

  group('IncomingRoomEventRouter base handlers', () {
    test('routes mpx.call.outcome into CallOutcomeHandler', () async {
      final stream = ChatStream();
      final emitted = <StreamData>[];
      stream.listen(emitted.add);

      final chatSdk = _MockMeetingPlaceMatrixChatSDK();
      final repo = MockChatRepository();
      final logger = MockMeetingPlaceChatSDKLogger();

      when(() => chatSdk.chatRepository).thenReturn(repo);
      when(() => chatSdk.chatStream).thenReturn(stream);
      when(() => chatSdk.chatId).thenReturn('chat-1');
      when(() => chatSdk.did).thenReturn('did:test:self');
      when(
        () => chatSdk.serverEventIdToMessageId,
      ).thenReturn(<String, String>{});
      when(() => chatSdk.logger).thenReturn(logger);

      final router = IncomingRoomEventRouter(chatSDK: chatSdk);
      final startedAt = DateTime.utc(2026, 1, 1, 12);
      final endedAt = DateTime.utc(2026, 1, 1, 12, 5);

      await router.route(
        MatrixRoomEvent(
          id: 'evt-outcome-1',
          type: MpxCallEventType.callOutcome,
          senderDid: 'did:test:alice',
          roomId: '!room:server',
          content: {
            MatrixEventField.callOutcome: CallOutcomeRecord(
              callId: 'room123@1',
              outcome: CallOutcome.ended,
              answered: true,
              startedAt: startedAt,
            ).toMap(),
          },
          timestamp: endedAt,
        ),
      );

      expect(emitted, hasLength(1));
      expect(emitted.single.event, isA<CallOutcomeChatEvent>());
      final event = emitted.single.event as CallOutcomeChatEvent;
      expect(event.callId, 'room123@1');
      expect(event.outcome, CallOutcome.ended.name);
      expect(event.startedAt!.isAtSameMomentAs(startedAt), isTrue);
      expect(event.endedAt, endedAt);
    });
  });
}
