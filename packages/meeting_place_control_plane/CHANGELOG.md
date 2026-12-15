## 1.0.1

 - **FIX**: address high and medium security review findings (#356).

## 1.0.0

 - Package graduated to v1.0.0

## 0.0.1-dev.28

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: v1 release (#342).

## 0.0.1-dev.27

 - **FEAT**: add control plane facade methods (#340).

## 0.0.1-dev.26

 - **DOCS**: update documentation (#336).

## 0.0.1-dev.25

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

## 0.0.1-dev.24

> Note: This release has breaking changes.

 - **BREAKING** **FIX**: remove group-send-message endpoint and related code (#325).

## 0.0.1-dev.23

 - **FEAT**: ring a single group member via targeted group-notify (#292).

## 0.0.1-dev.22

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

## 0.0.1-dev.21

 - **FIX**: remove duplicate changelog headings for package releases (#274).

### Breaking Changes

- `DiscoveryEvent<T>` has been renamed to `ControlPlaneEvent<T>`.

- `DiscoveryEventStatus` has been renamed to `ControlPlaneEventStatus`.

## 0.0.1-dev.20

 - **FIX**: add Matrix transport support alongside DIDComm.

### Added

- **MatrixTokenCommand** — Obtain a Matrix access token via DIDComm challenge-response authentication against the control plane.

- **GroupNotifyChannelCommand** — Notify group members of channel events via the control plane.

- **UploadDidWebDocumentCommand** — Upload a `did:web` DID Document to be hosted by the control plane.

- **GroupDeregisterMemberHandler** — Deregister a member from a group via the control plane (owner-only).

- **DIDComm challenge-response authentication** — Extracted into a reusable `DIDCommChallengeResponse` class supporting general id auth and matrix auth flows.

## 0.0.1-dev.19

 - **FEAT**: add meeting_place_credentials package (#160).

## 0.0.1-dev.18

 - **FEAT**: add VRC/VDIP channel attachment support to meeting_place_core (#196).

## 0.0.1-dev.17

 - **FEAT**: increase HTTP idle timeout for control plane requests (#174).

## 0.0.1-dev.16

 - **FIX**: improvements and bug fixes (#131).

## 0.0.1-dev.15

 - **FIX**: quality improvements and resolution of minor bugs (#108).

## 0.0.1-dev.14

 - **FIX**: run network requests in parallel when setting up OOB invitation (#61).

## 0.0.1-dev.13

 - **FIX**: improve handling of transient network issues (#58).

## 0.0.1-dev.12

 - **FIX**: improve resilience of Control Plane API reconnection following network issues (#56).

## 0.0.1-dev.11

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).

## 0.0.1-dev.10

 - **FIX**: upgrade to DIDComm v2.3.0; handle message deletion in mediator SDK (#26).

## 0.0.1-dev.9

 - **FIX**: use latest ssi version v2.17.1 (#23).

## 0.0.1-dev.8

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).

## 0.0.1-dev.7

 - **FIX**: update connection offer if it exists when accepting group offer (#14).

## 0.0.1-dev.6

 - **DOCS**: added Meeting Place banner per SDK (#15).

## 0.0.1-dev.5

 - **DOCS**: updated readme and pubspec desc (#13).

## 0.0.1-dev.4

 - **FIX**: connection flow issues and add matchesType for event type checkin (#8).

## 0.0.1-dev.3

 - **FIX**: ensure offer description is passed and required; clean up misleading log (#7).

## 0.0.1-dev.2

 - **FIX**: improve pub.dev score by resolving analysis issues and updating example links (#4).

## 0.0.1-dev.1

 - **FIX**: use proper dev version format (#3).

## 0.0.1-dev.0

 - **FEAT**: initial release
