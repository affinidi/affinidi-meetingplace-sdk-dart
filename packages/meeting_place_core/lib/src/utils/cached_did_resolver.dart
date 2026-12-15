import 'dart:async';
import 'dart:collection';

import 'package:meta/meta.dart';
import 'package:retry/retry.dart';
import 'package:ssi/ssi.dart';

import '../../meeting_place_core.dart';
import 'error_handler_utils.dart';

/// Resolves DIDs and caches the resulting documents process-wide.
///
/// Documents are cached under the DID that was *requested*, never under the
/// `id` the fetched document declares about itself. A document whose `id`
/// does not match the requested DID is rejected (W3C DID Core §7.1.2), so a
/// host that serves a document for one DID cannot plant keys or service
/// endpoints for another DID in the cache.
class CachedDidResolver implements DidResolver {
  CachedDidResolver({
    this.resolverAddress,
    required MeetingPlaceCoreSDKLogger logger,
    @visibleForTesting DidResolver? innerResolver,
  }) : _logger = logger,
       _innerResolver = innerResolver;

  static final Map<String, _CacheEntry> _cache = {};

  /// A read-only snapshot of the cached documents that have not expired,
  /// keyed by the DID each was resolved for.
  ///
  /// Kept so existing readers still compile. Writing to it is no longer
  /// supported: the cache is filled only by [resolveDid], so an entry
  /// cannot be stored under a DID it was not resolved for.
  @Deprecated(
    'The DID document cache is internal to CachedDidResolver; this '
    'read-only view will be removed in a future major version.',
  )
  static Map<String, DidDocument> get cacheDIDDocs => UnmodifiableMapView({
    for (final entry in _cache.entries)
      if (!entry.value.isExpired) entry.key: entry.value.document,
  });
  static final int _maxRetryAttempts = 3;
  static final Duration _maxRetryDelay = const Duration(seconds: 2);

  /// How long a resolved document is served from the cache before it is
  /// fetched again, so rotated keys and endpoints are eventually picked up.
  static const Duration cacheTtl = Duration(hours: 1);

  /// Upper bound on cached documents; the oldest entry is evicted first.
  static const int maxCacheEntries = 1000;

  final String? resolverAddress;
  final MeetingPlaceCoreSDKLogger _logger;
  final DidResolver? _innerResolver;

  /// The clock used for cache expiry. Tests replace it to move time forward;
  /// [clearCache] restores the system clock.
  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  /// Clears the process-wide cache and restores the system clock.
  @visibleForTesting
  static void clearCache() {
    _cache.clear();
    now = DateTime.now;
  }

  @override
  Future<DidDocument> resolveDid(String did) async {
    final cached = _cache[did];
    if (cached != null && !cached.isExpired) {
      return cached.document;
    }
    _cache.remove(did);

    final didDocument = await retry(
      () async {
        return await (_innerResolver ??
                UniversalDIDResolver(resolverAddress: resolverAddress))
            .resolveDid(did);
      },
      retryIf: ErrorHandlerUtils.isRetryableError,
      onRetry: (e) => _logger.warning(
        'Retrying unpacking message due to error: $e',
        name: 'resolveDid',
      ),
      maxAttempts: _maxRetryAttempts,
      maxDelay: _maxRetryDelay,
    );

    if (!namesSameDocument(requestedDid: did, declaredId: didDocument.id)) {
      _logger.error(
        'Resolved DID document id does not match the requested DID',
        name: 'resolveDid',
      );
      throw SsiException(
        message: 'Resolved DID document id does not match the requested DID',
        code: SsiExceptionType.invalidDidDocument.code,
      );
    }

    if (_cache.length >= maxCacheEntries) {
      _cache.remove(_cache.keys.first);
    }
    _cache[did] = _CacheEntry(didDocument);
    return didDocument;
  }

  /// Whether a document that declares [declaredId] may be accepted for
  /// [requestedDid].
  ///
  /// Only an exact match is accepted, except for did:web spellings that
  /// fetch the same URL: the host is compared case-insensitively (DNS names
  /// are), and `did:web:<host>:.well-known` equals `did:web:<host>`, since
  /// both resolve to `https://<host>/.well-known/did.json`. Any other
  /// difference, including in the path, is rejected. The document is still
  /// cached under the requested DID only, so a document cannot be stored
  /// under a DID that names another URL.
  @visibleForTesting
  static bool namesSameDocument({
    required String requestedDid,
    required String declaredId,
  }) {
    if (requestedDid == declaredId) return true;
    final requested = _didWebDocumentLocation(requestedDid);
    return requested != null &&
        requested == _didWebDocumentLocation(declaredId);
  }

  /// The document location a did:web DID names, as host and path segments,
  /// with the host lowercased and a lone `.well-known` path dropped. `null`
  /// for any other DID method.
  static String? _didWebDocumentLocation(String did) {
    const prefix = 'did:web:';
    if (!did.startsWith(prefix)) return null;
    final segments = did.substring(prefix.length).split(':');
    if (segments.first.isEmpty) return null;
    segments[0] = segments.first.toLowerCase();
    if (segments.length == 2 && segments.last == '.well-known') {
      segments.removeLast();
    }
    return segments.join(':');
  }
}

class _CacheEntry {
  _CacheEntry(this.document)
    : expiresAt = CachedDidResolver.now().add(CachedDidResolver.cacheTtl);

  final DidDocument document;
  final DateTime expiresAt;

  bool get isExpired => CachedDidResolver.now().isAfter(expiresAt);
}
