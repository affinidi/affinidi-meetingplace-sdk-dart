import 'dart:async';
import 'dart:convert';

import 'package:affinidi_tdk_vdip/affinidi_tdk_vdip.dart';
import 'package:meeting_place_core/meeting_place_core.dart';
import 'package:meeting_place_credentials/meeting_place_credentials.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ssi/ssi.dart';
import 'package:test/test.dart';

import '../fixtures/r_card_fixture.dart';
import '../fixtures/vrc_fixture.dart';
import '../utils/mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(
      RCard(
        subjectDid: 'did:key:fallback',
        vcBlob: '{}',
        issuerDid: 'did:key:issuer',
        version: 1,
        issuanceDate: DateTime.utc(2024, 1, 1),
        receivedAt: DateTime.utc(2024, 1, 1),
      ),
    );
    registerFallbackValue(MockChannel());
    registerFallbackValue(FakeVcDataModelV2());
    registerFallbackValue(
      Vrc(
        id: 'stored-vrc-fallback',
        vcBlob: '{}',
        referenceId: 'channel-fallback',
        holderDid: 'did:key:holder',
        issuerDid: 'did:key:issuer',
        issuedAt: DateTime.utc(2024, 1, 1),
      ),
    );
    registerFallbackValue(FakeVdipIssuedCredentialBody());
  });

  group('MeetingPlaceCredentialsSDK', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late MeetingPlaceCredentialsSDK sdk;

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      when(() => mockRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockRepo.getBySubjectDid(any())).thenAnswer((_) async => null);
      when(() => mockRepo.updateNotes(any(), any())).thenAnswer((_) async {});
      when(() => mockRepo.deleteBySubjectDid(any())).thenAnswer((_) async {});
      sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test(
      'receivedRCards returns the same stream instance on repeated access',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRepo,
          vrcRepository: mockVrcRepo,
        );
        expect(sdk.receivedRCards, same(sdk.receivedRCards));
        await sdk.dispose();
      },
    );

    test('dispose() completes without error', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      await expectLater(sdk.dispose(), completes);
    });

    test('dispose() is idempotent'
        ' — does not throw on second call', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      await sdk.dispose();
    });

    test('watchReceivedRCards delegates to repository', () async {
      final expected = [
        RCard(
          subjectDid: 'did:key:peer',
          vcBlob: '{}',
          issuerDid: 'did:key:issuer',
          version: 1,
          issuanceDate: DateTime.utc(2024, 1, 1),
          receivedAt: DateTime.utc(2024, 1, 2),
        ),
      ];
      when(() => mockRepo.watchAll()).thenAnswer((_) => Stream.value(expected));

      await expectLater(sdk.watchReceivedRCards(), emits(expected));
    });

    test('list/get/update/delete delegate to repository', () async {
      final stored = RCard(
        subjectDid: 'did:key:peer',
        vcBlob: '{}',
        issuerDid: 'did:key:issuer',
        version: 1,
        issuanceDate: DateTime.utc(2024, 1, 1),
        receivedAt: DateTime.utc(2024, 1, 2),
      );
      when(() => mockRepo.listAll()).thenAnswer((_) async => [stored]);
      when(
        () => mockRepo.getBySubjectDid('did:key:peer'),
      ).thenAnswer((_) async => stored);

      expect(await sdk.listReceivedRCards(), [stored]);
      expect(await sdk.findReceivedRCardBySubjectDid('did:key:peer'), stored);

      await sdk.updateReceivedRCardNotes('did:key:peer', 'hello');
      await sdk.deleteReceivedRCard('did:key:peer');

      verify(() => mockRepo.updateNotes('did:key:peer', 'hello')).called(1);
      verify(() => mockRepo.deleteBySubjectDid('did:key:peer')).called(1);
    });
  });

  group('MeetingPlaceCredentialsSDK R-Card stream wiring', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late String issuerDid;
    late List<Attachment> signedAttachments;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      final didManager = DidKeyManager(
        wallet: wallet,
        store: InMemoryDidStore(),
      );
      final keyPair = await wallet.generateKey();
      await didManager.addVerificationMethod(keyPair.id);
      final didDoc = await didManager.getDidDocument();
      issuerDid = didDoc.id;

      final vc = await CredentialBuilder.buildRCard(
        issuerDid: issuerDid,
        subjectDid: issuerDid,
        subject: const RCardSubject(firstName: 'Alice'),
        issuerDidManager: didManager,
      );
      signedAttachments = RCardDIDCommAttachmentBuilder.fromVcJson(vc.toJson());
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      when(() => mockRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockRepo.getBySubjectDid(any())).thenAnswer((_) async => null);
      when(() => mockRepo.updateNotes(any(), any())).thenAnswer((_) async {});
      when(() => mockRepo.deleteBySubjectDid(any())).thenAnswer((_) async {});
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test('emits and persists a valid signed attachment R-Card', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();
      when(() => channel.otherPartyPermanentChannelDid).thenReturn(issuerDid);

      final emitted = <RCard>[];
      final sub = sdk.receivedRCards.listen(emitted.add);

      channelAttachmentsCtrl.add(
        ChannelAttachmentEvent(
          channel: channel,
          attachments: signedAttachments,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(emitted, hasLength(1));
      expect(emitted.first.issuerDid, issuerDid);
      verify(() => mockRepo.upsert(any())).called(1);

      await sub.cancel();
      await sdk.dispose();
    });

    test('ignores unrelated attachments', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();

      final emitted = <RCard>[];
      final sub = sdk.receivedRCards.listen(emitted.add);

      channelAttachmentsCtrl.add(
        ChannelAttachmentEvent(
          channel: channel,
          attachments: [
            makeAttachment(format: 'unknown_plugin', dataJson: '{}'),
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(emitted, isEmpty);
      verifyNever(() => mockRepo.upsert(any()));

      await sub.cancel();
      await sdk.dispose();
    });

    test('empty attachment list does not emit', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();

      final emitted = <RCard>[];
      final sub = sdk.receivedRCards.listen(emitted.add);

      channelAttachmentsCtrl.add(
        ChannelAttachmentEvent(channel: channel, attachments: []),
      );

      await Future<void>.delayed(Duration.zero);

      expect(emitted, isEmpty);
      await sub.cancel();
      await sdk.dispose();
    });

    test('invalid R-Card attachment emits a stream error', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();
      when(
        () => channel.otherPartyPermanentChannelDid,
      ).thenReturn('did:example:other');

      final emitted = <RCard>[];
      final errors = <Object>[];
      final sub = sdk.receivedRCards.listen(emitted.add, onError: errors.add);

      channelAttachmentsCtrl.add(
        ChannelAttachmentEvent(
          channel: channel,
          attachments: [rCardAttachment()],
        ),
      );

      await Future<void>.delayed(Duration.zero);

      expect(emitted, isEmpty);
      expect(errors, hasLength(1));
      expect(errors.first, isA<FormatException>());
      await sub.cancel();
      await sdk.dispose();
    });

    test('rCardRejections surfaces rejections from the channel path', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();
      when(
        () => channel.otherPartyPermanentChannelDid,
      ).thenReturn('did:example:other');

      final rejections = <RCardRejection>[];
      final sub = sdk.rCardRejections.listen(rejections.add);

      channelAttachmentsCtrl.add(
        ChannelAttachmentEvent(
          channel: channel,
          attachments: [rCardAttachment()],
        ),
      );

      await Future<void>.delayed(Duration.zero);

      expect(rejections, hasLength(1));
      expect(rejections.first.source, RCardRejectionSource.channel);
      await sub.cancel();
      await sdk.dispose();
    });

    test('rCardRejections surfaces rejections from the VDIP path', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );

      final rejections = <RCardRejection>[];
      final sub = sdk.rCardRejections.listen(rejections.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-rejected-1',
          type: VdipIssuedCredentialMessage.messageType,
          // No `from` — the credential must still be R-Card-shaped so
          // CredentialsVdipStreamManager routes it to the R-Card path at
          // all, even though it's rejected before ever being parsed there.
          body: {
            'credential': rCardVcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );

      await Future<void>.delayed(Duration.zero);

      expect(rejections, hasLength(1));
      expect(rejections.first.reason, RCardRejectionReason.missingSender);
      expect(rejections.first.source, RCardRejectionSource.vdip);
      await sub.cancel();
      await sdk.dispose();
    });
  });

  group('MeetingPlaceCredentialsSDK VRC streams', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late String signedVrcBlob;
    late String issuerDid;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      final issuerManager = DidKeyManager(
        wallet: wallet,
        store: InMemoryDidStore(),
      );
      final keyPair = await wallet.generateKey();
      await issuerManager.addVerificationMethod(keyPair.id);
      final didDoc = await issuerManager.getDidDocument();
      issuerDid = didDoc.id;

      final signed = await CredentialBuilder.buildVrc(
        issuerDid: issuerDid,
        subject: VrcCredentialSubject(
          from: VrcParty(did: issuerDid, name: 'Alice'),
          to: const VrcParty(did: 'did:key:peer', name: 'Bob'),
        ),
        issuerDidManager: issuerManager,
      );
      signedVrcBlob = jsonEncode(signed.toJson());
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      when(() => mockRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockRepo.getBySubjectDid(any())).thenAnswer((_) async => null);
      when(() => mockRepo.updateNotes(any(), any())).thenAnswer((_) async {});
      when(() => mockRepo.deleteBySubjectDid(any())).thenAnswer((_) async {});
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
      ).thenAnswer((_) async => null);
      // The VRC fixture is issued to did:key:peer, which is the local DID.
      when(
        () => mockCoreSDK.getDidManager('did:key:peer'),
      ).thenAnswer((_) async => MockDidManager());
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test('drops a VRC whose holder is not a local DID', () async {
      when(() => mockCoreSDK.getDidManager('did:key:peer')).thenThrow(
        MeetingPlaceCoreSDKException(
          message: 'key pair not found',
          code: MeetingPlaceCoreSDKErrorCode.keyPairNotFoundError.value,
          innerException: Exception('key pair not found'),
        ),
      );
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcIssuance>[];
      final sub = sdk.receivedVrcs.listen(events.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-forwarded',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(events, isEmpty);
      expect(sdk.consumePendingVrc('did:key:sender'), isNull);

      await sub.cancel();
      await sdk.dispose();
    });

    test('surfaces a key-store failure instead of treating the holder as '
        'foreign', () async {
      final failure = Exception('key store unavailable');
      when(() => mockCoreSDK.getDidManager('did:key:peer')).thenThrow(failure);
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcIssuance>[];
      final errors = <Object>[];
      final sub = sdk.receivedVrcs.listen(events.add, onError: errors.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-key-store',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(events, isEmpty);
      expect(errors, hasLength(1));
      verifyNever(() => mockVrcRepo.upsert(any()));

      await sub.cancel();
      await sdk.dispose();
    });

    test('surfaces a core SDK error other than a missing key pair, only on '
        'the received VRC stream', () async {
      final failure = MeetingPlaceCoreSDKException(
        message: 'key store unavailable',
        code: 'key_store_unavailable',
        innerException: Exception('key store unavailable'),
      );
      when(() => mockCoreSDK.getDidManager('did:key:peer')).thenThrow(failure);
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final requestErrors = <Object>[];
      final requestSub = sdk.receivedVrcRequests.listen(
        (_) {},
        onError: requestErrors.add,
      );
      final receivedError = sdk.receivedVrcs.first;

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-core-error',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );

      await expectLater(receivedError, throwsA(same(failure)));
      expect(requestErrors, isEmpty);
      verifyNever(() => mockVrcRepo.upsert(any()));

      await requestSub.cancel();
      await sdk.dispose();
    });

    test('emits a typed VRC request and caches it by sender DID', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcRequest>[];
      final sub = sdk.receivedVrcRequests.listen(events.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-1',
          type: VdipRequestIssuanceMessage.messageType,
          from: 'did:key:sender',
          to: const ['did:key:recipient'],
          body: {
            'proposal_id': 'proposal-1',
            'credential_meta': {
              'data': {
                VrcConstants.requestMetadataKeyChannelId: 'channel-1',
                VrcConstants.requestMetadataKeyIdentityDid: 'did:key:peer',
                VrcConstants.requestMetadataKeyIdentityName: 'Bob',
              },
            },
          },
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      expect(events.single.senderDid, 'did:key:sender');
      expect(events.single.proposalId, 'proposal-1');
      expect(events.single.channelId, 'channel-1');
      expect(events.single.identityDid, 'did:key:peer');
      expect(sdk.consumePendingVrcRequest('did:key:sender'), events.single);
      expect(sdk.consumePendingVrcRequest('did:key:sender'), isNull);

      await sub.cancel();
      await sdk.dispose();
    });

    test('ignores VRC requests without sender DID', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcRequest>[];
      final sub = sdk.receivedVrcRequests.listen(events.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-2',
          type: VdipRequestIssuanceMessage.messageType,
          body: const {'proposal_id': 'proposal-2'},
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(events, isEmpty);
      expect(sdk.consumePendingVrcRequest('did:key:sender'), isNull);

      await sub.cancel();
      await sdk.dispose();
    });

    test('emits a parsed VRC and caches it by sender DID', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcIssuance>[];
      final sub = sdk.receivedVrcs.listen(events.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-3',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          to: const ['did:key:recipient'],
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(events, hasLength(1));
      expect(events.single.senderDid, 'did:key:sender');
      expect(events.single.vcBlob, signedVrcBlob);
      expect(sdk.consumePendingVrc('did:key:sender'), events.single);
      expect(sdk.consumePendingVrc('did:key:sender'), isNull);

      await sub.cancel();
      await sdk.dispose();
    });

    test('ignores invalid VRC payloads', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final events = <VrcIssuance>[];
      final sub = sdk.receivedVrcs.listen(events.add);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-4',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: const {
            'credential': '',
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(events, isEmpty);
      expect(sdk.consumePendingVrc('did:key:sender'), isNull);

      await sub.cancel();
      await sdk.dispose();
    });
  });

  group('MeetingPlaceCredentialsSDK VRC persistence', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRCardRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late String signedVrcBlob;
    late String issuerDid;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      final issuerManager = DidKeyManager(
        wallet: wallet,
        store: InMemoryDidStore(),
      );
      final keyPair = await wallet.generateKey();
      await issuerManager.addVerificationMethod(keyPair.id);
      final didDoc = await issuerManager.getDidDocument();
      issuerDid = didDoc.id;

      final signed = await CredentialBuilder.buildVrc(
        issuerDid: issuerDid,
        subject: VrcCredentialSubject(
          from: VrcParty(did: issuerDid, name: 'Alice'),
          to: const VrcParty(did: 'did:key:peer', name: 'Bob'),
        ),
        issuerDidManager: issuerManager,
      );
      signedVrcBlob = jsonEncode(signed.toJson());
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRCardRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();

      when(() => mockRCardRepo.upsert(any())).thenAnswer((_) async {});
      when(
        () => mockRCardRepo.watchAll(),
      ).thenAnswer((_) => const Stream.empty());
      when(() => mockRCardRepo.listAll()).thenAnswer((_) async => const []);
      when(
        () => mockRCardRepo.getBySubjectDid(any()),
      ).thenAnswer((_) async => null);
      when(
        () => mockRCardRepo.updateNotes(any(), any()),
      ).thenAnswer((_) async {});
      when(
        () => mockRCardRepo.deleteBySubjectDid(any()),
      ).thenAnswer((_) async {});

      when(() => mockVrcRepo.upsert(any())).thenAnswer((_) async {});
      when(
        () => mockVrcRepo.watchAll(),
      ).thenAnswer((_) => const Stream.empty());
      when(() => mockVrcRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockVrcRepo.getById(any())).thenAnswer((_) async => null);
      when(
        () => mockVrcRepo.listByHolderDid(any()),
      ).thenAnswer((_) async => const []);
      when(
        () => mockVrcRepo.countByHolderDid(any()),
      ).thenAnswer((_) async => 0);
      when(() => mockVrcRepo.deleteById(any())).thenAnswer((_) async {});
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
      ).thenAnswer((_) async => null);
      // The VRC fixture is issued to did:key:peer, which is the local DID.
      when(
        () => mockCoreSDK.getDidManager('did:key:peer'),
      ).thenAnswer((_) async => MockDidManager());
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test('storeVrc parses and persists a VRC', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );

      final vrc = await sdk.storeVrc(
        StoreVrcRequest(vcBlob: signedVrcBlob, referenceId: 'channel-1'),
      );

      expect(vrc, isNotNull);
      expect(vrc.referenceId, 'channel-1');
      verify(() => mockVrcRepo.upsert(any())).called(1);
    });

    test('storeVrc throws MeetingPlaceCredentialsSDKException '
        'for an invalid vcBlob', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );

      await expectLater(
        () => sdk.storeVrc(
          const StoreVrcRequest(vcBlob: 'not-a-vrc', referenceId: 'channel-1'),
        ),
        throwsA(isA<MeetingPlaceCredentialsSDKException>()),
      );
    });

    test('received VRC auto-persists when repository is configured', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();
      when(() => channel.id).thenReturn('channel-1');
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
      ).thenAnswer((_) async => channel);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-10',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      verify(() => mockVrcRepo.upsert(any())).called(greaterThanOrEqualTo(1));
      await sdk.dispose();
    });

    test('received VRC is stored under the sender DID', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );
      final channel = MockChannel();
      when(() => channel.id).thenReturn('channel-1');
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
      ).thenAnswer((_) async => channel);

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-ref',
          type: VdipIssuedCredentialMessage.messageType,
          from: 'did:key:sender',
          body: {
            'credential': signedVrcBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      final stored =
          verify(() => mockVrcRepo.upsert(captureAny())).captured.single as Vrc;
      expect(stored.referenceId, 'did:key:sender');
      await sdk.dispose();
    });

    test(
      'received VRC replaces the copy the app stored for the same sender',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );
        final appStored = await sdk.storeVrc(
          StoreVrcRequest(vcBlob: signedVrcBlob, referenceId: 'did:key:sender'),
        );
        when(
          () => mockVrcRepo.getById(appStored.id),
        ).thenAnswer((_) async => appStored);
        final channel = MockChannel();
        when(() => channel.id).thenReturn('channel-1');
        when(
          () =>
              mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
        ).thenAnswer((_) async => channel);

        vdipMessagesCtrl.add(
          PlainTextMessage(
            id: 'msg-same',
            type: VdipIssuedCredentialMessage.messageType,
            from: 'did:key:sender',
            body: {
              'credential': signedVrcBlob,
              'credential_format': CredentialsSDKConstants.w3cLdV1,
            },
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 100));

        verify(() => mockVrcRepo.upsert(any())).called(2);
        await sdk.dispose();
      },
    );

    test('storeVrc does not move a VRC stored for another reference', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );
      final storedVrc = (await sdk.parseVrc(
        vcBlob: signedVrcBlob,
      ))!.toVrc(referenceId: 'did:key:original');
      when(
        () => mockVrcRepo.getById(storedVrc.id),
      ).thenAnswer((_) async => storedVrc);
      final channel = MockChannel();
      when(() => channel.id).thenReturn('attacker-channel');
      when(
        () =>
            mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:attacker'),
      ).thenAnswer((_) async => channel);

      await expectLater(
        sdk.storeVrc(
          StoreVrcRequest(
            vcBlob: signedVrcBlob,
            referenceId: 'did:key:attacker',
          ),
        ),
        throwsA(
          isA<MeetingPlaceCredentialsSDKException>().having(
            (e) => e.code,
            'code',
            MeetingPlaceCredentialsSDKErrorCode.vrcStoredForAnotherReference,
          ),
        ),
      );
      verifyNever(() => mockVrcRepo.upsert(any()));
    });

    test('storeVrc replaces a VRC stored for the same reference', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRCardRepo,
        vrcRepository: mockVrcRepo,
      );
      final storedVrc = (await sdk.parseVrc(
        vcBlob: signedVrcBlob,
      ))!.toVrc(referenceId: 'did:key:sender');
      when(
        () => mockVrcRepo.getById(storedVrc.id),
      ).thenAnswer((_) async => storedVrc);

      await sdk.storeVrc(
        StoreVrcRequest(vcBlob: signedVrcBlob, referenceId: 'did:key:sender'),
      );

      verify(() => mockVrcRepo.upsert(any())).called(1);
    });

    test(
      'storeVrc replaces a VRC stored earlier under the channel id',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );
        final storedVrc = (await sdk.parseVrc(
          vcBlob: signedVrcBlob,
        ))!.toVrc(referenceId: 'channel-1');
        when(
          () => mockVrcRepo.getById(storedVrc.id),
        ).thenAnswer((_) async => storedVrc);
        final channel = MockChannel();
        when(() => channel.id).thenReturn('channel-1');
        when(
          () =>
              mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
        ).thenAnswer((_) async => channel);

        await sdk.storeVrc(
          StoreVrcRequest(vcBlob: signedVrcBlob, referenceId: 'did:key:sender'),
        );

        verify(() => mockVrcRepo.upsert(any())).called(1);
      },
    );

    test(
      'received VRC does not move a VRC stored for another channel',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );
        final storedVrc = (await sdk.parseVrc(
          vcBlob: signedVrcBlob,
        ))!.toVrc(referenceId: 'original-channel');
        when(
          () => mockVrcRepo.getById(storedVrc.id),
        ).thenAnswer((_) async => storedVrc);
        final channel = MockChannel();
        when(() => channel.id).thenReturn('attacker-channel');
        when(
          () =>
              mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
        ).thenAnswer((_) async => channel);

        vdipMessagesCtrl.add(
          PlainTextMessage(
            id: 'msg-replay',
            type: VdipIssuedCredentialMessage.messageType,
            from: 'did:key:sender',
            body: {
              'credential': signedVrcBlob,
              'credential_format': CredentialsSDKConstants.w3cLdV1,
            },
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 100));

        verifyNever(() => mockVrcRepo.upsert(any()));
        await sdk.dispose();
      },
    );

    test(
      'storeVrc under the legacy channel id keeps the stored DID reference',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );
        final storedVrc = (await sdk.parseVrc(
          vcBlob: signedVrcBlob,
        ))!.toVrc(referenceId: 'did:key:sender');
        when(
          () => mockVrcRepo.getById(storedVrc.id),
        ).thenAnswer((_) async => storedVrc);
        final channel = MockChannel();
        when(() => channel.id).thenReturn('channel-1');
        when(
          () =>
              mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
        ).thenAnswer((_) async => channel);

        final vrc = await sdk.storeVrc(
          StoreVrcRequest(vcBlob: signedVrcBlob, referenceId: 'channel-1'),
        );

        expect(vrc.referenceId, 'did:key:sender');
        final written =
            verify(() => mockVrcRepo.upsert(captureAny())).captured.single
                as Vrc;
        expect(written.referenceId, 'did:key:sender');
      },
    );

    test(
      'concurrent stores of the same VRC keep only the first reference',
      () async {
        // A repository whose read is slow enough that, without serialisation,
        // both stores would read "not stored" before either writes.
        final rows = <String, Vrc>{};
        when(() => mockVrcRepo.getById(any())).thenAnswer((invocation) async {
          final row = rows[invocation.positionalArguments.single as String];
          await Future<void>.delayed(const Duration(milliseconds: 300));
          return row;
        });
        when(() => mockVrcRepo.upsert(any())).thenAnswer((invocation) async {
          final vrc = invocation.positionalArguments.single as Vrc;
          rows[vrc.id] = vrc;
        });
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );

        final results = await Future.wait([
          sdk
              .storeVrc(
                StoreVrcRequest(
                  vcBlob: signedVrcBlob,
                  referenceId: 'did:key:a',
                ),
              )
              .then<Object>((vrc) => vrc, onError: (Object e) => e),
          sdk
              .storeVrc(
                StoreVrcRequest(
                  vcBlob: signedVrcBlob,
                  referenceId: 'did:key:b',
                ),
              )
              .then<Object>((vrc) => vrc, onError: (Object e) => e),
        ]);

        expect(results.whereType<Vrc>(), hasLength(1));
        expect(
          results.whereType<MeetingPlaceCredentialsSDKException>().single.code,
          MeetingPlaceCredentialsSDKErrorCode.vrcStoredForAnotherReference,
        );
        expect(rows.values.single.referenceId, 'did:key:a');
        verify(() => mockVrcRepo.upsert(any())).called(1);
      },
    );

    test(
      'concurrent deliveries of the same VRC on two channels keep the first',
      () async {
        final rows = <String, Vrc>{};
        when(() => mockVrcRepo.getById(any())).thenAnswer((invocation) async {
          final row = rows[invocation.positionalArguments.single as String];
          await Future<void>.delayed(const Duration(milliseconds: 300));
          return row;
        });
        when(() => mockVrcRepo.upsert(any())).thenAnswer((invocation) async {
          final vrc = invocation.positionalArguments.single as Vrc;
          rows[vrc.id] = vrc;
        });
        for (final sender in ['did:key:first', 'did:key:second']) {
          final channel = MockChannel();
          when(() => channel.id).thenReturn('channel-of-$sender');
          when(
            () => mockCoreSDK.findChannelByOtherPartyPermanentDid(sender),
          ).thenAnswer((_) async => channel);
        }
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );

        for (final sender in ['did:key:first', 'did:key:second']) {
          vdipMessagesCtrl.add(
            PlainTextMessage(
              id: 'msg-$sender',
              type: VdipIssuedCredentialMessage.messageType,
              from: sender,
              body: {
                'credential': signedVrcBlob,
                'credential_format': CredentialsSDKConstants.w3cLdV1,
              },
            ),
          );
        }
        await Future<void>.delayed(const Duration(milliseconds: 1500));

        expect(rows.values.single.referenceId, 'did:key:first');
        verify(() => mockVrcRepo.upsert(any())).called(1);
        await sdk.dispose();
      },
    );

    test(
      'logs instead of throwing when persisting a received VRC fails',
      () async {
        when(
          () => mockVrcRepo.getById(any()),
        ).thenThrow(Exception('repository unavailable'));
        final channel = MockChannel();
        when(() => channel.id).thenReturn('channel-1');
        when(
          () =>
              mockCoreSDK.findChannelByOtherPartyPermanentDid('did:key:sender'),
        ).thenAnswer((_) async => channel);
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRCardRepo,
          vrcRepository: mockVrcRepo,
        );

        vdipMessagesCtrl.add(
          PlainTextMessage(
            id: 'msg-repo-fail',
            type: VdipIssuedCredentialMessage.messageType,
            from: 'did:key:sender',
            body: {
              'credential': signedVrcBlob,
              'credential_format': CredentialsSDKConstants.w3cLdV1,
            },
          ),
        );
        // An unhandled async error would fail this test.
        await Future<void>.delayed(const Duration(milliseconds: 100));

        verifyNever(() => mockVrcRepo.upsert(any()));
        await sdk.dispose();
      },
    );
  });

  group('MeetingPlaceCredentialsSDK VRC protocol helpers', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockVdipClient mockVdipClient;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late MeetingPlaceCredentialsSDK sdk;
    late String peerVrcBlob;
    late DidKeyManager issuerManager;
    late String issuerDid;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      issuerManager = DidKeyManager(wallet: wallet, store: InMemoryDidStore());
      final keyPair = await wallet.generateKey();
      await issuerManager.addVerificationMethod(keyPair.id);
      final didDoc = await issuerManager.getDidDocument();
      issuerDid = didDoc.id;

      // A VRC issued by the remote peer to the local identity (issuerDid).
      final peerWallet = PersistentWallet(InMemoryKeyStore());
      final peerManager = DidKeyManager(
        wallet: peerWallet,
        store: InMemoryDidStore(),
      );
      final peerKeyPair = await peerWallet.generateKey();
      await peerManager.addVerificationMethod(peerKeyPair.id);
      final peerDid = (await peerManager.getDidDocument()).id;
      final peerSigned = await CredentialBuilder.buildVrc(
        issuerDid: peerDid,
        subject: VrcCredentialSubject(
          from: VrcParty(did: peerDid, name: 'Bob'),
          to: VrcParty(did: issuerDid, name: 'Alice'),
        ),
        issuerDidManager: peerManager,
      );
      peerVrcBlob = jsonEncode(peerSigned.toJson());
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockVdipClient = mockCoreSDK.vdip as MockVdipClient;
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      when(() => mockRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockRepo.getBySubjectDid(any())).thenAnswer((_) async => null);
      when(() => mockRepo.updateNotes(any(), any())).thenAnswer((_) async {});
      when(() => mockRepo.deleteBySubjectDid(any())).thenAnswer((_) async {});
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
      ).thenAnswer((_) async => null);
      sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test(
      'handleReceivedVrcRequest returns prompt when exchange not started',
      () async {
        final request = VrcRequest(
          senderDid: 'did:key:sender',
          credentialMetaData: const {
            VrcConstants.requestMetadataKeyIdentityDid: 'did:key:peer',
          },
        );

        final outcome = await sdk.handleReceivedVrcRequest(
          ReceivedVrcRequestParams(
            permanentChannelDid: 'channel-1',
            request: request,
            hasVrcExchangeInitiated: false,
            isConnectionInitiator: true,
          ),
        );

        expect(outcome, isA<VrcRequestProcessingResultPromptRequired>());
      },
    );

    test(
      'handleReceivedVrcRequest returns waiting for non-initiator',
      () async {
        final request = VrcRequest(
          senderDid: 'did:key:sender',
          credentialMetaData: const {
            VrcConstants.requestMetadataKeyIdentityDid: 'did:key:peer',
          },
        );

        final outcome = await sdk.handleReceivedVrcRequest(
          ReceivedVrcRequestParams(
            permanentChannelDid: 'channel-1',
            request: request,
            hasVrcExchangeInitiated: true,
            isConnectionInitiator: false,
          ),
        );

        expect(outcome, isA<VrcRequestProcessingResultWaiting>());
      },
    );

    test('returns null for R-Card without proof', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final result = await sdk.parseRCard(vcBlob: rCardVcBlob);
      expect(result, isNull);
      await sdk.dispose();
    });

    test(
      'handleReceivedVrc returns completed when request already received',
      () async {
        final outcome = await sdk.handleReceivedVrc(
          ReceivedVrcParams(
            permanentChannelDid: 'channel-1',
            vcBlob: peerVrcBlob,
            exchangeState: const VrcExchangeState(
              hasVrcExchangeInitiated: false,
              hasVrcRequestReceived: true,
              isConnectionInitiator: false,
            ),
          ),
        );

        expect(outcome, isA<VrcProcessingResultCompleted>());
      },
    );

    test('handleReceivedVrcRequest returns issued for simultaneous'
        ' request when initiator', () async {
      final sendChannel = MockChannel();
      when(() => sendChannel.id).thenReturn('channel-id');
      when(() => sendChannel.permanentChannelDid).thenReturn(issuerDid);
      when(
        () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
      ).thenAnswer((_) async => sendChannel);
      when(
        () => mockCoreSDK.getDidManager(issuerDid),
      ).thenAnswer((_) async => issuerManager);
      when(
        () => mockVdipClient.sendIssuedCredential(
          senderDid: any(named: 'senderDid'),
          recipientDid: any(named: 'recipientDid'),
          body: any(named: 'body'),
        ),
      ).thenAnswer((_) async {});

      final request = VrcRequest(
        senderDid: 'did:key:sender',
        credentialMetaData: {
          VrcConstants.requestMetadataKeyIdentityDid: 'did:key:peer',
          VrcConstants.requestMetadataKeyIdentityName: 'Bob',
        },
      );
      final outcome = await sdk.handleReceivedVrcRequest(
        ReceivedVrcRequestParams(
          permanentChannelDid: 'did:key:peer',
          request: request,
          hasVrcExchangeInitiated: true,
          isConnectionInitiator: true,
          issuerDid: issuerDid,
          issuerName: 'Alice',
        ),
      );

      expect(outcome, isA<VrcRequestProcessingResultIssued>());
    });

    test(
      'handleReceivedVrc returns reciprocated when initiator receives VRC',
      () async {
        final sendChannel = MockChannel();
        when(() => sendChannel.id).thenReturn('channel-id');
        when(() => sendChannel.permanentChannelDid).thenReturn(issuerDid);
        when(
          () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
        ).thenAnswer((_) async => sendChannel);
        when(
          () => mockCoreSDK.getDidManager(issuerDid),
        ).thenAnswer((_) async => issuerManager);
        when(
          () => mockVdipClient.sendIssuedCredential(
            senderDid: any(named: 'senderDid'),
            recipientDid: any(named: 'recipientDid'),
            body: any(named: 'body'),
          ),
        ).thenAnswer((_) async {});

        final outcome = await sdk.handleReceivedVrc(
          ReceivedVrcParams(
            permanentChannelDid: 'did:key:peer',
            vcBlob: peerVrcBlob,
            exchangeState: const VrcExchangeState(
              hasVrcExchangeInitiated: true,
              hasVrcRequestReceived: false,
              isConnectionInitiator: true,
            ),
            issuerDid: issuerDid,
            issuerName: 'Alice',
          ),
        );

        expect(outcome, isA<VrcProcessingResultReciprocated>());
      },
    );

    test(
      'handleReceivedVrcRequest returns sentVcBlob in result when issued',
      () async {
        final sendChannel = MockChannel();
        when(() => sendChannel.id).thenReturn('channel-id');
        when(() => sendChannel.permanentChannelDid).thenReturn(issuerDid);
        when(
          () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
        ).thenAnswer((_) async => sendChannel);
        when(
          () => mockCoreSDK.getDidManager(issuerDid),
        ).thenAnswer((_) async => issuerManager);
        when(
          () => mockVdipClient.sendIssuedCredential(
            senderDid: any(named: 'senderDid'),
            recipientDid: any(named: 'recipientDid'),
            body: any(named: 'body'),
          ),
        ).thenAnswer((_) async {});

        final outcome = await sdk.handleReceivedVrcRequest(
          ReceivedVrcRequestParams(
            permanentChannelDid: 'did:key:peer',
            request: VrcRequest(
              senderDid: 'did:key:sender',
              credentialMetaData: {
                VrcConstants.requestMetadataKeyIdentityDid: 'did:key:peer',
                VrcConstants.requestMetadataKeyIdentityName: 'Bob',
              },
            ),
            hasVrcExchangeInitiated: true,
            isConnectionInitiator: true,
            issuerDid: issuerDid,
            issuerName: 'Alice',
          ),
        );

        expect(outcome, isA<VrcRequestProcessingResultIssued>());
        expect(
          (outcome as VrcRequestProcessingResultIssued).sentVcBlob,
          isNotEmpty,
        );
      },
    );

    test(
      'handleReceivedVrc returns sentVcBlob in result when reciprocated',
      () async {
        final sendChannel = MockChannel();
        when(() => sendChannel.id).thenReturn('channel-id');
        when(() => sendChannel.permanentChannelDid).thenReturn(issuerDid);
        when(
          () => mockCoreSDK.findChannelByOtherPartyPermanentDid(any()),
        ).thenAnswer((_) async => sendChannel);
        when(
          () => mockCoreSDK.getDidManager(issuerDid),
        ).thenAnswer((_) async => issuerManager);
        when(
          () => mockVdipClient.sendIssuedCredential(
            senderDid: any(named: 'senderDid'),
            recipientDid: any(named: 'recipientDid'),
            body: any(named: 'body'),
          ),
        ).thenAnswer((_) async {});

        final outcome = await sdk.handleReceivedVrc(
          ReceivedVrcParams(
            permanentChannelDid: 'did:key:peer',
            vcBlob: peerVrcBlob,
            exchangeState: const VrcExchangeState(
              hasVrcExchangeInitiated: true,
              hasVrcRequestReceived: false,
              isConnectionInitiator: true,
            ),
            issuerDid: issuerDid,
            issuerName: 'Alice',
          ),
        );

        expect(outcome, isA<VrcProcessingResultReciprocated>());
        expect(
          (outcome as VrcProcessingResultReciprocated).sentVcBlob,
          isNotEmpty,
        );
      },
    );
  });

  group('MeetingPlaceCredentialsSDK.parseVrc', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test('returns null for empty string', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final result = await sdk.parseVrc(vcBlob: '');
      expect(result, isNull);
      await sdk.dispose();
    });

    test('returns null for non-VRC blob', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final result = await sdk.parseVrc(vcBlob: 'not-json');
      expect(result, isNull);
      await sdk.dispose();
    });

    test('returns null for VRC without proof', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      final result = await sdk.parseVrc(vcBlob: vrcBlobWithoutProof);
      expect(result, isNull);
      await sdk.dispose();
    });
  });

  group('MeetingPlaceCredentialsSDK.sendRCard', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockVdipClient mockVdip;
    late MockRCardRepository mockRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late DidKeyManager didManager;
    late String issuerDid;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      didManager = DidKeyManager(wallet: wallet, store: InMemoryDidStore());
      final keyPair = await wallet.generateKey();
      await didManager.addVerificationMethod(keyPair.id);
      final didDoc = await didManager.getDidDocument();
      issuerDid = didDoc.id;
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      mockCoreSDK = MockMeetingPlaceCoreSDK();
      mockVdip = MockVdipClient();
      when(
        () => mockVdip.incomingMessages,
      ).thenAnswer((_) => const Stream.empty());
      when(
        () => mockVdip.issueCredential(
          channel: any(named: 'channel'),
          credential: any(named: 'credential'),
        ),
      ).thenAnswer((_) async {});
      when(() => mockCoreSDK.vdip).thenReturn(mockVdip);
      when(
        () => mockCoreSDK.channelAttachments,
      ).thenAnswer((_) => channelAttachmentsCtrl.stream);
      when(() => mockCoreSDK.disposeVdipStream()).thenAnswer((_) async {});
      mockRepo = MockRCardRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
    });

    test('returns sent RCard and calls issueCredential', () async {
      final channel = MockChannel();
      when(() => channel.permanentChannelDid).thenReturn(issuerDid);

      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: stubbedMockVrcRepository(),
      );

      final rCard = await sdk.sendRCard(
        SendRCardRequest(
          channel: channel,
          subjectDid: 'did:key:recipient',
          card: const RCardSubject(firstName: 'Bob', lastName: 'Smith'),
          issuerDidManager: didManager,
        ),
      );

      expect(rCard, isA<RCard>());
      expect(rCard.subjectDid, 'did:key:recipient');
      expect(rCard.issuerDid, issuerDid);
      expect(() => jsonDecode(rCard.vcBlob), returnsNormally);
      final decoded = jsonDecode(rCard.vcBlob) as Map<String, dynamic>;
      expect(decoded['type'], contains('RelationshipCard'));
      verify(
        () => mockVdip.issueCredential(
          channel: any(named: 'channel'),
          credential: any(named: 'credential'),
        ),
      ).called(1);

      await sdk.dispose();
    });

    test('throws MeetingPlaceCredentialsSDKException when channel lacks'
        ' permanentChannelDid', () async {
      final channel = MockChannel();
      when(() => channel.permanentChannelDid).thenReturn(null);

      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: stubbedMockVrcRepository(),
      );

      await expectLater(
        sdk.sendRCard(
          SendRCardRequest(
            channel: channel,
            subjectDid: 'did:key:recipient',
            card: const RCardSubject(firstName: 'Bob'),
            issuerDidManager: didManager,
          ),
        ),
        throwsA(isA<MeetingPlaceCredentialsSDKException>()),
      );

      await sdk.dispose();
    });
  });

  group('MeetingPlaceCredentialsSDK CRUD delegation', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;

    final stubCard = RCard(
      subjectDid: 'did:example:subject',
      vcBlob: '{}',
      issuerDid: 'did:example:issuer',
      version: 1,
      issuanceDate: DateTime.utc(2026),
      receivedAt: DateTime.utc(2026),
    );

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    MeetingPlaceCredentialsSDK buildSdk() => MeetingPlaceCredentialsSDK(
      coreSDK: mockCoreSDK,
      rCardRepository: mockRepo,
      vrcRepository: stubbedMockVrcRepository(),
    );

    test('watchReceivedRCards delegates to repository.watchAll', () async {
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      final sdk = buildSdk();

      sdk.watchReceivedRCards();
      verify(() => mockRepo.watchAll()).called(1);

      await sdk.dispose();
    });

    test('listReceivedRCards delegates to repository.listAll', () async {
      when(() => mockRepo.listAll()).thenAnswer((_) async => [stubCard]);
      final sdk = buildSdk();

      final result = await sdk.listReceivedRCards();
      expect(result, equals([stubCard]));

      await sdk.dispose();
    });

    test('findReceivedRCardBySubjectDid delegates to repository', () async {
      when(
        () => mockRepo.getBySubjectDid(stubCard.subjectDid),
      ).thenAnswer((_) async => stubCard);
      final sdk = buildSdk();

      final result = await sdk.findReceivedRCardBySubjectDid(
        stubCard.subjectDid,
      );
      expect(result, equals(stubCard));

      await sdk.dispose();
    });

    test('updateReceivedRCardNotes delegates to repository', () async {
      when(
        () => mockRepo.updateNotes(stubCard.subjectDid, 'note'),
      ).thenAnswer((_) async {});
      final sdk = buildSdk();

      await sdk.updateReceivedRCardNotes(stubCard.subjectDid, 'note');
      verify(() => mockRepo.updateNotes(stubCard.subjectDid, 'note')).called(1);

      await sdk.dispose();
    });

    test('deleteReceivedRCard delegates to repository', () async {
      when(
        () => mockRepo.deleteBySubjectDid(stubCard.subjectDid),
      ).thenAnswer((_) async {});
      final sdk = buildSdk();

      await sdk.deleteReceivedRCard(stubCard.subjectDid);
      verify(() => mockRepo.deleteBySubjectDid(stubCard.subjectDid)).called(1);

      await sdk.dispose();
    });

    test('listReceivedRCards wraps a raw repository error as '
        'MeetingPlaceCredentialsSDKException with the generic code', () async {
      final repositoryError = Exception('database unavailable');
      when(() => mockRepo.listAll()).thenThrow(repositoryError);
      final sdk = buildSdk();

      await expectLater(
        sdk.listReceivedRCards(),
        throwsA(
          isA<MeetingPlaceCredentialsSDKException>()
              .having(
                (e) => e.code,
                'code',
                MeetingPlaceCredentialsSDKErrorCode.generic,
              )
              .having(
                (e) => e.innerException,
                'innerException',
                repositoryError,
              ),
        ),
      );

      await sdk.dispose();
    });

    test('watchReceivedRCards wraps a raw repository stream error as '
        'MeetingPlaceCredentialsSDKException with the generic code', () async {
      final repositoryError = Exception('database unavailable');
      when(
        () => mockRepo.watchAll(),
      ).thenAnswer((_) => Stream<List<RCard>>.error(repositoryError));
      final sdk = buildSdk();

      await expectLater(
        sdk.watchReceivedRCards(),
        emitsError(
          isA<MeetingPlaceCredentialsSDKException>()
              .having(
                (e) => e.code,
                'code',
                MeetingPlaceCredentialsSDKErrorCode.generic,
              )
              .having(
                (e) => e.innerException,
                'innerException',
                repositoryError,
              ),
        ),
      );

      await sdk.dispose();
    });

    test('watchVrcs wraps a raw repository stream error as '
        'MeetingPlaceCredentialsSDKException with the generic code', () async {
      final repositoryError = Exception('database unavailable');
      final vrcRepo = stubbedMockVrcRepository();
      when(
        vrcRepo.watchAll,
      ).thenAnswer((_) => Stream<List<Vrc>>.error(repositoryError));
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: vrcRepo,
      );

      await expectLater(
        sdk.watchVrcs(),
        emitsError(
          isA<MeetingPlaceCredentialsSDKException>()
              .having(
                (e) => e.code,
                'code',
                MeetingPlaceCredentialsSDKErrorCode.generic,
              )
              .having(
                (e) => e.innerException,
                'innerException',
                repositoryError,
              ),
        ),
      );

      await sdk.dispose();
    });
  });

  group('MeetingPlaceCredentialsSDK R-Card VDIP pending cache', () {
    late MockMeetingPlaceCoreSDK mockCoreSDK;
    late MockRCardRepository mockRepo;
    late MockVrcRepository mockVrcRepo;
    late StreamController<ChannelAttachmentEvent> channelAttachmentsCtrl;
    late StreamController<PlainTextMessage> vdipMessagesCtrl;
    late String issuerDid;
    late String signedRCardBlob;

    setUpAll(() async {
      final wallet = PersistentWallet(InMemoryKeyStore());
      final didManager = DidKeyManager(
        wallet: wallet,
        store: InMemoryDidStore(),
      );
      final keyPair = await wallet.generateKey();
      await didManager.addVerificationMethod(keyPair.id);
      final didDoc = await didManager.getDidDocument();
      issuerDid = didDoc.id;

      final vc = await CredentialBuilder.buildRCard(
        issuerDid: issuerDid,
        subjectDid: issuerDid,
        subject: const RCardSubject(firstName: 'Alice'),
        issuerDidManager: didManager,
      );
      signedRCardBlob = jsonEncode(vc.toJson());
    });

    setUp(() {
      channelAttachmentsCtrl =
          StreamController<ChannelAttachmentEvent>.broadcast();
      vdipMessagesCtrl = StreamController<PlainTextMessage>.broadcast();
      mockCoreSDK = mockCoreSDKWithStreams(
        channelAttachmentsCtrl,
        vdipMessagesCtrl,
      );
      mockRepo = MockRCardRepository();
      mockVrcRepo = MockVrcRepository();
      when(() => mockRepo.upsert(any())).thenAnswer((_) async {});
      when(() => mockRepo.watchAll()).thenAnswer((_) => const Stream.empty());
      when(() => mockRepo.listAll()).thenAnswer((_) async => const []);
      when(() => mockRepo.getBySubjectDid(any())).thenAnswer((_) async => null);
      when(() => mockRepo.updateNotes(any(), any())).thenAnswer((_) async {});
      when(() => mockRepo.deleteBySubjectDid(any())).thenAnswer((_) async {});
    });

    tearDown(() async {
      await channelAttachmentsCtrl.close();
      await vdipMessagesCtrl.close();
    });

    test(
      'consumePendingRCard returns and removes the cached R-Card by sender',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRepo,
          vrcRepository: mockVrcRepo,
        );
        final events = <RCard>[];
        final sub = sdk.receivedRCards.listen(events.add);

        vdipMessagesCtrl.add(
          PlainTextMessage(
            id: 'msg-rcard-1',
            type: VdipIssuedCredentialMessage.messageType,
            from: issuerDid,
            to: const ['did:key:recipient'],
            body: {
              'credential': signedRCardBlob,
              'credential_format': CredentialsSDKConstants.w3cLdV1,
            },
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 100));

        expect(events, hasLength(1));
        expect(events.first.issuerDid, issuerDid);
        expect(sdk.consumePendingRCard(issuerDid), events.first);
        expect(sdk.consumePendingRCard(issuerDid), isNull);

        await sub.cancel();
        await sdk.dispose();
      },
    );

    test(
      'consumePendingRCard returns null when no VDIP R-Card arrived',
      () async {
        final sdk = MeetingPlaceCredentialsSDK(
          coreSDK: mockCoreSDK,
          rCardRepository: mockRepo,
          vrcRepository: mockVrcRepo,
        );

        expect(sdk.consumePendingRCard(issuerDid), isNull);

        await sdk.dispose();
      },
    );

    test('consumePendingRCard returns cached R-Card when no stream listener '
        'was attached at dispatch time', () async {
      final sdk = MeetingPlaceCredentialsSDK(
        coreSDK: mockCoreSDK,
        rCardRepository: mockRepo,
        vrcRepository: mockVrcRepo,
      );
      // No listener on sdk.receivedRCards — simulates chat not yet open.

      vdipMessagesCtrl.add(
        PlainTextMessage(
          id: 'msg-rcard-2',
          type: VdipIssuedCredentialMessage.messageType,
          from: issuerDid,
          to: const ['did:key:recipient'],
          body: {
            'credential': signedRCardBlob,
            'credential_format': CredentialsSDKConstants.w3cLdV1,
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      final cached = sdk.consumePendingRCard(issuerDid);
      expect(cached, isNotNull);
      expect(cached!.issuerDid, issuerDid);

      await sdk.dispose();
    });
  });
}
