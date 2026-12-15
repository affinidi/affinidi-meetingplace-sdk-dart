import 'package:meeting_place_control_plane/meeting_place_control_plane.dart';
import 'package:meeting_place_control_plane/src/core/protocol/message/oob_invitation_message.dart';
import 'package:test/test.dart';
import 'package:uuid/uuid.dart';

import '../utils/sdk.dart';

void main() async {
  final sdk = await initSDKInstance();

  test('register offer fails using existing mnemonic', () async {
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
    Future<RegisterOfferResult> registerOffer() => sdk.registerOffer(
      RegisterOfferRequest(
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
        type: OfferType.invitation,
        transport: OfferTransport.didcomm,
        oobInvitationMessage: OobInvitationMessage(
          id: const Uuid().v4(),
          from: 'did:key:1234',
        ),
      ),
    );

    await registerOffer();

    expect(
      registerOffer,
      throwsA(
        isA<MeetingPlaceControlPlaneSDKException>().having(
          (e) => e.code,
          'code',
          'register_offer_mnemonic_in_use',
        ),
      ),
    );
  });
}
