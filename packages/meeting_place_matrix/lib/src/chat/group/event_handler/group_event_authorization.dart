import 'package:meeting_place_core/meeting_place_core.dart';

/// Whether [senderDid] may perform owner-only group administration
/// (deleting the group, rewriting its roster or roles, removing another
/// member) on [group].
///
/// [senderDid] must be the transport-authenticated sender of the event, never
/// a value taken from the event content. Only the group's recorded owner is
/// authorised. A group with no recorded owner refuses every sender: the owner
/// is recorded when the group is created (owner side) or inaugurated (member
/// side), and the group's chat only exists after that, so a missing owner
/// means the local record is incomplete and no sender can be trusted.
bool isAuthorizedGroupAdministrator({
  required Group group,
  required String? senderDid,
}) {
  if (senderDid == null || senderDid.isEmpty) return false;
  final ownerDid = group.ownerDid;
  if (ownerDid == null || ownerDid.isEmpty) return false;
  return senderDid == ownerDid;
}
