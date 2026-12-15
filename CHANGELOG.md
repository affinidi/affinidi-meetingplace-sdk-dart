# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 2026-12-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v1.0.1`](#meeting_place_control_plane---v101)
 - [`meeting_place_core` - `v1.0.5`](#meeting_place_core---v105)
 - [`meeting_place_credentials` - `v1.0.5`](#meeting_place_credentials---v105)
 - [`meeting_place_matrix` - `v1.0.5`](#meeting_place_matrix---v105)
 - [`meeting_place_chat` - `v1.0.5`](#meeting_place_chat---v105)
 - [`meeting_place_drift_repository` - `v1.0.5`](#meeting_place_drift_repository---v105)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v1.0.5`
 - `meeting_place_drift_repository` - `v1.0.5`

---

#### `meeting_place_control_plane` - `v1.0.1`

 - **FIX**: address high and medium security review findings (#356).

#### `meeting_place_core` - `v1.0.5`

 - **FIX**: address high and medium security review findings (#356).

#### `meeting_place_credentials` - `v1.0.5`

 - **FIX**: address high and medium security review findings (#356).

#### `meeting_place_matrix` - `v1.0.5`

 - **FIX**: address high and medium security review findings (#356).


## 2026-11-26

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_mediator` - `v1.1.1`](#meeting_place_mediator---v111)
 - [`meeting_place_core` - `v1.0.4`](#meeting_place_core---v104)
 - [`meeting_place_chat` - `v1.0.4`](#meeting_place_chat---v104)
 - [`meeting_place_credentials` - `v1.0.4`](#meeting_place_credentials---v104)
 - [`meeting_place_drift_repository` - `v1.0.4`](#meeting_place_drift_repository---v104)
 - [`meeting_place_matrix` - `v1.0.4`](#meeting_place_matrix---v104)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_core` - `v1.0.4`
 - `meeting_place_chat` - `v1.0.4`
 - `meeting_place_credentials` - `v1.0.4`
 - `meeting_place_drift_repository` - `v1.0.4`
 - `meeting_place_matrix` - `v1.0.4`

---

#### `meeting_place_mediator` - `v1.1.1`

 - **FIX**: return null when mediator answers 404 for unknown OOB (#353).


## 2026-10-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_mediator` - `v1.1.0`](#meeting_place_mediator---v110)
 - [`meeting_place_core` - `v1.0.3`](#meeting_place_core---v103)
 - [`meeting_place_chat` - `v1.0.3`](#meeting_place_chat---v103)
 - [`meeting_place_credentials` - `v1.0.3`](#meeting_place_credentials---v103)
 - [`meeting_place_drift_repository` - `v1.0.3`](#meeting_place_drift_repository---v103)
 - [`meeting_place_matrix` - `v1.0.3`](#meeting_place_matrix---v103)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_core` - `v1.0.3`
 - `meeting_place_chat` - `v1.0.3`
 - `meeting_place_credentials` - `v1.0.3`
 - `meeting_place_drift_repository` - `v1.0.3`
 - `meeting_place_matrix` - `v1.0.3`

---

#### `meeting_place_mediator` - `v1.1.0`

 - **FEAT**: send mediator ACL updates as Trust Tasks (#348).


## 2026-10-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v1.0.2`](#meeting_place_core---v102)
 - [`meeting_place_drift_repository` - `v1.0.2`](#meeting_place_drift_repository---v102)
 - [`meeting_place_chat` - `v1.0.2`](#meeting_place_chat---v102)
 - [`meeting_place_credentials` - `v1.0.2`](#meeting_place_credentials---v102)
 - [`meeting_place_matrix` - `v1.0.2`](#meeting_place_matrix---v102)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v1.0.2`
 - `meeting_place_credentials` - `v1.0.2`
 - `meeting_place_matrix` - `v1.0.2`

---

#### `meeting_place_core` - `v1.0.2`

 - **FIX**: skip channel transport login for DIDComm channels (#349).

#### `meeting_place_drift_repository` - `v1.0.2`

 - **FIX**: skip channel transport login for DIDComm channels (#349).


## 2026-09-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v1.0.1`](#meeting_place_core---v101)
 - [`meeting_place_chat` - `v1.0.1`](#meeting_place_chat---v101)
 - [`meeting_place_credentials` - `v1.0.1`](#meeting_place_credentials---v101)
 - [`meeting_place_drift_repository` - `v1.0.1`](#meeting_place_drift_repository---v101)
 - [`meeting_place_matrix` - `v1.0.1`](#meeting_place_matrix---v101)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v1.0.1`
 - `meeting_place_credentials` - `v1.0.1`
 - `meeting_place_drift_repository` - `v1.0.1`
 - `meeting_place_matrix` - `v1.0.1`

---

#### `meeting_place_core` - `v1.0.1`

 - **FIX**: build shared proof payload once in DidWebDocumentService.register() (#347).


## 2026-09-09

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v1.0.0`](#meeting_place_chat---v100)
 - [`meeting_place_control_plane` - `v1.0.0`](#meeting_place_control_plane---v100)
 - [`meeting_place_core` - `v1.0.0`](#meeting_place_core---v100)
 - [`meeting_place_credentials` - `v1.0.0`](#meeting_place_credentials---v100)
 - [`meeting_place_drift_repository` - `v1.0.0`](#meeting_place_drift_repository---v100)
 - [`meeting_place_matrix` - `v1.0.0`](#meeting_place_matrix---v100)
 - [`meeting_place_mediator` - `v1.0.0`](#meeting_place_mediator---v100)

---

#### `meeting_place_chat` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_control_plane` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_core` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_credentials` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_drift_repository` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_matrix` - `v1.0.0`

 - Package graduated to v1.0.0

#### `meeting_place_mediator` - `v1.0.0`

 - Package graduated to v1.0.0


## 2026-09-08

### Changes

---

Packages with breaking changes:

 - [`meeting_place_chat` - `v0.0.1-dev.67`](#meeting_place_chat---v001-dev67)
 - [`meeting_place_control_plane` - `v0.0.1-dev.28`](#meeting_place_control_plane---v001-dev28)
 - [`meeting_place_core` - `v0.0.1-dev.55`](#meeting_place_core---v001-dev55)
 - [`meeting_place_credentials` - `v0.0.1-dev.21`](#meeting_place_credentials---v001-dev21)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.67`](#meeting_place_drift_repository---v001-dev67)
 - [`meeting_place_matrix` - `v0.0.1-dev.28`](#meeting_place_matrix---v001-dev28)
 - [`meeting_place_mediator` - `v0.0.1-dev.18`](#meeting_place_mediator---v001-dev18)

Packages with other changes:

 - There are no other changes in this release.

---

#### `meeting_place_chat` - `v0.0.1-dev.67`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_control_plane` - `v0.0.1-dev.28`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_core` - `v0.0.1-dev.55`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_credentials` - `v0.0.1-dev.21`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_drift_repository` - `v0.0.1-dev.67`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_matrix` - `v0.0.1-dev.28`

 - **BREAKING** **FEAT**: v1 release (#342).

#### `meeting_place_mediator` - `v0.0.1-dev.18`

 - **BREAKING** **FEAT**: v1 release (#342).


## 2026-09-08

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.27`](#meeting_place_control_plane---v001-dev27)
 - [`meeting_place_core` - `v0.0.1-dev.54`](#meeting_place_core---v001-dev54)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.66`](#meeting_place_drift_repository---v001-dev66)
 - [`meeting_place_matrix` - `v0.0.1-dev.27`](#meeting_place_matrix---v001-dev27)
 - [`meeting_place_chat` - `v0.0.1-dev.66`](#meeting_place_chat---v001-dev66)
 - [`meeting_place_credentials` - `v0.0.1-dev.20`](#meeting_place_credentials---v001-dev20)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.66`
 - `meeting_place_credentials` - `v0.0.1-dev.20`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.27`

 - **FEAT**: add control plane facade methods (#340).

#### `meeting_place_core` - `v0.0.1-dev.54`

 - **FEAT**: add control plane facade methods (#340).

#### `meeting_place_drift_repository` - `v0.0.1-dev.66`

 - **FEAT**: add control plane facade methods (#340).

#### `meeting_place_matrix` - `v0.0.1-dev.27`

 - **FEAT**: add control plane facade methods (#340).


## 2026-09-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.26`](#meeting_place_matrix---v001-dev26)

---

#### `meeting_place_matrix` - `v0.0.1-dev.26`

 - **FIX**: propose profile updates on group chat session start (#337).


## 2026-09-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.26`](#meeting_place_matrix---v001-dev26)

---

#### `meeting_place_matrix` - `v0.0.1-dev.26`

 - **FIX**: propose profile updates on group chat session start (#337).


## 2026-09-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.65`](#meeting_place_chat---v001-dev65)
 - [`meeting_place_control_plane` - `v0.0.1-dev.26`](#meeting_place_control_plane---v001-dev26)
 - [`meeting_place_core` - `v0.0.1-dev.53`](#meeting_place_core---v001-dev53)
 - [`meeting_place_credentials` - `v0.0.1-dev.19`](#meeting_place_credentials---v001-dev19)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.65`](#meeting_place_drift_repository---v001-dev65)
 - [`meeting_place_matrix` - `v0.0.1-dev.25`](#meeting_place_matrix---v001-dev25)
 - [`meeting_place_mediator` - `v0.0.1-dev.17`](#meeting_place_mediator---v001-dev17)

---

#### `meeting_place_chat` - `v0.0.1-dev.65`

 - **DOCS**: update documentation (#336).

#### `meeting_place_control_plane` - `v0.0.1-dev.26`

 - **DOCS**: update documentation (#336).

#### `meeting_place_core` - `v0.0.1-dev.53`

 - **DOCS**: update documentation (#336).

#### `meeting_place_credentials` - `v0.0.1-dev.19`

 - **DOCS**: update documentation (#336).

#### `meeting_place_drift_repository` - `v0.0.1-dev.65`

 - **DOCS**: update documentation (#336).

#### `meeting_place_matrix` - `v0.0.1-dev.25`

 - **DOCS**: update documentation (#336).

#### `meeting_place_mediator` - `v0.0.1-dev.17`

 - **DOCS**: update documentation (#336).


## 2026-09-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.52`](#meeting_place_core---v001-dev52)
 - [`meeting_place_chat` - `v0.0.1-dev.64`](#meeting_place_chat---v001-dev64)
 - [`meeting_place_credentials` - `v0.0.1-dev.18`](#meeting_place_credentials---v001-dev18)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.64`](#meeting_place_drift_repository---v001-dev64)
 - [`meeting_place_matrix` - `v0.0.1-dev.24`](#meeting_place_matrix---v001-dev24)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.64`
 - `meeting_place_credentials` - `v0.0.1-dev.18`
 - `meeting_place_drift_repository` - `v0.0.1-dev.64`
 - `meeting_place_matrix` - `v0.0.1-dev.24`

---

#### `meeting_place_core` - `v0.0.1-dev.52`

 - **FIX**: auto-exchange attachments during connection setup (#329).


## 2026-09-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.63`](#meeting_place_chat---v001-dev63)
 - [`meeting_place_control_plane` - `v0.0.1-dev.25`](#meeting_place_control_plane---v001-dev25)
 - [`meeting_place_core` - `v0.0.1-dev.51`](#meeting_place_core---v001-dev51)
 - [`meeting_place_credentials` - `v0.0.1-dev.17`](#meeting_place_credentials---v001-dev17)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.63`](#meeting_place_drift_repository---v001-dev63)
 - [`meeting_place_matrix` - `v0.0.1-dev.23`](#meeting_place_matrix---v001-dev23)

---

#### `meeting_place_chat` - `v0.0.1-dev.63`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

#### `meeting_place_control_plane` - `v0.0.1-dev.25`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

#### `meeting_place_core` - `v0.0.1-dev.51`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

#### `meeting_place_credentials` - `v0.0.1-dev.17`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

#### `meeting_place_drift_repository` - `v0.0.1-dev.63`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).

#### `meeting_place_matrix` - `v0.0.1-dev.23`

 - **FIX**: drop reencryption/messageToRelay fields from group commands (#326).


## 2026-09-03

### Changes

---

Packages with breaking changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.24`](#meeting_place_control_plane---v001-dev24)
 - [`meeting_place_core` - `v0.0.1-dev.50`](#meeting_place_core---v001-dev50)

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.22`](#meeting_place_matrix---v001-dev22)
 - [`meeting_place_chat` - `v0.0.1-dev.62`](#meeting_place_chat---v001-dev62)
 - [`meeting_place_credentials` - `v0.0.1-dev.16`](#meeting_place_credentials---v001-dev16)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.62`](#meeting_place_drift_repository---v001-dev62)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_matrix` - `v0.0.1-dev.22`
 - `meeting_place_chat` - `v0.0.1-dev.62`
 - `meeting_place_credentials` - `v0.0.1-dev.16`
 - `meeting_place_drift_repository` - `v0.0.1-dev.62`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.24`

 - **BREAKING** **FIX**: remove group-send-message endpoint and related code (#325).

#### `meeting_place_core` - `v0.0.1-dev.50`

 - **BREAKING** **FIX**: remove group-send-message endpoint and related code (#325).


## 2026-09-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_credentials` - `v0.0.1-dev.15`](#meeting_place_credentials---v001-dev15)
 - [`meeting_place_chat` - `v0.0.1-dev.61`](#meeting_place_chat---v001-dev61)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.61`](#meeting_place_drift_repository---v001-dev61)
 - [`meeting_place_matrix` - `v0.0.1-dev.21`](#meeting_place_matrix---v001-dev21)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.61`
 - `meeting_place_drift_repository` - `v0.0.1-dev.61`
 - `meeting_place_matrix` - `v0.0.1-dev.21`

---

#### `meeting_place_credentials` - `v0.0.1-dev.15`

 - **FIX**: enforce R-Card issuer binding and surface rejection reasons (CWE-345) (#328).


## 2026-08-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.20`](#meeting_place_matrix---v001-dev20)

---

#### `meeting_place_matrix` - `v0.0.1-dev.20`

 - **FIX**: correct group call role, media type, duration and leave handling (#321).


## 2026-08-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.60`](#meeting_place_chat---v001-dev60)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.60`](#meeting_place_drift_repository---v001-dev60)
 - [`meeting_place_matrix` - `v0.0.1-dev.19`](#meeting_place_matrix---v001-dev19)

---

#### `meeting_place_chat` - `v0.0.1-dev.60`

 - **FEAT**: add media-kind-filtered chat repository query (#323).

#### `meeting_place_drift_repository` - `v0.0.1-dev.60`

 - **FEAT**: add media-kind-filtered chat repository query (#323).

#### `meeting_place_matrix` - `v0.0.1-dev.19`

 - **FEAT**: add media-kind-filtered chat repository query (#323).


## 2026-08-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.18`](#meeting_place_matrix---v001-dev18)

---

#### `meeting_place_matrix` - `v0.0.1-dev.18`

 - **FIX**: resolve joined member DID from persisted group on lookup miss (#310).


## 2026-08-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.17`](#meeting_place_matrix---v001-dev17)

---

#### `meeting_place_matrix` - `v0.0.1-dev.17`

 - **FIX**: arm outgoing call watchdog at start so stalled setup cannot hang (#316).


## 2026-08-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.59`](#meeting_place_chat---v001-dev59)
 - [`meeting_place_core` - `v0.0.1-dev.49`](#meeting_place_core---v001-dev49)
 - [`meeting_place_credentials` - `v0.0.1-dev.14`](#meeting_place_credentials---v001-dev14)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.59`](#meeting_place_drift_repository---v001-dev59)
 - [`meeting_place_matrix` - `v0.0.1-dev.16`](#meeting_place_matrix---v001-dev16)

---

#### `meeting_place_chat` - `v0.0.1-dev.59`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_core` - `v0.0.1-dev.49`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_credentials` - `v0.0.1-dev.14`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_drift_repository` - `v0.0.1-dev.59`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_matrix` - `v0.0.1-dev.16`

 - **FIX**: stop group approval failing when member updates overlap (#301).
 - **FIX**: end 1:1 call and send outcome when remote peer disconnects (#317).


## 2026-08-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.59`](#meeting_place_chat---v001-dev59)
 - [`meeting_place_core` - `v0.0.1-dev.49`](#meeting_place_core---v001-dev49)
 - [`meeting_place_credentials` - `v0.0.1-dev.14`](#meeting_place_credentials---v001-dev14)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.59`](#meeting_place_drift_repository---v001-dev59)
 - [`meeting_place_matrix` - `v0.0.1-dev.16`](#meeting_place_matrix---v001-dev16)

---

#### `meeting_place_chat` - `v0.0.1-dev.59`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_core` - `v0.0.1-dev.49`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_credentials` - `v0.0.1-dev.14`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_drift_repository` - `v0.0.1-dev.59`

 - **FIX**: stop group approval failing when member updates overlap (#301).

#### `meeting_place_matrix` - `v0.0.1-dev.16`

 - **FIX**: stop group approval failing when member updates overlap (#301).
 - **FIX**: end 1:1 call and send outcome when remote peer disconnects (#317).


## 2026-08-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.15`](#meeting_place_matrix---v001-dev15)

---

#### `meeting_place_matrix` - `v0.0.1-dev.15`

 - **FIX**: stop live Matrix subscription from advancing channel sync marker (#311).


## 2026-08-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.14`](#meeting_place_matrix---v001-dev14)

---

#### `meeting_place_matrix` - `v0.0.1-dev.14`

 - **FEAT**: persist named group-call participants (#309).


## 2026-08-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.13`](#meeting_place_matrix---v001-dev13)

---

#### `meeting_place_matrix` - `v0.0.1-dev.13`

 - **FIX**: prevent duplicate group join-request cards (#307).


## 2026-07-31

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.12`](#meeting_place_matrix---v001-dev12)

---

#### `meeting_place_matrix` - `v0.0.1-dev.12`

 - **FIX**: allow any room member to start and join calls (#302).


## 2026-07-30

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.11`](#meeting_place_matrix---v001-dev11)

---

#### `meeting_place_matrix` - `v0.0.1-dev.11`

 - **FIX**: correct ongoing-call observation membership stream docs (#299).


## 2026-07-29

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.48`](#meeting_place_core---v001-dev48)
 - [`meeting_place_matrix` - `v0.0.1-dev.10`](#meeting_place_matrix---v001-dev10)
 - [`meeting_place_chat` - `v0.0.1-dev.58`](#meeting_place_chat---v001-dev58)
 - [`meeting_place_credentials` - `v0.0.1-dev.13`](#meeting_place_credentials---v001-dev13)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.58`](#meeting_place_drift_repository---v001-dev58)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.58`
 - `meeting_place_credentials` - `v0.0.1-dev.13`
 - `meeting_place_drift_repository` - `v0.0.1-dev.58`

---

#### `meeting_place_core` - `v0.0.1-dev.48`

 - **FIX**: advance matrix sync markers to newest event to stop unread badge recount (#279).

#### `meeting_place_matrix` - `v0.0.1-dev.10`

 - **FIX**: advance matrix sync markers to newest event to stop unread badge recount (#279).


## 2026-07-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.23`](#meeting_place_control_plane---v001-dev23)
 - [`meeting_place_core` - `v0.0.1-dev.47`](#meeting_place_core---v001-dev47)
 - [`meeting_place_matrix` - `v0.0.1-dev.9`](#meeting_place_matrix---v001-dev9)
 - [`meeting_place_chat` - `v0.0.1-dev.57`](#meeting_place_chat---v001-dev57)
 - [`meeting_place_credentials` - `v0.0.1-dev.12`](#meeting_place_credentials---v001-dev12)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.57`](#meeting_place_drift_repository---v001-dev57)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.57`
 - `meeting_place_credentials` - `v0.0.1-dev.12`
 - `meeting_place_drift_repository` - `v0.0.1-dev.57`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.23`

 - **FEAT**: ring a single group member via targeted group-notify (#292).

#### `meeting_place_core` - `v0.0.1-dev.47`

 - **FEAT**: ring a single group member via targeted group-notify (#292).

#### `meeting_place_matrix` - `v0.0.1-dev.9`

 - **FEAT**: ring a single group member via targeted group-notify (#292).


## 2026-07-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.56`](#meeting_place_chat---v001-dev56)
 - [`meeting_place_matrix` - `v0.0.1-dev.8`](#meeting_place_matrix---v001-dev8)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.56`](#meeting_place_drift_repository---v001-dev56)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.56`

---

#### `meeting_place_chat` - `v0.0.1-dev.56`

 - **FIX**: stop old cancelled calls from showing up again (#294).

#### `meeting_place_matrix` - `v0.0.1-dev.8`

 - **FIX**: stop old cancelled calls from showing up again (#294).


## 2026-07-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.55`](#meeting_place_chat---v001-dev55)
 - [`meeting_place_matrix` - `v0.0.1-dev.7`](#meeting_place_matrix---v001-dev7)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.55`](#meeting_place_drift_repository---v001-dev55)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.55`

---

#### `meeting_place_chat` - `v0.0.1-dev.55`

 - **FIX**: allow invited members to join Matrix group calls (#289).

#### `meeting_place_matrix` - `v0.0.1-dev.7`

 - **FIX**: allow invited members to join Matrix group calls (#289).


## 2026-07-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.54`](#meeting_place_chat---v001-dev54)
 - [`meeting_place_matrix` - `v0.0.1-dev.6`](#meeting_place_matrix---v001-dev6)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.54`](#meeting_place_drift_repository---v001-dev54)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.54`

---

#### `meeting_place_chat` - `v0.0.1-dev.54`

 - **FIX**: enable participant name and avatar lookup during active calls (#283).

#### `meeting_place_matrix` - `v0.0.1-dev.6`

 - **FIX**: enable participant name and avatar lookup during active calls (#283).


## 2026-07-20

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.5`](#meeting_place_matrix---v001-dev5)

---

#### `meeting_place_matrix` - `v0.0.1-dev.5`

 - **FIX**: use matrix room watcher for reliable group call cancel (#284).


## 2026-07-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.46`](#meeting_place_core---v001-dev46)
 - [`meeting_place_chat` - `v0.0.1-dev.53`](#meeting_place_chat---v001-dev53)
 - [`meeting_place_credentials` - `v0.0.1-dev.11`](#meeting_place_credentials---v001-dev11)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.53`](#meeting_place_drift_repository---v001-dev53)
 - [`meeting_place_matrix` - `v0.0.1-dev.4`](#meeting_place_matrix---v001-dev4)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.53`
 - `meeting_place_credentials` - `v0.0.1-dev.11`
 - `meeting_place_drift_repository` - `v0.0.1-dev.53`
 - `meeting_place_matrix` - `v0.0.1-dev.4`

---

#### `meeting_place_core` - `v0.0.1-dev.46`

 - **FIX**: advance chat sync marker to newest event to stop unread recount (#277).


## 2026-07-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.52`](#meeting_place_chat---v001-dev52)
 - [`meeting_place_control_plane` - `v0.0.1-dev.22`](#meeting_place_control_plane---v001-dev22)
 - [`meeting_place_core` - `v0.0.1-dev.45`](#meeting_place_core---v001-dev45)
 - [`meeting_place_credentials` - `v0.0.1-dev.10`](#meeting_place_credentials---v001-dev10)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.52`](#meeting_place_drift_repository---v001-dev52)
 - [`meeting_place_matrix` - `v0.0.1-dev.3`](#meeting_place_matrix---v001-dev3)
 - [`meeting_place_mediator` - `v0.0.1-dev.16`](#meeting_place_mediator---v001-dev16)

---

#### `meeting_place_chat` - `v0.0.1-dev.52`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_control_plane` - `v0.0.1-dev.22`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_core` - `v0.0.1-dev.45`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_credentials` - `v0.0.1-dev.10`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_drift_repository` - `v0.0.1-dev.52`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_matrix` - `v0.0.1-dev.3`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).

#### `meeting_place_mediator` - `v0.0.1-dev.16`

 - **FIX**: surface busy auto-reject on cancelled-call stream (#275).


## 2026-07-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_matrix` - `v0.0.1-dev.2`](#meeting_place_matrix---v001-dev2)

---

#### `meeting_place_matrix` - `v0.0.1-dev.2`

 - **FIX**: report network errors (#276).


## 2026-07-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.51`](#meeting_place_chat---v001-dev51)
 - [`meeting_place_control_plane` - `v0.0.1-dev.21`](#meeting_place_control_plane---v001-dev21)
 - [`meeting_place_core` - `v0.0.1-dev.44`](#meeting_place_core---v001-dev44)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.51`](#meeting_place_drift_repository---v001-dev51)
 - [`meeting_place_matrix` - `v0.0.1-dev.1`](#meeting_place_matrix---v001-dev1)
 - [`meeting_place_credentials` - `v0.0.1-dev.9`](#meeting_place_credentials---v001-dev9)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_matrix` - `v0.0.1-dev.1`
 - `meeting_place_credentials` - `v0.0.1-dev.9`

---

#### `meeting_place_chat` - `v0.0.1-dev.51`

 - **FIX**: remove duplicate changelog headings for package releases (#274).

#### `meeting_place_control_plane` - `v0.0.1-dev.21`

 - **FIX**: remove duplicate changelog headings for package releases (#274).

#### `meeting_place_core` - `v0.0.1-dev.44`

 - **FIX**: remove duplicate changelog headings for package releases (#274).

#### `meeting_place_drift_repository` - `v0.0.1-dev.51`

 - **FIX**: remove duplicate changelog headings for package releases (#274).


## 2026-07-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.50`](#meeting_place_chat---v001-dev50)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.50`](#meeting_place_drift_repository---v001-dev50)

---

#### `meeting_place_chat` - `v0.0.1-dev.50`

 - **FIX**: persist attachment IDs (#256).

#### `meeting_place_drift_repository` - `v0.0.1-dev.50`

 - **FIX**: persist attachment IDs (#256).


## 2026-06-30

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.49`](#meeting_place_chat---v001-dev49)
 - [`meeting_place_core` - `v0.0.1-dev.43`](#meeting_place_core---v001-dev43)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.49`](#meeting_place_drift_repository---v001-dev49)
 - [`meeting_place_credentials` - `v0.0.1-dev.8`](#meeting_place_credentials---v001-dev8)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.49`
 - `meeting_place_credentials` - `v0.0.1-dev.8`

---

#### `meeting_place_chat` - `v0.0.1-dev.49`

 - **FIX**: split media capabilities into images and videos (#254).

#### `meeting_place_core` - `v0.0.1-dev.43`

 - **FIX**: split media capabilities into images and videos (#254).


## 2026-06-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.48`](#meeting_place_chat---v001-dev48)
 - [`meeting_place_core` - `v0.0.1-dev.42`](#meeting_place_core---v001-dev42)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.48`](#meeting_place_drift_repository---v001-dev48)
 - [`meeting_place_credentials` - `v0.0.1-dev.7`](#meeting_place_credentials---v001-dev7)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.48`
 - `meeting_place_credentials` - `v0.0.1-dev.7`

---

#### `meeting_place_chat` - `v0.0.1-dev.48`

 - **FIX**: handle sync markers correctly (#246).

#### `meeting_place_core` - `v0.0.1-dev.42`

 - **FIX**: handle sync markers correctly (#246).


## 2026-06-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.47`](#meeting_place_chat---v001-dev47)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.47`](#meeting_place_drift_repository---v001-dev47)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.47`

---

#### `meeting_place_chat` - `v0.0.1-dev.47`

 - **FIX**: apply incoming profile updates in individual Matrix chat (#247).


## 2026-06-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.46`](#meeting_place_chat---v001-dev46)
 - [`meeting_place_control_plane` - `v0.0.1-dev.20`](#meeting_place_control_plane---v001-dev20)
 - [`meeting_place_core` - `v0.0.1-dev.41`](#meeting_place_core---v001-dev41)
 - [`meeting_place_credentials` - `v0.0.1-dev.6`](#meeting_place_credentials---v001-dev6)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.46`](#meeting_place_drift_repository---v001-dev46)

---

#### `meeting_place_chat` - `v0.0.1-dev.46`

 - **FIX**: add Matrix transport support alongside DIDComm.

#### `meeting_place_control_plane` - `v0.0.1-dev.20`

 - **FIX**: add Matrix transport support alongside DIDComm.

#### `meeting_place_core` - `v0.0.1-dev.41`

 - **FIX**: add Matrix transport support alongside DIDComm.

#### `meeting_place_credentials` - `v0.0.1-dev.6`

 - **FIX**: add Matrix transport support alongside DIDComm.

#### `meeting_place_drift_repository` - `v0.0.1-dev.46`

 - **FIX**: add Matrix transport support alongside DIDComm.


## 2026-06-17

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.45`](#meeting_place_chat---v001-dev45)
 - [`meeting_place_credentials` - `v0.0.1-dev.5`](#meeting_place_credentials---v001-dev5)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.45`](#meeting_place_drift_repository---v001-dev45)

---

#### `meeting_place_chat` - `v0.0.1-dev.45`

 - **FIX**: add decline zkp request (#227).

#### `meeting_place_credentials` - `v0.0.1-dev.5`

 - **FIX**: add decline zkp request (#227).

#### `meeting_place_drift_repository` - `v0.0.1-dev.45`

 - **FIX**: add decline zkp request (#227).


## 2026-06-08

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.40`](#meeting_place_core---v001-dev40)
 - [`meeting_place_chat` - `v0.0.1-dev.43`](#meeting_place_chat---v001-dev43)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.44`](#meeting_place_drift_repository---v001-dev44)
 - [`meeting_place_credentials` - `v0.0.1-dev.3`](#meeting_place_credentials---v001-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.43`
 - `meeting_place_drift_repository` - `v0.0.1-dev.44`
 - `meeting_place_credentials` - `v0.0.1-dev.3`

---

#### `meeting_place_core` - `v0.0.1-dev.40`

 - **FIX**: non inaugurated channel activity (#200).


## 2026-06-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.39`](#meeting_place_core---v001-dev39)
 - [`meeting_place_chat` - `v0.0.1-dev.42`](#meeting_place_chat---v001-dev42)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.43`](#meeting_place_drift_repository---v001-dev43)
 - [`meeting_place_credentials` - `v0.0.1-dev.2`](#meeting_place_credentials---v001-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.42`
 - `meeting_place_drift_repository` - `v0.0.1-dev.43`
 - `meeting_place_credentials` - `v0.0.1-dev.2`

---

#### `meeting_place_core` - `v0.0.1-dev.39`

 - **FIX**: OOB invitation parser pre-auth crash vulnerability (#198).


## 2026-06-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.41`](#meeting_place_chat---v001-dev41)
 - [`meeting_place_control_plane` - `v0.0.1-dev.19`](#meeting_place_control_plane---v001-dev19)
 - [`meeting_place_credentials` - `v0.0.1-dev.1`](#meeting_place_credentials---v001-dev1)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.42`](#meeting_place_drift_repository---v001-dev42)
 - [`meeting_place_core` - `v0.0.1-dev.38`](#meeting_place_core---v001-dev38)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_core` - `v0.0.1-dev.38`

---

#### `meeting_place_chat` - `v0.0.1-dev.41`

 - **FEAT**: add meeting_place_credentials package (#160).

#### `meeting_place_control_plane` - `v0.0.1-dev.19`

 - **FEAT**: add meeting_place_credentials package (#160).

#### `meeting_place_credentials` - `v0.0.1-dev.1`

 - **FEAT**: add meeting_place_credentials package (#160).

#### `meeting_place_drift_repository` - `v0.0.1-dev.42`

 - **FEAT**: add meeting_place_credentials package (#160).


## 2026-06-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.40`](#meeting_place_chat---v001-dev40)
 - [`meeting_place_control_plane` - `v0.0.1-dev.18`](#meeting_place_control_plane---v001-dev18)
 - [`meeting_place_core` - `v0.0.1-dev.37`](#meeting_place_core---v001-dev37)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.41`](#meeting_place_drift_repository---v001-dev41)

---

#### `meeting_place_chat` - `v0.0.1-dev.40`

 - **FEAT**: add VRC/VDIP channel attachment support to meeting_place_core (#196).

#### `meeting_place_control_plane` - `v0.0.1-dev.18`

 - **FEAT**: add VRC/VDIP channel attachment support to meeting_place_core (#196).

#### `meeting_place_core` - `v0.0.1-dev.37`

 - **FEAT**: add VRC/VDIP channel attachment support to meeting_place_core (#196).

#### `meeting_place_drift_repository` - `v0.0.1-dev.41`

 - **FEAT**: add VRC/VDIP channel attachment support to meeting_place_core (#196).


## 2026-05-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.36`](#meeting_place_core---v001-dev36)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.40`](#meeting_place_drift_repository---v001-dev40)
 - [`meeting_place_chat` - `v0.0.1-dev.39`](#meeting_place_chat---v001-dev39)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.39`

---

#### `meeting_place_core` - `v0.0.1-dev.36`

 - **REFACTOR**: database schema and update dependencies (#168).

#### `meeting_place_drift_repository` - `v0.0.1-dev.40`

 - **REFACTOR**: database schema and update dependencies (#168).


## 2026-05-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.38`](#meeting_place_chat---v001-dev38)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.39`](#meeting_place_drift_repository---v001-dev39)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.39`

---

#### `meeting_place_chat` - `v0.0.1-dev.38`

 - **FIX**: delete mediator messages individually after processing in fetchNewMessages (#178).


## 2026-05-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.17`](#meeting_place_control_plane---v001-dev17)
 - [`meeting_place_core` - `v0.0.1-dev.35`](#meeting_place_core---v001-dev35)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.38`](#meeting_place_drift_repository---v001-dev38)
 - [`meeting_place_chat` - `v0.0.1-dev.37`](#meeting_place_chat---v001-dev37)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.37`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.17`

 - **FEAT**: increase HTTP idle timeout for control plane requests (#174).

#### `meeting_place_core` - `v0.0.1-dev.35`

 - **FEAT**: increase HTTP idle timeout for control plane requests (#174).

#### `meeting_place_drift_repository` - `v0.0.1-dev.38`

 - **FEAT**: increase HTTP idle timeout for control plane requests (#174).


## 2026-05-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.36`](#meeting_place_chat---v001-dev36)
 - [`meeting_place_core` - `v0.0.1-dev.34`](#meeting_place_core---v001-dev34)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.37`](#meeting_place_drift_repository---v001-dev37)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.37`

---

#### `meeting_place_chat` - `v0.0.1-dev.36`

 - **FIX**: stop ChatActivityEventHandler from deleting mediator messages (#177).

#### `meeting_place_core` - `v0.0.1-dev.34`

 - **FIX**: stop ChatActivityEventHandler from deleting mediator messages (#177).


## 2026-05-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.33`](#meeting_place_core---v001-dev33)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.36`](#meeting_place_drift_repository---v001-dev36)
 - [`meeting_place_chat` - `v0.0.1-dev.35`](#meeting_place_chat---v001-dev35)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.35`

---

#### `meeting_place_core` - `v0.0.1-dev.33`

 - **FEAT**: convert contact card fields to json blob (#157).

#### `meeting_place_drift_repository` - `v0.0.1-dev.36`

 - **FEAT**: convert contact card fields to json blob (#157).


## 2026-05-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.34`](#meeting_place_chat---v001-dev34)
 - [`meeting_place_core` - `v0.0.1-dev.32`](#meeting_place_core---v001-dev32)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.35`](#meeting_place_drift_repository---v001-dev35)

---

#### `meeting_place_chat` - `v0.0.1-dev.34`

 - **FEAT**: abstract concierge and event messages (#132).

#### `meeting_place_core` - `v0.0.1-dev.32`

 - **FIX**: rename docs to doc in meeting_place_core for pub.dev compliance (#167).
 - **DOCS**: core package documentation (#156).

#### `meeting_place_drift_repository` - `v0.0.1-dev.35`

 - **FEAT**: abstract concierge and event messages (#132).


## 2026-03-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.33`](#meeting_place_chat---v001-dev33)
 - [`meeting_place_core` - `v0.0.1-dev.31`](#meeting_place_core---v001-dev31)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.34`](#meeting_place_drift_repository---v001-dev34)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.34`

---

#### `meeting_place_chat` - `v0.0.1-dev.33`

 - **REFACTOR**: extract ChatSDK message handlers into dedicated classes (#138).

#### `meeting_place_core` - `v0.0.1-dev.31`

 - **REFACTOR**: extract ChatSDK message handlers into dedicated classes (#138).


## 2026-03-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.30`](#meeting_place_core---v001-dev30)
 - [`meeting_place_chat` - `v0.0.1-dev.32`](#meeting_place_chat---v001-dev32)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.33`](#meeting_place_drift_repository---v001-dev33)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.32`
 - `meeting_place_drift_repository` - `v0.0.1-dev.33`

---

#### `meeting_place_core` - `v0.0.1-dev.30`

 - **FIX**: add missing return type info (#142).


## 2026-03-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.31`](#meeting_place_chat---v001-dev31)
 - [`meeting_place_control_plane` - `v0.0.1-dev.16`](#meeting_place_control_plane---v001-dev16)
 - [`meeting_place_core` - `v0.0.1-dev.29`](#meeting_place_core---v001-dev29)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.32`](#meeting_place_drift_repository---v001-dev32)
 - [`meeting_place_mediator` - `v0.0.1-dev.15`](#meeting_place_mediator---v001-dev15)

---

#### `meeting_place_chat` - `v0.0.1-dev.31`

 - **FIX**: improvements and bug fixes (#131).

#### `meeting_place_control_plane` - `v0.0.1-dev.16`

 - **FIX**: improvements and bug fixes (#131).

#### `meeting_place_core` - `v0.0.1-dev.29`

 - **FIX**: improvements and bug fixes (#131).

#### `meeting_place_drift_repository` - `v0.0.1-dev.32`

 - **FIX**: improvements and bug fixes (#131).

#### `meeting_place_mediator` - `v0.0.1-dev.15`

 - **FIX**: improvements and bug fixes (#131).


## 2026-02-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.30`](#meeting_place_chat---v001-dev30)
 - [`meeting_place_control_plane` - `v0.0.1-dev.15`](#meeting_place_control_plane---v001-dev15)
 - [`meeting_place_core` - `v0.0.1-dev.28`](#meeting_place_core---v001-dev28)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.31`](#meeting_place_drift_repository---v001-dev31)
 - [`meeting_place_mediator` - `v0.0.1-dev.14`](#meeting_place_mediator---v001-dev14)

---

#### `meeting_place_chat` - `v0.0.1-dev.30`

 - **FIX**: quality improvements and resolution of minor bugs (#108).

#### `meeting_place_control_plane` - `v0.0.1-dev.15`

 - **FIX**: quality improvements and resolution of minor bugs (#108).

#### `meeting_place_core` - `v0.0.1-dev.28`

 - **FIX**: quality improvements and resolution of minor bugs (#108).

#### `meeting_place_drift_repository` - `v0.0.1-dev.31`

 - **FIX**: quality improvements and resolution of minor bugs (#108).

#### `meeting_place_mediator` - `v0.0.1-dev.14`

 - **FIX**: quality improvements and resolution of minor bugs (#108).


## 2026-01-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.27`](#meeting_place_core---v001-dev27)
 - [`meeting_place_chat` - `v0.0.1-dev.29`](#meeting_place_chat---v001-dev29)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.30`](#meeting_place_drift_repository---v001-dev30)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.29`
 - `meeting_place_drift_repository` - `v0.0.1-dev.30`

---

#### `meeting_place_core` - `v0.0.1-dev.27`

 - **FIX**: prevent blocking by removing wait on notify channel (#66).


## 2026-01-20

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.14`](#meeting_place_control_plane---v001-dev14)
 - [`meeting_place_core` - `v0.0.1-dev.26`](#meeting_place_core---v001-dev26)
 - [`meeting_place_chat` - `v0.0.1-dev.28`](#meeting_place_chat---v001-dev28)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.29`](#meeting_place_drift_repository---v001-dev29)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.28`
 - `meeting_place_drift_repository` - `v0.0.1-dev.29`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.14`

 - **FIX**: run network requests in parallel when setting up OOB invitation (#61).

#### `meeting_place_core` - `v0.0.1-dev.26`

 - **FIX**: run network requests in parallel when setting up OOB invitation (#61).


## 2026-01-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.27`](#meeting_place_chat---v001-dev27)
 - [`meeting_place_control_plane` - `v0.0.1-dev.13`](#meeting_place_control_plane---v001-dev13)
 - [`meeting_place_core` - `v0.0.1-dev.25`](#meeting_place_core---v001-dev25)
 - [`meeting_place_mediator` - `v0.0.1-dev.13`](#meeting_place_mediator---v001-dev13)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.28`](#meeting_place_drift_repository---v001-dev28)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.28`

---

#### `meeting_place_chat` - `v0.0.1-dev.27`

 - **FIX**: improve handling of transient network issues (#58).

#### `meeting_place_control_plane` - `v0.0.1-dev.13`

 - **FIX**: improve handling of transient network issues (#58).

#### `meeting_place_core` - `v0.0.1-dev.25`

 - **FIX**: improve handling of transient network issues (#58).

#### `meeting_place_mediator` - `v0.0.1-dev.13`

 - **FIX**: improve handling of transient network issues (#58).


## 2026-01-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.26`](#meeting_place_chat---v001-dev26)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.27`](#meeting_place_drift_repository---v001-dev27)

---

#### `meeting_place_chat` - `v0.0.1-dev.26`

 - **FIX**: use timestamp from message body for improved accuracy.

#### `meeting_place_drift_repository` - `v0.0.1-dev.27`

 - **FIX**: use timestamp from message body for improved accuracy.


## 2026-01-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.12`](#meeting_place_control_plane---v001-dev12)
 - [`meeting_place_core` - `v0.0.1-dev.24`](#meeting_place_core---v001-dev24)
 - [`meeting_place_chat` - `v0.0.1-dev.25`](#meeting_place_chat---v001-dev25)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.26`](#meeting_place_drift_repository---v001-dev26)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_core` - `v0.0.1-dev.24`
 - `meeting_place_chat` - `v0.0.1-dev.25`
 - `meeting_place_drift_repository` - `v0.0.1-dev.26`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.12`

 - **FIX**: improve resilience of Control Plane API reconnection following network issues (#56).


## 2026-01-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.23`](#meeting_place_core---v001-dev23)
 - [`meeting_place_chat` - `v0.0.1-dev.24`](#meeting_place_chat---v001-dev24)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.25`](#meeting_place_drift_repository---v001-dev25)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.24`
 - `meeting_place_drift_repository` - `v0.0.1-dev.25`

---

#### `meeting_place_core` - `v0.0.1-dev.23`

 - **FIX**: prevent multiple approvals for the same connection request (#55).


## 2026-01-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.22`](#meeting_place_core---v001-dev22)
 - [`meeting_place_chat` - `v0.0.1-dev.23`](#meeting_place_chat---v001-dev23)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.24`](#meeting_place_drift_repository---v001-dev24)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.23`
 - `meeting_place_drift_repository` - `v0.0.1-dev.24`

---

#### `meeting_place_core` - `v0.0.1-dev.22`

 - **FIX**: preserve SDK options for expected message wrapping types in mediator service (#54).


## 2026-01-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.22`](#meeting_place_chat---v001-dev22)
 - [`meeting_place_core` - `v0.0.1-dev.21`](#meeting_place_core---v001-dev21)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.23`](#meeting_place_drift_repository---v001-dev23)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.23`

---

#### `meeting_place_chat` - `v0.0.1-dev.22`

 - **FIX**: stop sending chat presence messages on error (#52).

#### `meeting_place_core` - `v0.0.1-dev.21`

 - **FIX**: stop sending chat presence messages on error (#52).


## 2026-01-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.21`](#meeting_place_chat---v001-dev21)
 - [`meeting_place_core` - `v0.0.1-dev.20`](#meeting_place_core---v001-dev20)
 - [`meeting_place_mediator` - `v0.0.1-dev.12`](#meeting_place_mediator---v001-dev12)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.22`](#meeting_place_drift_repository---v001-dev22)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.22`

---

#### `meeting_place_chat` - `v0.0.1-dev.21`

 - **FIX**: ephemeral usage and log DIDComm problem report details (#47).

#### `meeting_place_core` - `v0.0.1-dev.20`

 - **FIX**: ephemeral usage and log DIDComm problem report details (#47).

#### `meeting_place_mediator` - `v0.0.1-dev.12`

 - **FIX**: ephemeral usage and log DIDComm problem report details (#47).


## 2026-01-08

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_mediator` - `v0.0.1-dev.11`](#meeting_place_mediator---v001-dev11)
 - [`meeting_place_core` - `v0.0.1-dev.19`](#meeting_place_core---v001-dev19)
 - [`meeting_place_chat` - `v0.0.1-dev.20`](#meeting_place_chat---v001-dev20)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.21`](#meeting_place_drift_repository---v001-dev21)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_core` - `v0.0.1-dev.19`
 - `meeting_place_chat` - `v0.0.1-dev.20`
 - `meeting_place_drift_repository` - `v0.0.1-dev.21`

---

#### `meeting_place_mediator` - `v0.0.1-dev.11`

 - **FIX**: convert ephemeral to string (#46).


## 2026-01-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.18`](#meeting_place_core---v001-dev18)
 - [`meeting_place_chat` - `v0.0.1-dev.19`](#meeting_place_chat---v001-dev19)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.20`](#meeting_place_drift_repository---v001-dev20)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.19`
 - `meeting_place_drift_repository` - `v0.0.1-dev.20`

---

#### `meeting_place_core` - `v0.0.1-dev.18`

 - **FIX**: handle update ACL error gracefully on leaving channel if mediator is not reachable (#43).


## 2025-12-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.18`](#meeting_place_chat---v001-dev18)
 - [`meeting_place_control_plane` - `v0.0.1-dev.11`](#meeting_place_control_plane---v001-dev11)
 - [`meeting_place_core` - `v0.0.1-dev.17`](#meeting_place_core---v001-dev17)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.19`](#meeting_place_drift_repository---v001-dev19)
 - [`meeting_place_mediator` - `v0.0.1-dev.10`](#meeting_place_mediator---v001-dev10)

---

#### `meeting_place_chat` - `v0.0.1-dev.18`

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).

#### `meeting_place_control_plane` - `v0.0.1-dev.11`

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).

#### `meeting_place_core` - `v0.0.1-dev.17`

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).
 - **FIX**: handle notify-channel error gracefully (#36).

#### `meeting_place_drift_repository` - `v0.0.1-dev.19`

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).

#### `meeting_place_mediator` - `v0.0.1-dev.10`

 - **FIX**: protocol alignment with standard; replace vCard by contactCard (#42).


## 2025-12-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.16`](#meeting_place_core---v001-dev16)
 - [`meeting_place_mediator` - `v0.0.1-dev.9`](#meeting_place_mediator---v001-dev9)
 - [`meeting_place_chat` - `v0.0.1-dev.17`](#meeting_place_chat---v001-dev17)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.18`](#meeting_place_drift_repository---v001-dev18)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.17`
 - `meeting_place_drift_repository` - `v0.0.1-dev.18`

---

#### `meeting_place_core` - `v0.0.1-dev.16`

 - **FIX**: handle notify-channel error gracefully (#36).
 - **FIX**: add expectedMessageWrappingTypes to MeetingPlaceCoreSDKOptions (#35).

#### `meeting_place_mediator` - `v0.0.1-dev.9`

 - **FIX**: add expectedMessageWrappingTypes to MeetingPlaceCoreSDKOptions (#35).


## 2025-12-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.16`](#meeting_place_chat---v001-dev16)
 - [`meeting_place_core` - `v0.0.1-dev.15`](#meeting_place_core---v001-dev15)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.17`](#meeting_place_drift_repository---v001-dev17)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.17`

---

#### `meeting_place_chat` - `v0.0.1-dev.16`

 - **FIX**: handle notification errors when sending messages (#32).

#### `meeting_place_core` - `v0.0.1-dev.15`

 - **FIX**: handle notification errors when sending messages (#32).


## 2025-12-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.14`](#meeting_place_core---v001-dev14)
 - [`meeting_place_chat` - `v0.0.1-dev.15`](#meeting_place_chat---v001-dev15)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.16`](#meeting_place_drift_repository---v001-dev16)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.15`
 - `meeting_place_drift_repository` - `v0.0.1-dev.16`

---

#### `meeting_place_core` - `v0.0.1-dev.14`

 - **FIX**: expose method to retrieve DID manager from DID (#30).


## 2025-11-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.14`](#meeting_place_chat---v001-dev14)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.15`](#meeting_place_drift_repository---v001-dev15)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.15`

---

#### `meeting_place_chat` - `v0.0.1-dev.14`

 - **FIX**: get latest version of channel entity on ChatSDK before updating (#28).


## 2025-11-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.13`](#meeting_place_chat---v001-dev13)
 - [`meeting_place_control_plane` - `v0.0.1-dev.10`](#meeting_place_control_plane---v001-dev10)
 - [`meeting_place_core` - `v0.0.1-dev.13`](#meeting_place_core---v001-dev13)
 - [`meeting_place_mediator` - `v0.0.1-dev.8`](#meeting_place_mediator---v001-dev8)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.14`](#meeting_place_drift_repository---v001-dev14)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.14`

---

#### `meeting_place_chat` - `v0.0.1-dev.13`

 - **FIX**: upgrade to DIDComm v2.3.0; handle message deletion in mediator SDK (#26).

#### `meeting_place_control_plane` - `v0.0.1-dev.10`

 - **FIX**: upgrade to DIDComm v2.3.0; handle message deletion in mediator SDK (#26).

#### `meeting_place_core` - `v0.0.1-dev.13`

 - **FIX**: upgrade to DIDComm v2.3.0; handle message deletion in mediator SDK (#26).

#### `meeting_place_mediator` - `v0.0.1-dev.8`

 - **FIX**: upgrade to DIDComm v2.3.0; handle message deletion in mediator SDK (#26).


## 2025-11-17

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.12`](#meeting_place_chat---v001-dev12)
 - [`meeting_place_control_plane` - `v0.0.1-dev.9`](#meeting_place_control_plane---v001-dev9)
 - [`meeting_place_core` - `v0.0.1-dev.12`](#meeting_place_core---v001-dev12)
 - [`meeting_place_mediator` - `v0.0.1-dev.7`](#meeting_place_mediator---v001-dev7)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.13`](#meeting_place_drift_repository---v001-dev13)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.13`

---

#### `meeting_place_chat` - `v0.0.1-dev.12`

 - **FIX**: use latest ssi version v2.17.1 (#23).

#### `meeting_place_control_plane` - `v0.0.1-dev.9`

 - **FIX**: use latest ssi version v2.17.1 (#23).

#### `meeting_place_core` - `v0.0.1-dev.12`

 - **FIX**: use latest ssi version v2.17.1 (#23).

#### `meeting_place_mediator` - `v0.0.1-dev.7`

 - **FIX**: use latest ssi version v2.17.1 (#23).


## 2025-11-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.11`](#meeting_place_chat---v001-dev11)
 - [`meeting_place_core` - `v0.0.1-dev.11`](#meeting_place_core---v001-dev11)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.12`](#meeting_place_drift_repository---v001-dev12)

---

#### `meeting_place_chat` - `v0.0.1-dev.11`

 - **FIX**: allow offer acceptance if existing offer is finalised or if channel is not inaugurated (#18).

#### `meeting_place_core` - `v0.0.1-dev.11`

 - **FIX**: allow offer acceptance if existing offer is finalised or if channel is not inaugurated (#18).

#### `meeting_place_drift_repository` - `v0.0.1-dev.12`

 - **FIX**: allow offer acceptance if existing offer is finalised or if channel is not inaugurated (#18).


## 2025-11-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.10`](#meeting_place_chat---v001-dev10)
 - [`meeting_place_control_plane` - `v0.0.1-dev.8`](#meeting_place_control_plane---v001-dev8)
 - [`meeting_place_core` - `v0.0.1-dev.10`](#meeting_place_core---v001-dev10)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.11`](#meeting_place_drift_repository---v001-dev11)
 - [`meeting_place_mediator` - `v0.0.1-dev.6`](#meeting_place_mediator---v001-dev6)

---

#### `meeting_place_chat` - `v0.0.1-dev.10`

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).

#### `meeting_place_control_plane` - `v0.0.1-dev.8`

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).

#### `meeting_place_core` - `v0.0.1-dev.10`

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).

#### `meeting_place_drift_repository` - `v0.0.1-dev.11`

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).

#### `meeting_place_mediator` - `v0.0.1-dev.6`

 - **FIX**: apply configured retry count and return network_error code in case of connection error (#16).


## 2025-11-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_control_plane` - `v0.0.1-dev.7`](#meeting_place_control_plane---v001-dev7)
 - [`meeting_place_core` - `v0.0.1-dev.9`](#meeting_place_core---v001-dev9)
 - [`meeting_place_chat` - `v0.0.1-dev.9`](#meeting_place_chat---v001-dev9)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.10`](#meeting_place_drift_repository---v001-dev10)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.9`
 - `meeting_place_drift_repository` - `v0.0.1-dev.10`

---

#### `meeting_place_control_plane` - `v0.0.1-dev.7`

 - **FIX**: update connection offer if it exists when accepting group offer (#14).

#### `meeting_place_core` - `v0.0.1-dev.9`

 - **FIX**: update connection offer if it exists when accepting group offer (#14).


## 2025-11-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.8`](#meeting_place_chat---v001-dev8)
 - [`meeting_place_control_plane` - `v0.0.1-dev.6`](#meeting_place_control_plane---v001-dev6)
 - [`meeting_place_core` - `v0.0.1-dev.8`](#meeting_place_core---v001-dev8)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.9`](#meeting_place_drift_repository---v001-dev9)
 - [`meeting_place_mediator` - `v0.0.1-dev.5`](#meeting_place_mediator---v001-dev5)

---

#### `meeting_place_chat` - `v0.0.1-dev.8`

 - **DOCS**: added Meeting Place banner per SDK (#15).
 - **DOCS**: updated readme and pubspec desc (#13).

#### `meeting_place_control_plane` - `v0.0.1-dev.6`

 - **DOCS**: added Meeting Place banner per SDK (#15).

#### `meeting_place_core` - `v0.0.1-dev.8`

 - **DOCS**: added Meeting Place banner per SDK (#15).
 - **DOCS**: updated readme and pubspec desc (#13).

#### `meeting_place_drift_repository` - `v0.0.1-dev.9`

 - **DOCS**: added Meeting Place banner per SDK (#15).

#### `meeting_place_mediator` - `v0.0.1-dev.5`

 - **DOCS**: added Meeting Place banner per SDK (#15).


## 2025-11-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.7`](#meeting_place_chat---v001-dev7)
 - [`meeting_place_control_plane` - `v0.0.1-dev.5`](#meeting_place_control_plane---v001-dev5)
 - [`meeting_place_core` - `v0.0.1-dev.7`](#meeting_place_core---v001-dev7)
 - [`meeting_place_mediator` - `v0.0.1-dev.4`](#meeting_place_mediator---v001-dev4)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.8`](#meeting_place_drift_repository---v001-dev8)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.8`

---

#### `meeting_place_chat` - `v0.0.1-dev.7`

 - **FIX**: update group on Chat SDK instance handling message (#12).
 - **DOCS**: updated readme and pubspec desc (#13).

#### `meeting_place_control_plane` - `v0.0.1-dev.5`

 - **DOCS**: updated readme and pubspec desc (#13).

#### `meeting_place_core` - `v0.0.1-dev.7`

 - **FIX**: update group on Chat SDK instance handling message (#12).
 - **DOCS**: updated readme and pubspec desc (#13).

#### `meeting_place_mediator` - `v0.0.1-dev.4`

 - **DOCS**: updated readme and pubspec desc (#13).


## 2025-10-30

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.6`](#meeting_place_chat---v001-dev6)
 - [`meeting_place_core` - `v0.0.1-dev.6`](#meeting_place_core---v001-dev6)
 - [`meeting_place_mediator` - `v0.0.1-dev.3`](#meeting_place_mediator---v001-dev3)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.7`](#meeting_place_drift_repository---v001-dev7)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.7`

---

#### `meeting_place_chat` - `v0.0.1-dev.6`

 - **FEAT**: add retry logic to control plane event handlers to prevent race conditions (#9).

#### `meeting_place_core` - `v0.0.1-dev.6`

 - **FEAT**: add retry logic to control plane event handlers to prevent race conditions (#9).

#### `meeting_place_mediator` - `v0.0.1-dev.3`

 - **FEAT**: add retry logic to control plane event handlers to prevent race conditions (#9).


## 2025-10-29

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.5`](#meeting_place_chat---v001-dev5)
 - [`meeting_place_control_plane` - `v0.0.1-dev.4`](#meeting_place_control_plane---v001-dev4)
 - [`meeting_place_core` - `v0.0.1-dev.5`](#meeting_place_core---v001-dev5)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.6`](#meeting_place_drift_repository---v001-dev6)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.6`

---

#### `meeting_place_chat` - `v0.0.1-dev.5`

 - **FIX**: connection flow issues and add matchesType for event type checkin (#8).

#### `meeting_place_control_plane` - `v0.0.1-dev.4`

 - **FIX**: connection flow issues and add matchesType for event type checkin (#8).

#### `meeting_place_core` - `v0.0.1-dev.5`

 - **FIX**: connection flow issues and add matchesType for event type checkin (#8).


## 2025-10-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.4`](#meeting_place_chat---v001-dev4)
 - [`meeting_place_control_plane` - `v0.0.1-dev.3`](#meeting_place_control_plane---v001-dev3)
 - [`meeting_place_core` - `v0.0.1-dev.4`](#meeting_place_core---v001-dev4)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.5`](#meeting_place_drift_repository---v001-dev5)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.5`

---

#### `meeting_place_chat` - `v0.0.1-dev.4`

 - **FIX**: ensure offer description is passed and required; clean up misleading log (#7).

#### `meeting_place_control_plane` - `v0.0.1-dev.3`

 - **FIX**: ensure offer description is passed and required; clean up misleading log (#7).

#### `meeting_place_core` - `v0.0.1-dev.4`

 - **FIX**: ensure offer description is passed and required; clean up misleading log (#7).


## 2025-10-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_drift_repository` - `v0.0.1-dev.4`](#meeting_place_drift_repository---v001-dev4)

---

#### `meeting_place_drift_repository` - `v0.0.1-dev.4`

 - **FIX**: expose drift in memory databases (#6).


## 2025-10-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_core` - `v0.0.1-dev.3`](#meeting_place_core---v001-dev3)
 - [`meeting_place_chat` - `v0.0.1-dev.3`](#meeting_place_chat---v001-dev3)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.3`](#meeting_place_drift_repository---v001-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_chat` - `v0.0.1-dev.3`
 - `meeting_place_drift_repository` - `v0.0.1-dev.3`

---

#### `meeting_place_core` - `v0.0.1-dev.3`

 - **FIX**: generate DID for OOB flow even when DID is provided during creation  (#5).


## 2025-10-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.2`](#meeting_place_chat---v001-dev2)
 - [`meeting_place_control_plane` - `v0.0.1-dev.2`](#meeting_place_control_plane---v001-dev2)
 - [`meeting_place_core` - `v0.0.1-dev.2`](#meeting_place_core---v001-dev2)
 - [`meeting_place_mediator` - `v0.0.1-dev.2`](#meeting_place_mediator---v001-dev2)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.2`](#meeting_place_drift_repository---v001-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `meeting_place_drift_repository` - `v0.0.1-dev.2`

---

#### `meeting_place_chat` - `v0.0.1-dev.2`

 - **FIX**: improve pub.dev score by resolving analysis issues and updating example links (#4).

#### `meeting_place_control_plane` - `v0.0.1-dev.2`

 - **FIX**: improve pub.dev score by resolving analysis issues and updating example links (#4).

#### `meeting_place_core` - `v0.0.1-dev.2`

 - **FIX**: improve pub.dev score by resolving analysis issues and updating example links (#4).

#### `meeting_place_mediator` - `v0.0.1-dev.2`

 - **FIX**: improve pub.dev score by resolving analysis issues and updating example links (#4).


## 2025-10-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`meeting_place_chat` - `v0.0.1-dev.1`](#meeting_place_chat---v001-dev1)
 - [`meeting_place_control_plane` - `v0.0.1-dev.1`](#meeting_place_control_plane---v001-dev1)
 - [`meeting_place_core` - `v0.0.1-dev.1`](#meeting_place_core---v001-dev1)
 - [`meeting_place_drift_repository` - `v0.0.1-dev.1`](#meeting_place_drift_repository---v001-dev1)
 - [`meeting_place_mediator` - `v0.0.1-dev.1`](#meeting_place_mediator---v001-dev1)

---

#### `meeting_place_chat` - `v0.0.1-dev.1`

 - **FIX**: use proper dev version format (#3).

#### `meeting_place_control_plane` - `v0.0.1-dev.1`

 - **FIX**: use proper dev version format (#3).

#### `meeting_place_core` - `v0.0.1-dev.1`

 - **FIX**: use proper dev version format (#3).
 - **FIX**: make core package public (#2).

#### `meeting_place_drift_repository` - `v0.0.1-dev.1`

 - **FIX**: use proper dev version format (#3).

#### `meeting_place_mediator` - `v0.0.1-dev.1`

 - **FIX**: use proper dev version format (#3).

