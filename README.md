# Clifford+T universality: QRC dependency fork

This fork adapts Abdullah Almanei's attributed Clifford+T formalization for
QRC's named-wire universality proof. It targets Lean and Mathlib
`v4.37.0-rc2` and exports the `TwoControl` Lean library as a Lake package.

The original development supports Palsberg, Huang, and Almanei,
*Distance-Independent Universality of Clifford+T* (2026).
The upstream README is preserved in [README.upstream.md](README.upstream.md).
The original authors retain attribution; this fork does not claim authorship
of the underlying universality proof or introduce a new license.

## Physical gate placements

The fork strengthens `OneQubitPlacement` and `TwoQubitPlacement` with
`PlacementShape`, power-of-two idle factors, and identity basis reindexing.
The recursive synthesis proof constructs only those physical placements.
This prevents arbitrary computational-basis permutations from being treated
as freely available physical qubit gates by downstream compilers.

The full `TwoControl` library remains kernel checked, including the
projective and concrete-distance universality results. No density axiom or
`sorry` replaces the analytic proof. See [PROVENANCE.md](PROVENANCE.md) for
the upstream commit and compatibility changes.

## Build and audit

```text
lake build
lake env lean Audit.lean
```

Only Mathlib is a package dependency. The preserved upstream blueprint is
historical source; its `checkdecls` and `doc-gen4` tooling is not required by
this library package.

Consumers should require this Git repository at an immutable commit and
import `TwoControl.Clifford.Universal.ProjectiveMainTheorem` or `TwoControl`.
