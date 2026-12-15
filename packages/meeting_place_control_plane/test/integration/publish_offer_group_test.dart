import 'package:meeting_place_control_plane/meeting_place_control_plane.dart';
import 'package:meeting_place_control_plane/src/core/protocol/message/oob_invitation_message.dart';
import 'package:test/test.dart';
import 'package:uuid/uuid.dart';

import '../utils/sdk.dart';

void main() async {
  final sdk = await initSDKInstance();

  test('register offer group fails using existing mnemonic', () async {
    final device = Device(
      deviceToken: randomDeviceToken(),
      platformType: PlatformType.didcomm,
    );

    await sdk.registerDevice(
      RegisterDeviceRequest(
        deviceToken: device.deviceToken,
        platformType: device.platformType,
      ),
    );

    final mnemonic = const Uuid().v4();
    Future<RegisterOfferGroupResult> registerOfferGroup() =>
        sdk.registerOfferGroup(
          RegisterOfferGroupRequest(
            offerName: 'Offer name',
            offerDescription: 'Offer description',
            contactCard: ContactCardImpl(
              did: 'did:key:offer-${const Uuid().v4()}',
              type: 'offer',
              contactInfo: {
                'n': {'given': 'Alice'},
              },
            ),
            device: device,
            customMnemonic: mnemonic,
            adminDid: 'did:key:1234',
            oobInvitationMessage: OobInvitationMessage(
              id: const Uuid().v4(),
              from: 'did:key:1234',
            ),
          ),
        );

    await registerOfferGroup();

    expect(
      registerOfferGroup,
      throwsA(
        isA<MeetingPlaceControlPlaneSDKException>().having(
          (e) => e.code,
          'code',
          'register_offer_group_mnemonic_in_use',
        ),
      ),
    );
  });
}
