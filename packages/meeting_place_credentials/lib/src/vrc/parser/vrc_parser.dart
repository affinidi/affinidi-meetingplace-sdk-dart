import 'dart:convert';

import 'package:meeting_place_core/meeting_place_core.dart';
import 'package:ssi/ssi.dart';

import '../../shared/credential_sdk_constants.dart';
import '../model/vrc_constants.dart';
import '../model/vrc_credential_subject.dart';

/// Parses and verifies Verifiable Relationship Credential (VRC) blobs.
class VrcParser {
  /// Creates a [VrcParser], optionally injecting a [logger].
  VrcParser({MeetingPlaceCoreSDKLogger? logger})
    : _logger =
          logger ?? DefaultMeetingPlaceCoreSDKLogger(className: 'VrcParser');

  final MeetingPlaceCoreSDKLogger _logger;

  /// Parses [vcBlob] and returns a [ParsedVerifiableCredential] if it is a
  /// valid, signature-verified VRC.
  ///
  /// Returns `null` if the blob is not a valid VRC, type validation fails,
  /// proof is absent, signature verification fails, or the credential's
  /// signing issuer is not the `from` party of its relationship subject.
  ///
  /// - [vcBlob] — the raw serialised VC JSON string.
  Future<ParsedVerifiableCredential?> parse({required String vcBlob}) async {
    if (vcBlob.isEmpty) return null;
    try {
      final decoded = jsonDecode(vcBlob) as Map<String, dynamic>;
      final types = (decoded['type'] as List?)?.cast<String>() ?? [];
      if (!types.contains(VrcConstants.typeRelationshipCredential) ||
          !types.contains(CredentialsSDKConstants.typeVerifiableCredential)) {
        return null;
      }
      if (!decoded.containsKey('proof')) return null;
      final parsed = UniversalParser.parse(vcBlob);
      final verification = await UniversalVerifier().verify(parsed);
      if (!verification.isValid) return null;
      if (!_isIssuerBoundToSubject(parsed)) {
        _logger.warning(
          'Rejecting VRC: signing issuer is not the subject from party',
        );
        return null;
      }
      return parsed;
    } catch (e, st) {
      _logger.error('Failed to parse VRC blob', error: e, stackTrace: st);
      return null;
    }
  }

  /// The proof only shows that `issuer` signed the credential, so the
  /// relationship it asserts is only attributable to that issuer when the
  /// issuer is the `from` party. The two parties must also be distinct.
  bool _isIssuerBoundToSubject(ParsedVerifiableCredential parsed) {
    final subjectJson = parsed.credentialSubject.firstOrNull;
    if (subjectJson == null) return false;
    final subject = VrcCredentialSubject.fromJson(subjectJson);
    final issuerDid = parsed.issuer.id.toString();
    return issuerDid == subject.from.did && subject.from.did != subject.to.did;
  }
}
