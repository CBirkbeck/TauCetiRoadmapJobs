# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3459 at ca89708)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `0ae9dc4`. The change replaces the divisibility-based definition of abelian schemes in 4.1 by AbelianSchemesAndArithmeticModuli §A0.1 and keeps divisibility as an equivalent criterion; the criterion is true in both directions, the three supplier citations resolve on main and at the supplier's open revision, no layer or item is removed, and the dependency check is clean, so the folder is accepted. There are two small corrections and no format notes, none blocking: the Tau Ceti structure the new text calls "existing" is on Tau Ceti's main branch but not at the revision pinned here, and the description repeats that wording. Nothing is left for a human to decide beyond the standing note on the main source.

## C01 — The structure `TauCeti.AlgebraicGeometry.AbelianScheme` is not in the pinned Tau Ceti, so "the existing Tau Ceti structure" is true only of Tau Ceti's main branch

In 4.1 (README lines 727–728) the new text says "Use the existing Tau Ceti structure `TauCeti.AlgebraicGeometry.AbelianScheme` throughout this roadmap." A reader working at the pins looks for it and finds nothing, and the same folder's `Suggested.lean` says the opposite in its module docstring (lines 23–27: Tau Ceti has abelian varieties over a field and isogenies of group schemes, and "neither has abelian schemes over a base"), which is the stated reason the universal theta family (7.4) is not stated there.

At the pinned revision of Tau Ceti (`2fd255d`, the `rev` of `lake-manifest.json`), `TauCeti/AlgebraicGeometry/` has the directory `AbelianVariety` and no `AbelianScheme`; the string `AbelianScheme` occurs in no file of the pinned package. On Tau Ceti's main branch the structure exists at `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` line 72, in namespace `TauCeti.AlgebraicGeometry`, with the fields `isProper`, `smooth`, `geometricallyConnected` of §A0.1; that file was added on 2026-11-21, after the pin. So the object and its name are right and only the claim about where it lives is ahead of the pin. The README already has a form of words for this (1.2, line 240; 5.4, line 1064; the library section, line 2747). The smallest change: "On Tau Ceti's main branch, later than the revision pinned here: the structure `TauCeti.AlgebraicGeometry.AbelianScheme` of §A0.1; this roadmap uses it throughout." The docstring of `Suggested.lean` then stays true as it stands.

## C02 — The description's sentence on the "existing" structure has the same slip

The description says "Use the AbelianSchemesAndArithmeticModuli roadmap's §A0.1 and the existing `TauCeti.AlgebraicGeometry.AbelianScheme` structure throughout instead." At this head's pins that structure is not available (C01). The text that would be right: "… §A0.1 and the structure `TauCeti.AlgebraicGeometry.AbelianScheme` that realises it on Tau Ceti's main branch (later than the revision pinned here) …". The rest of the description agrees with the head: one README file changed, no Lean declaration changed, the supplier list gained the line for §A0.1, §A1.2 (2), §A3.2 (1).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 definition: abelian scheme = §A0.1 (smooth, proper, geometrically connected fibres) | supplier §A0.1 on main (README line 144) and at the supplier's open revision (line 145); pinned Tau Ceti; Tau Ceti main | §A0.1 bundles `GrpObj`, `IsProper`, `Smooth`, `GeometricallyConnected`, no commutativity: matches. Pin: no structure. Main: structure at `Basic.lean` line 72 | definition correct; library claim ahead of the pin | C01 |
| 4.1 "group law is commutative by §A1.2 (2)" | supplier §A1.2 item (2), main line 316 | (2) reads: group law of `A` commutative, two structures with one zero section coincide | supported | none |
| 4.1 criterion, forward: abelian scheme ⇒ `[m]` surjective, `m ≠ 0` | §A3.2 (1); `g = 0` (`S → S`); `E`, `m = 2`; `m = −1` | rank `|m|^{2g}`: `g = 0` gives 1, `[m] = id`; `E`, `m = 2` gives 4; `m = −1` gives 1. Positive rank, finite flat ⇒ surjective | true | none |
| 4.1 criterion, converse: smooth proper commutative, every `[m]` surjective ⇒ geometric fibres connected | `(ℤ/2)_S`; `E × ℤ/2` over `k̄`; `E × (étale twist of ℤ/3)` over ℝ; empty `S`; `E/ℚ` on `ℚ`-points | `[2] = 0` on `ℤ/2`, image one point of two; `[2](E × ℤ/2) = E × {0}`; `[3]` kills the 3 geometric components; empty: both sides hold; `[2]` on `E(ℚ)` not onto, scheme map onto | true; scheme-level surjectivity is the right reading | none |
| 4.1 criterion: role of each hypothesis | `𝔾_m` (not proper); `μ_p/𝔽_p` (not smooth) | `𝔾_m`: `[m]` surjective, not an abelian scheme, excluded by properness; `μ_p`: `[p]` trivial, excluded either way | hypotheses used | none |
| 4.1 against its source | [ShortProof] `Lib/Shimura/AbelianScheme/Basic` line 70, at the cited commit | `New.IsAbelianScheme` extends smooth, proper, with `Surjective (m • 𝟙 A).left` for natural `m ≠ 0`: surjectivity of the scheme morphism; integers follow by `[−m] = [−1]∘[m]` | criterion is exactly the bridge to the source's carrier | none |
| 4.3 (untouched, affected): surjective locally quasi-finite homomorphism over a local ring is an isogeny; `[a]` an isogeny for `a ≠ 0` in `𝓞_E` | method line: `[N]` surjective for `N = Nm(a)` | before the change by definition; now by the criterion or §A3.2 (1), both in the *Needs* of 4.1, which 4.3 needs | still supported | none |
| 4.1 (a) (untouched, affected): base change of an abelian scheme | §A0.1 base-change API | §A0.1 gives base change with the three properties; (a) adds the induced `𝓞`-action; *Needs* line now cites §A0.1 for it | consistent | none |
| Frobenius' dimension formula in `Suggested.lean` (headline, untouched) | elaborated; type compared with README 1.2 (a), (c) | binders `FiniteDimensional`, `DiscreteTopology L`, `IsZLattice ℝ L` all present in the elaborated type; one `sorry` warning | unchanged by this pull request | none |

- Source locators checked against the text: 1 ([ShortProof] `Lib/Shimura/AbelianScheme/Basic`, the definition at line 70 and the module docstring lines 19–20). Of the seeded sample only 4.1 is changed and 4.2, 4.3 affected; the other twelve targets lie in untouched, unaffected text.
- Library declarations opened: pinned Tau Ceti `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean` line 95 (`AbelianVariety`, namespace `TauCeti.AlgebraicGeometry`); no `AbelianScheme` at the pin; Tau Ceti main `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` line 72.
- Cross-roadmap citations resolved: 3 (AbelianSchemesAndArithmeticModuli §A0.1, §A1.2 (2), §A3.2 (1)) on main and at the head of that roadmap's open revision; the relative link and its anchor `a01-abelian-schemes` resolve.
- Record: 10 layers at the merge base, 10 at the head, none removed or retitled; 4.1 keeps its id and subject, and the divisibility condition stays as a target.
- Dependency check: `depcheck: 35 roadmaps, 268 edges, 0 problem(s)`; no UPWARD or CYCLE line. The supplier is on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` (line 46). `#check`-level comparison: 1 declaration, no binder lost, nothing changed.
- Padding probe: not run; the pull request changes no Lean declaration and the single theorem is the headline of 1.2.
- Overlap check: read, for the changed object only (abelian schemes over a base and the divisibility criterion), AbelianSchemesAndArithmeticModuli on main and at its open revision, and searched GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, CohomologyOfFunctorsOnTestRings and every open roadmap's README for both; abelian schemes over a base are owned by AbelianSchemesAndArithmeticModuli §A0.1 and cited here; the criterion is stated nowhere else and is owned here. The scopes of the other close roadmaps were not reread, the change touching nothing else.

Source independence: changed passages only: 3 passages compared with 1 source ([ShortProof] `Lib/Shimura/AbelianScheme/Basic`) and with the supplier's §A0.1, §A1.2, §A3.2; none shared beyond the eight-word statement of the surjectivity condition, which the mathematics forces; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the roadmap supplies the Kuga–Sato towers over unitary Shimura-type bases from which Galois representations of eigenforms on definite unitary groups are cut out, compared in Layer 10 with the standard theory (Harris–Taylor 2001; Faltings–Chai 1990; Mumford 1966); README summary and references.

## Not verifiable

- Mumford1966: cited by locator only (no text held); the change does not touch a passage that cites it.

## Source issues

- none

## For the human reviewers

- **Scope / licence (standing, not changed here).** The roadmap's main source, [ShortProof], is a public Lean repository (GitHub reports Apache-2.0), not a refereed text; README References, line 2808. Locator shares were not counted in this review of a change.
