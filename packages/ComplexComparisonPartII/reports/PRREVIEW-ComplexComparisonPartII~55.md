# Review of ComplexComparisonPartII (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `a918dfc`: two `*Needs:*` lines (C3.2d.2 and the current calculus of C5.4), both brought in from `main` by the merge. Accepted: each of the two new citations names the section that states what is used (SchemeAndStackFoundations §1.14a for `spaceFppfDescent`, ComplexKahlerGeometry §5.11 for the action of differential operators on distributions), no statement changed, and the file elaborates. There is no finding; the two small corrections and the format note of the previous review stand unrepaired, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contract places `TauCeti.leviForm` in a module that the pinned Tau Ceti does not have

A reader who follows the entry "Levi forms, used by C5.4a and C7.2" under *From Tau Ceti (pinned)* (README line 6579) to "`TauCeti.leviForm` in `TauCeti.Analysis.Complex.LeviForm`" finds no such module: at the pin, `TauCeti/Analysis/Complex/LeviForm/` is a directory, and `leviForm` is declared in `TauCeti/Analysis/Complex/LeviForm/Basic.lean`, which `Suggested.lean` imports (line 5).

Write `TauCeti.Analysis.Complex.LeviForm.Basic` in that entry.

## C02 — The description's list of corrected `*Needs:*` lines omits C3.2d.3 of this roadmap

The paragraph "Corrections to `*Needs:*` lines" of the description names eight sections in other roadmaps. Against `main`, this head also changes the `*Needs:*` line of C3.2d.3 here (README line 1787): SchemeAndStackFoundations §1.20 "(properness from DVR lifts)" is replaced by Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`. The description does not say that a supplier citation of an existing section of this roadmap was dropped.

Add to that paragraph, for instance: "ComplexComparisonPartII C3.2d.3 (the valuative criterion is Mathlib's `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`, which needs no Noetherian base, in place of SchemeAndStackFoundations §1.20)". The two lines changed since the previous review need no sentence: they are `main`'s text, and the folder's difference from `main` is as before (1583 insertions, 39 deletions).

## N01 — "Given the continuity of evaluation, both are Hilbert-space theory" (C7.9, line 5539)

Separability does not come from the continuity of evaluation: it is inherited from the ambient `L²(B, e^{−φ}dλ)`. The sentence could read "separability is inherited from `L²`; the kernel identity is Parseval for the evaluation functional".

## Previous findings

The previous report had no finding; its three remarks are accounted for.

- C01 (module of `TauCeti.leviForm`) — not repaired: "`TauCeti.leviForm` in `TauCeti.Analysis.Complex.LeviForm`" (line 6579); written again as C01.
- C02 (description omits C3.2d.3) — not repaired: the description's paragraph on corrected `*Needs:*` lines still names no section of this roadmap; written again as C02.
- N01 (C7.9, "both are Hilbert-space theory") — not repaired: the sentence stands at line 5539; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| C3.2d.2 `relative_picard_algebraicSpace`, descent step against SchemeAndStackFoundations §1.14a | covering `{X → B}` of the proof (one member); `X = B`; `X = B ⊔ B` | one member: `∐ F_i = F_1`, so §1.14a's coproduct condition holds; `X = B`: relative sheaf trivial, the space `B`; `B ⊔ B`: `f_*O_X` has rank 2, hypothesis fails | §1.14a's first clause covers the use; the old §1.2 states `quasiFiniteDescent`, not this |
| C5.4 current calculus, `*Needs:*` against ComplexKahlerGeometry §5.11 (K5a.DistributionalAction) | `∂/∂x` on the Heaviside function on ℝ by the density transpose | `⟨H′, φ⟩ = −∫₀^∞ φ′ = φ(0)`, so `H′ = δ`, the supplier's own example ("the delta and its derivatives on ℝ") | §5.11 states the operator action; §5.1 (K5a) the carriers |

The rows of the previous review, of `a918dfc`, stand for every other statement: no statement, Check or Lean declaration changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C3.2d.2 | SchemeAndStackFoundations §1.14a `spaceFppfDescent` | yes | yes | an fppf sheaf that is an algebraic space fppf-locally on the base is one (Stacks 04SK) |
| C3.2d.2 | SchemeAndStackFoundations §§1.3, 1.8, 1.9 | yes | yes | algebraic-space predicate, local properties of morphisms, separation |
| C3.2d.2 | SchemeAndStackFoundations §1.20 `setoid_criterion` | yes | yes | trivial inertia gives an algebraic space |
| C3.2d.2 | AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardSheaf`, `relativePicardBaseChange` | yes | yes | |
| C3.2d.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a `sectionPicardSplit` | yes | yes | split exactness with a section and universal functions |
| C3.2d.2 | AlgebraicModuliForArithmeticGeometry §7.3 `rigidification_gm_torsor` | yes | yes | |
| C5.4 | ComplexKahlerGeometry K5a (§5.1) | yes | yes | `BundleTest`, `BundleDistribution`, density bundle |
| C5.4 | ComplexKahlerGeometry K5a.DistributionalAction (§5.11) | yes | yes | action of differential operators on §5.1's distributions; on `main` and at this head |
| C5.4 | DifferentialGeometry Layers 0–2 and 5 | yes | yes | forms, exterior derivative, orientation, integration and Stokes |
| C5.4 | GeometricCurrents G1 (test-form identification, dual equivalence, boundary and mass) | yes | yes | untouched by the change; G1 defines `TestForm k M` as K5a's `BundleTest(V_k* ⊗ D)`, the dual equivalence with `BundleDistribution(V_k)`, boundary by the dual exterior derivative, and mass |
| C5.4 | CharacteristicClasses C1.5, C3 and C4.1–C4.2 | yes | yes | untouched; §1.5 fixes the line class with `O(−1)` pairing to −1 on `CP¹` and its comparison with B6, §3 the Chern classes, §4.1 connection independence, §4.2 the rank-one singular/de Rham comparison with Chern form `(i/2π)F` |
| C5.4 | SmoothBundlesConnections B6.2 | yes | yes | untouched; `c₁` by the exponential connecting map on the transition cocycle, with the dual-character sign fixed there |
| C5.4 | SchemeAndStackFoundations §§5.1–5.3 and 5.6 | yes | yes | untouched; Chow groups and degrees (5.1), pushforward and pullback (5.2), the first Chern class (5.3), intersection products on smooth varieties (5.6) |
| C5.4 | AlgebraicModuliForArithmeticGeometry §1.1 | yes | yes | untouched; `P_S(E)` with the tautological quotient `π*E → O(1)` |

- Changed passages: 2 `*Needs:*` lines (README lines 1769 and 3046–3048); both are identical to `main`'s text, which the merge brought in. Against `main` the folder's change is unchanged in size: 1583 insertions, 39 deletions; 0 layers or headings removed.
- Cross-roadmap citations resolved: 9 rows above, all found at this head (SchemeAndStackFoundations is `main`'s text; ComplexKahlerGeometry and AlgebraicModuliForArithmeticGeometry are this pull request's own folders).
- Library at the pin: `TauCeti/Analysis/Complex/LeviForm/Basic.lean` holds `leviForm`; no file `TauCeti/Analysis/Complex/LeviForm.lean` (C01).
- Source locators: none in the changed lines; the seeded sample has no target in them. The Demailly locators of the C5.4 paragraph whose `*Needs:*` line changed were read in the previous review and are untouched.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; the file is unchanged since `a918dfc`.
- Dependency check: `depcheck: 37 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Files outside the pull request's roadmap folders: none changed against `main`; those changed since `a918dfc` are `main`'s, brought in by the merge.
- Pull request text: read against this head; one omission (C02), as before. The description as quoted to this review is cut off after its first part; the paragraph C02 concerns is quoted in full.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry and RealAnalyticGeometry in the previous review; the change touches no owned object, so nothing shared beyond what that review records (plurisubharmonic functions, multiplier ideals and the `L²` theorems owned here). No open pull request drops an id cited here, and none of the open pull requests that conflict with this one does so in this folder.

Source independence: changed passages only; 2 passages compared (two `*Needs:*` lines, which cite roadmap sections and no source), none shared; largest share Demailly's two books (demailly-agbook and demailly-analytic-methods), as in the previous review; arrangement not compared again: no layer added, removed or reordered.

Research link: Layer C7 states the `L²` theory that current work on multiplier ideals and positivity uses: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's constant (2013), Nadel 1990, Demailly 1992, Siu 1974, Guan–Zhou 2015. Rests on the README's references and on *Analytic Methods*.

## Not verifiable

- Nothing in the changed passages. The sources the previous review could not read (Błocki 2013, Fornæss–Narasimhan 1980, Hörmander's *Introduction*, Lazarsfeld I–II, Guan–Zhou 2015 in print, and those cited by locator only) remain as listed there.

## Source issues

- none

## For the human reviewers

- none
