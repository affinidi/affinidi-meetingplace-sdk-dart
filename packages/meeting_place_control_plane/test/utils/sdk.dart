import 'dart:io';

import 'package:dotenv/dotenv.dart';
import 'package:meeting_place_control_plane/src/meeting_place_control_plane_sdk.dart';
import 'package:ssi/ssi.dart';
import 'package:uuid/uuid.dart';

/// A device token unique to this run. The control plane refuses a token that
/// another identity already registered, and every run uses a fresh DID.
String randomDeviceToken() => 'test-device-${const Uuid().v4()}';

final env = DotEnv(includePlatformEnvironment: true)..load(['test/.env']);

Future<MeetingPlaceControlPlaneSDK> initSDKInstance() async {
  final wallet = PersistentWallet(InMemoryKeyStore());
  final didManager = DidKeyManager(wallet: wallet, store: InMemoryDidStore());

  await didManager.addVerificationMethod((await wallet.generateKey()).id);

  return MeetingPlaceControlPlaneSDK(
    didManager: didManager,
    controlPlaneDid: getControlPlaneDid(),
    mediatorDid: getMediatorDid(),
    didResolver: UniversalDIDResolver(),
  );
}

String getControlPlaneDid() =>
    Platform.environment['CONTROL_PLANE_DID'] ??
    env['CONTROL_PLANE_DID'] ??
    (throw Exception('CONTROL_PLANE_DID not set in environment'));

String getMediatorDid() =>
    Platform.environment['MEDIATOR_DID'] ??
    env['MEDIATOR_DID'] ??
    (throw Exception('MEDIATOR_DID not set in environment'));
