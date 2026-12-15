import 'dart:convert';

import 'package:meeting_place_credentials/meeting_place_credentials.dart';
import 'package:ssi/ssi.dart';
import 'package:test/test.dart';

import '../fixtures/vrc_fixture.dart';

void main() {
  late VrcParser parser;

  setUp(() {
    parser = VrcParser();
  });

  group('VrcParser', () {
    test('returns null for empty string', () async {
      final result = await parser.parse(vcBlob: '');
      expect(result, isNull);
    });

    test('returns null for invalid JSON', () async {
      final result = await parser.parse(vcBlob: 'not-json');
      expect(result, isNull);
    });

    test('returns null for VC missing RelationshipCredential type', () async {
      final result = await parser.parse(vcBlob: vrcBlobMissingType);
      expect(result, isNull);
    });

    test('returns null for VRC blob without proof', () async {
      final result = await parser.parse(vcBlob: vrcBlobWithoutProof);
      expect(result, isNull);
    });

    test('returns null for VRC blob without id', () async {
      final result = await parser.parse(vcBlob: vrcBlobWithoutId);
      expect(result, isNull);
    });

    group('happy path', () {
      late DidKeyManager issuerManager;
      late String issuerDid;

      setUpAll(() async {
        final wallet = PersistentWallet(InMemoryKeyStore());
        issuerManager = DidKeyManager(
          wallet: wallet,
          store: InMemoryDidStore(),
        );
        final keyPair = await wallet.generateKey();
        await issuerManager.addVerificationMethod(keyPair.id);
        final didDoc = await issuerManager.getDidDocument();
        issuerDid = didDoc.id;
      });

      test(
        'returns ParsedVerifiableCredential for a valid signed VRC',
        () async {
          const counterpartDid = 'did:key:z6MkTestCounterpart';
          final subject = VrcCredentialSubject(
            from: VrcParty(did: issuerDid, name: 'Alice'),
            to: const VrcParty(did: counterpartDid, name: 'Bob'),
          );
          final signed = await CredentialBuilder.buildVrc(
            issuerDid: issuerDid,
            subject: subject,
            issuerDidManager: issuerManager,
          );
          final vcBlob = jsonEncode(signed.toJson());

          final result = await parser.parse(vcBlob: vcBlob);

          expect(result, isNotNull);
        },
      );

      test(
        'returns null when the signer is not the subject from party',
        () async {
          // Signed with the issuer's own key, but claims a different party
          // issued it.
          final signed = await CredentialBuilder.buildVrc(
            issuerDid: issuerDid,
            subject: const VrcCredentialSubject(
              from: VrcParty(did: 'did:key:z6MkSomeoneElse', name: 'Mallory'),
              to: VrcParty(did: 'did:key:z6MkTestCounterpart', name: 'Bob'),
            ),
            issuerDidManager: issuerManager,
          );

          final result = await parser.parse(
            vcBlob: jsonEncode(signed.toJson()),
          );

          expect(result, isNull);
        },
      );

      test('returns null when from and to are the same party', () async {
        final signed = await CredentialBuilder.buildVrc(
          issuerDid: issuerDid,
          subject: VrcCredentialSubject(
            from: VrcParty(did: issuerDid, name: 'Alice'),
            to: VrcParty(did: issuerDid, name: 'Alice'),
          ),
          issuerDidManager: issuerManager,
        );

        final result = await parser.parse(vcBlob: jsonEncode(signed.toJson()));

        expect(result, isNull);
      });
    });
  });
}
