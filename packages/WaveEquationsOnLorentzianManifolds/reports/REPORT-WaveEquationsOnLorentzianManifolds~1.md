Triage (claude) of REPORT-WaveEquationsOnLorentzianManifolds~1 at d72692a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md` at
main, §1.1 (Layer 1), the anchor is the first sentence of the item "Characteristic covectors"
(line 129), unchanged since the commit the reporter read. Its hypotheses are:

- Conventions, "Bundles and operators" (line 72): `E → M` is a smooth real or complex vector bundle
  "of finite rank". Rank 0 is not excluded there.
- Layer 1 preamble (lines 114–115): `E → M` is "a smooth vector bundle", with no further condition.
- §1.1 definition: `P` is normally hyperbolic if `σ(P)(ξ) = −g⁻¹(ξ, ξ) Id_E` for every covector `ξ`.

A search of the README for "rank", "nonzero" and "nontrivial" finds no place where `E` is required
to have positive rank. `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean` pins only
`isLorentzian_dualForm` for Layer 1 (a statement about bilinear forms, with no bundle), so no pinned
statement is affected.

**Counterexample, worked by hand.** Let `E` be the rank-0 bundle over any Lorentzian `(M, g)`. Its
only section is 0, its only differential operator is `P = 0`, and `σ(P)(ξ)` is the map `0 → 0`,
which equals `−g⁻¹(ξ, ξ) Id_E` for every `ξ`; so `P` is normally hyperbolic in the sense of §1.1.
The map `0 → 0` is invertible for every `ξ`. Hence:

- "Characteristic covectors": for a null `ξ` (for instance `ξ = dt + dx¹` on Minkowski space),
  `σ(P)(ξ)` is invertible while `g⁻¹(ξ, ξ) = 0`. The direction "invertible ⇒ `g⁻¹(ξ, ξ) ≠ 0`"
  fails. The direction "`g⁻¹(ξ, ξ) ≠ 0` ⇒ invertible" holds in every rank (a nonzero scalar times the
  identity).
- "Characteristic hypersurfaces": `σ(P)(du)` is invertible at every point, so no nonempty `S` is
  characteristic, while the light cone `{t − |x| = 0}`, `x ≠ 0`, has `g⁻¹(du, du) = 0` and is null.
  Both equivalences of the item fail, and so does its last clause, that the level sets of an optical
  function are characteristic. The clause "spacelike hypersurfaces are nowhere characteristic" holds
  in every rank.

**Proof with the hypothesis.** If the fibre `E_x` is nonzero, pick `v ≠ 0` in it; when
`g⁻¹(ξ, ξ) = 0` the symbol is the zero map and kills `v`, so it is not injective. With the converse
above this gives the equivalence, and the hypersurface statements follow from it as in the
roadmap's route. `M` is connected by the Conventions, so the rank is constant and "nonzero rank" is
the same as "every fibre is nonzero".

**The route paragraph** of §1.1 says only "`σ(P)(ξ)` is a scalar multiple of the identity"; the step
from "the scalar is 0" to "not invertible" is where a nonzero fibre is used, and it is not stated.

**Declarations named by the report.** They are newer than the pinned Tau Ceti (not found in the
pin). I read them in the merged commit `86e9f59` of `TauCetiProject/TauCeti`, as data, in
`TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.lean`:

- `IsNormallyHyperbolic.sectionPrincipalSymbol_bijective_iff_dualForm_ne_zero` carries
  `[Nontrivial (V x)]` and states `Bijective (σ(P)(ξ)) ↔ g⁻¹(ξ, ξ) ≠ 0`.
- `IsNormallyHyperbolic.isCharacteristicHypersurface_iff_isNullHypersurface` and
  `IsNormallyHyperbolic.isCharacteristicHypersurface_level_iff` sit under `[Nontrivial F₀]` (`F₀`
  the model fibre), the first also for a hypersurface through interior points only, the second on a
  manifold without boundary.
- `sectionPrincipalSymbol_bijective_of_forall_isSpacelike` (spacelike hypersurfaces) has no
  nontriviality hypothesis; its proof splits on the fibre being zero.

These statements agree with the correction below. The verdict rests on the counterexample and
proof above, not on the names.

**Why this is not a convention the roadmap may choose.** The roadmap does not say that bundles have
positive rank; "finite rank" includes 0, and the supplier's bundles (SmoothBundlesConnections
Layer 2) do too. The statement is right in substance and false in the rank-0 case.

From the reporter I take only the pointer to the rank-0 case and the location of the declarations.

## Correction

All in `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`, Layer 1, §1.1. No item is
deleted; `Suggested.lean` needs no change.

- **Characteristic covectors.** Restate as: if `g⁻¹(ξ, ξ) ≠ 0` then `σ(P)(ξ)` is invertible; if `E`
  has nonzero rank, `σ(P)(ξ)` is invertible exactly when `g⁻¹(ξ, ξ) ≠ 0`. The second sentence of the
  item (on `ker ξ` being null or spacelike) is unchanged.
- **Characteristic hypersurfaces.** Keep the definition. Restate the results as: if `E` has nonzero
  rank, `S` is characteristic for `P` if and only if `g⁻¹(du, du) = 0` on `S`, if and only if `S` is
  a null hypersurface in the sense of LorentzianGeometry §4.2; in particular the level sets of an
  optical function are then characteristic. Spacelike hypersurfaces are nowhere characteristic, in
  any rank.
- **Route.** After "`σ(P)(ξ)` is a scalar multiple of the identity", say that it is therefore
  invertible when the scalar is nonzero, and not invertible when the scalar is zero and the fibre is
  nonzero.
- Optionally add a check to §1.1: over the rank-0 bundle `P = 0` is normally hyperbolic and every
  symbol is invertible, so no hypersurface is characteristic although the light cone is null; the
  rank hypothesis is used.

The same phrase recurs without the hypothesis in two summaries of the same file, which should be
read with it: the opening paragraph ("characteristic hypersurfaces are the null hypersurfaces",
line 7) and "Scope and ownership" ("equivalence of characteristic and null hypersurfaces", line
1473). Adding "on bundles of nonzero rank" to either is enough; neither is a separate target.
