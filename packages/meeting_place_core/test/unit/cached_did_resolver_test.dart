import 'package:meeting_place_core/meeting_place_core.dart';
import 'package:meeting_place_core/src/utils/cached_did_resolver.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ssi/ssi.dart';
import 'package:test/test.dart';

class _MockDidResolver extends Mock implements DidResolver {}

class _MockLogger extends Mock implements MeetingPlaceCoreSDKLogger {}

class _MockDidDocument extends Mock implements DidDocument {}

DidDocument _docWithId(String id) {
  final doc = _MockDidDocument();
  when(() => doc.id).thenReturn(id);
  return doc;
}

void main() {
  const victimDid = 'did:web:victim.example';
  const attackerDid = 'did:web:attacker.example';

  late _MockDidResolver inner;
  late CachedDidResolver resolver;

  setUp(() {
    CachedDidResolver.clearCache();
    inner = _MockDidResolver();
    resolver = CachedDidResolver(logger: _MockLogger(), innerResolver: inner);
  });

  tearDown(CachedDidResolver.clearCache);

  test('caches documents under the requested DID', () async {
    final victimDoc = _docWithId(victimDid);
    when(() => inner.resolveDid(victimDid)).thenAnswer((_) async => victimDoc);

    expect(await resolver.resolveDid(victimDid), same(victimDoc));
    expect(await resolver.resolveDid(victimDid), same(victimDoc));

    verify(() => inner.resolveDid(victimDid)).called(1);
  });

  test('accepts a did:web document whose id names the same URL, and caches '
      'it under the requested DID', () async {
    const shortDid = 'did:web:mediator.example';
    const wellKnownDid = 'did:web:mediator.example:.well-known';
    final doc = _docWithId(wellKnownDid);
    final wellKnownDoc = _docWithId(wellKnownDid);
    when(() => inner.resolveDid(shortDid)).thenAnswer((_) async => doc);
    when(
      () => inner.resolveDid(wellKnownDid),
    ).thenAnswer((_) async => wellKnownDoc);

    expect(await resolver.resolveDid(shortDid), same(doc));
    expect(await resolver.resolveDid(shortDid), same(doc));
    verify(() => inner.resolveDid(shortDid)).called(1);

    // Not cached under the id the document declares.
    expect(await resolver.resolveDid(wellKnownDid), same(wellKnownDoc));
    verify(() => inner.resolveDid(wellKnownDid)).called(1);
  });

  group('with the default resolver', () {
    late CachedDidResolver defaultResolver;
    late PublicKey firstKey;
    late PublicKey secondKey;

    setUp(() async {
      defaultResolver = CachedDidResolver(logger: _MockLogger());
      final wallet = PersistentWallet(InMemoryKeyStore());
      firstKey = (await wallet.generateKey(keyId: 'key-1')).publicKey;
      secondKey = (await wallet.generateKey(keyId: 'key-2')).publicKey;
    });

    Future<void> expectResolvedAndCached(String did) async {
      final document = await defaultResolver.resolveDid(did);
      expect(document.id, did);
      // did:key and did:peer documents are built fresh on every resolution,
      // so getting the same instance back shows the cache served it.
      expect(await defaultResolver.resolveDid(did), same(document));
    }

    test('resolves and caches a did:key', () async {
      final did = DidKey.getDid(firstKey);
      expect(did, startsWith('did:key:'));
      await expectResolvedAndCached(did);
    });

    test('resolves and caches a did:peer:0', () async {
      final did = DidPeer.getDid(verificationMethods: [firstKey]);
      expect(did, startsWith('did:peer:0'));
      await expectResolvedAndCached(did);
    });

    test('resolves and caches a did:peer:2 with a service', () async {
      final did = DidPeer.getDid(
        verificationMethods: [firstKey, secondKey],
        relationships: {
          VerificationRelationship.authentication: [0],
          VerificationRelationship.keyAgreement: [1],
        },
        serviceEndpoints: [
          ServiceEndpoint(
            id: '#service',
            type: const StringServiceType('DIDCommMessaging'),
            serviceEndpoint: const StringEndpoint(
              'https://mediator.example/didcomm',
            ),
          ),
        ],
      );
      expect(did, startsWith('did:peer:2'));
      await expectResolvedAndCached(did);
    });
  });

  group('namesSameDocument', () {
    bool same(String requested, String declared) =>
        CachedDidResolver.namesSameDocument(
          requestedDid: requested,
          declaredId: declared,
        );

    test('treats a lone :.well-known path as the bare host', () {
      expect(same('did:web:a.example', 'did:web:a.example:.well-known'), true);
      expect(same('did:web:a.example:.well-known', 'did:web:a.example'), true);
    });

    test('compares the host case-insensitively', () {
      expect(same('did:web:A.Example', 'did:web:a.example'), true);
      expect(
        same('did:web:a.example%3A8443', 'did:web:a.example%3a8443'),
        true,
      );
    });

    test('rejects a different host or path', () {
      expect(same('did:web:a.example', 'did:web:b.example'), false);
      expect(same('did:web:a.example:x', 'did:web:a.example:y'), false);
      expect(same('did:web:a.example:x', 'did:web:a.example:X'), false);
      expect(
        same('did:web:a.example:x:.well-known', 'did:web:a.example:x'),
        false,
      );
    });

    test('requires an exact match for other DID methods', () {
      expect(
        same('did:webvh:scid:a.example', 'did:webvh:scid:A.example'),
        false,
      );
      expect(same('did:key:z6Mk1', 'did:key:z6Mk1'), true);
    });
  });

  test('rejects a document whose id differs from the requested DID', () async {
    when(
      () => inner.resolveDid(attackerDid),
    ).thenAnswer((_) async => _docWithId(victimDid));

    await expectLater(
      resolver.resolveDid(attackerDid),
      throwsA(
        isA<SsiException>().having(
          (e) => e.code,
          'code',
          SsiExceptionType.invalidDidDocument.code,
        ),
      ),
    );
  });

  test(
    'a mismatched document cannot poison the cache for another DID',
    () async {
      final forgedDoc = _docWithId(victimDid);
      final genuineDoc = _docWithId(victimDid);
      when(
        () => inner.resolveDid(attackerDid),
      ).thenAnswer((_) async => forgedDoc);
      when(
        () => inner.resolveDid(victimDid),
      ).thenAnswer((_) async => genuineDoc);

      await expectLater(
        resolver.resolveDid(attackerDid),
        throwsA(isA<SsiException>()),
      );

      expect(await resolver.resolveDid(victimDid), same(genuineDoc));
      verify(() => inner.resolveDid(victimDid)).called(1);
    },
  );

  test(
    'serves a cached document until the TTL passes, then fetches again',
    () async {
      var clock = DateTime.utc(2026, 1, 1);
      CachedDidResolver.now = () => clock;
      final first = _docWithId(victimDid);
      final second = _docWithId(victimDid);
      final answers = [first, second];
      when(
        () => inner.resolveDid(victimDid),
      ).thenAnswer((_) async => answers.removeAt(0));

      expect(await resolver.resolveDid(victimDid), same(first));

      clock = clock.add(CachedDidResolver.cacheTtl);
      expect(await resolver.resolveDid(victimDid), same(first));
      verify(() => inner.resolveDid(victimDid)).called(1);

      clock = clock.add(const Duration(seconds: 1));
      expect(await resolver.resolveDid(victimDid), same(second));
      verify(() => inner.resolveDid(victimDid)).called(1);
    },
  );

  test('evicts the oldest entry once maxCacheEntries is reached', () async {
    String didFor(int index) => 'did:web:host-$index.example';
    when(() => inner.resolveDid(any())).thenAnswer(
      (invocation) async =>
          _docWithId(invocation.positionalArguments.single as String),
    );

    for (var index = 0; index < CachedDidResolver.maxCacheEntries; index++) {
      await resolver.resolveDid(didFor(index));
    }
    clearInteractions(inner);

    // Still cached: no fetch.
    await resolver.resolveDid(didFor(0));
    verifyNever(() => inner.resolveDid(any()));

    // One more entry pushes out the oldest one. Reads do not refresh an
    // entry's position, so entry 0 goes even though it was just read.
    await resolver.resolveDid(didFor(CachedDidResolver.maxCacheEntries));
    clearInteractions(inner);

    await resolver.resolveDid(didFor(1));
    verifyNever(() => inner.resolveDid(any()));

    await resolver.resolveDid(didFor(0));
    verify(() => inner.resolveDid(didFor(0))).called(1);
  });
}
