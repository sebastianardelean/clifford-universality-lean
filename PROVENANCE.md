# Upstream proof provenance

This directory contains the Lean sources of Abdullah Almanei's
`clifford-universality-lean`, supporting Palsberg, Huang, and Almanei,
*Distance-Independent Universality of Clifford+T* (2026).

- Repository: https://github.com/AbdullahAlmanei/clifford-universality-lean
- Source commit: `19ca37bc184a8df6005178787f49eec88cf580e5`
- Paper: https://arxiv.org/abs/2610.03364
- Original toolchain: Lean `v4.30.0-rc1`
- Host toolchain: the version pinned by `qrc-proof/lean-toolchain`

The upstream README is preserved as `README.upstream.md`. The upstream
checkout supplied no LICENSE file; no new license is asserted here. This is
attributed upstream source, not a claim of authorship by the QRC project.

## Local changes

The copied sources are ported to Lean `v4.37.0-rc2` and its matching Mathlib:

- Explicit public module/import/section declarations, updated import paths,
  renamed continuity/integrality APIs, and public visibility for helpers used
  by public definitions.
- Updated matrix unfolding, conjugate-transpose, column/inner-product, and
  cast simplifications, plus removal of tactics whose goals now close earlier.
- Local elaborator transparency compatibility settings and larger recursion,
  heartbeat, and synthesis limits where the new toolchain needs them. These
  do not disable kernel checking or add axioms.
- The one- and two-qubit placement structures now require power-of-two idle
  factors, identity computational-basis permutation, and `PlacementShape`:
  a top contiguous placement or its lift by an idle leading qubit. Every
  placement constructed in the synthesis proof satisfies these stronger
  conditions. The entire upstream `TwoControl.Top100` target builds with
  these strengthened gate predicates.
- Added trivial identity-reindex/cast and block-adjoint helper lemmas used
  by the port. No density statement is replaced by an assumption.

The QRC interface uses `clifford_t_is_universal_projective` from
`TwoControl/Clifford/Universal/ProjectiveMainTheorem.lean`. QRC supplies its
own fully proved `operatorProjectiveDistance` and compiles every admitted
placement to named-wire H/T/CNOT. The binary index equivalence, tensor gate
semantics, chronological circuit order, common phase, and Euclidean operator
bound are checked in QRC's bridge modules. The original, less restrictive
arbitrary-basis-permutation gate predicate is not used as a physical gate set.

QRC's `Audit.lean` prints the axioms of its resulting unconditional density
and controlled-universality theorems. This package's `Audit.lean` inspects
the exported upstream density theorems. Only Lean's foundational `propext`,
`Classical.choice`, and `Quot.sound` should occur; `sorryAx` and custom
universality axioms must not occur.

## Lake dependency packaging

This adapted source is packaged as `clifford-universality-lean` version
`0.2.0`, exporting `TwoControl` with Mathlib pinned to `v4.37.0-rc2`.
The original blueprint sources are retained for attribution and reference.
Optional `checkdecls`/`doc-gen4` dependencies and the blueprint deployment
workflow are omitted from this library package. Lean CI builds the library
and runs its theorem-axiom audit. These packaging changes do not modify any
Lean theorem beyond the compatibility and placement changes described above.
