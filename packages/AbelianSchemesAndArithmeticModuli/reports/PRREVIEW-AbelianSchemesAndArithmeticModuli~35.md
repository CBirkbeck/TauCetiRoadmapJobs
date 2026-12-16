# Review of AbelianSchemesAndArithmeticModuli (pull request #6719 at e7aaa7a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 703 changed lines since `5f5a1c8`. The parent pull request #6292 has since merged into `main` (commit 7c87638). Main's README of this roadmap now holds every line this change adds, together with Layer A7 and the `m ≥ 1` repair to A6.39a. This head conflicts with `main` in five places of the README and has nothing to carry over. That is this round's only finding (R01, P1), so the mathematics of the copied sections was not reviewed again. There are no small corrections or format notes. The previous report's remarks now concern main's text, and one of them is already repaired there. Nothing is left for a human to decide.

## R01 (P1) — Everything this pull request changes in this folder is already on `main`, and `main` has more, so the head conflicts with `main` and the folder's change cannot merge

The parent pull request merged into `main` as commit 7c87638, after this branch was cut from 5f5a1c8. Approving the folder would approve a change that cannot be applied. Resolving the conflicts in this head's favour would delete main's Layer A7 sentences from How to read the build, Scope and ownership and the supplier contracts, and would undo the `m ≥ 1` repair in A6.39a.

I compared this head's README with main's at 79390ee. The twelve sections the change adds or alters are A0.4, A1.6a, A3.9, A4.5, A4.CR.7.2, A4.12, A6.25, A6.37, A6.39a, A6.41, A6.42 and A6.43. Eleven of them are character for character the same as on `main`, where they start at lines 310 to 4149. The twelfth is A6.39a, whose last Check on `main` reads "for `m ≥ 1`" (main line 3995; this head, line 3982). Of the 578 lines the change adds, 573 appear verbatim in main's README. The other five appear there too, with Layer A7 text appended or reflowed, or with that `m ≥ 1`. A trial merge of this head into `main` stops on content conflicts in five regions of this README: How to read the build, the last Check of A6.39a, Scope and ownership, the SchemeAndStackFoundations contract and the Tau Ceti contract. It also stops in the ArakelovGeometryAndAbelianHeights and FiniteFlatGroupsAndIntegralPadicHodgeTheory READMEs, which have their own reviews. Main defines two things this head lacks: Layer A7 (§§A7.1–A7.9) and the A7 sentence of the `Suggested.lean` module docstring. This head has nothing that `main` lacks.

The smallest change: merge `main` into the branch and take main's side in every conflict in this README. The folder's diff against `main` is then empty, and the folder drops out of the pull request. If the other folders are also on `main` already, the alternative is to close the pull request; that is the author's choice. Either way, the description no longer matches what happened. It says "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these hunks", and its merge-order paragraph says this pull request "can merge as soon as it is approved". The parent in fact merged first.

## Previous findings

The previous report was on the parent pull request, at 3f8e358.

- C01 (the rank `4m²` in the last Check of A6.39a needs `m ≥ 1`): not repaired at this head (line 3982). Main has the repair (main line 3995), and R01's repair brings it in.
- C02 (the parent's description did not name this part): moot, because the parent has merged.
- N01 (the locator for `ω_G` in A4.CR.7.2 does not cover "the same for every `n ≥ N`"), N04 (A6.39a gives no locator for the elliptic index convention) and the two notes on untouched text in A6.40 (its needs line, and "it is integral"): not repaired. The text is the same on `main`, so these now concern main's text and belong to a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Lines the change adds (base 5f5a1c8 → head) | each added line looked up in main's README at 79390ee | 578 added; 573 verbatim on main; 5 on main extended by A7 text or by "for `m ≥ 1`" | change contained in main | R01 |
| A0.4 Formal abelian schemes | head text against main | head line 297, main line 310; section diff empty | identical | R01 |
| A1.6a Isotrivial abelian schemes | head against main | head 545, main 558; diff empty | identical | R01 |
| A3.9 (pointer to A6.43) | head against main | head 1530, main 1543; diff empty | identical | R01 |
| A4.5 (locally constant height, ofFormalAbelian) | head against main | head 1847, main 1860; diff empty | identical | R01 |
| A4.CR.7.2 (`ω_G`, big site) | head against main | head 2001, main 2014; diff empty | identical | R01 |
| A4.12 (principal quasi-polarization) | head against main | head 2286, main 2299; diff empty | identical | R01 |
| A6.25 isIsotrivial_iff_genericFibre | head against main | head 3356, main 3369; diff empty | identical | R01 |
| A6.37 (needs A6.42) | head against main | head 3791, main 3804; diff empty | identical | R01 |
| A6.39a, last Check | `m = 0`: `π_*O_A` rank 1 against `4m² = 0`; `m = −1`: rank 0 against 4 | head 3982 lacks `m ≥ 1`; main 3995 has it | main repairs the previous C01 | R01 |
| A6.41 isIsogenyFactor_iff | head against main | head 4016, main 4029; diff empty | identical | R01 |
| A6.42 HasCM | head against main | head 4056, main 4069; diff empty | identical | R01 |
| A6.43 LocalizedHom.adjoint | head against main | head 4136, main 4149; diff empty | identical | R01 |
| Trial merge of head into main | three-way merge from 5f5a1c8 | 5 conflict regions in this README (How to read, A6.39a, Scope, two contracts); 2 more READMEs conflict | cannot merge | R01 |
| Ids on main absent at head | heading lists compared | main-only: Layer A7, §§A7.1–A7.9; head-only: none | head lacks a layer of main | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A0.4 | SchemeAndStackFoundations §4.7 | yes, main line 7448 | yes: adic thickening systems, `ofScheme`, level-preserving `Hom`, `Spf` | |
| A0.4 | SchemeAndStackFoundations §4.8 | yes, main line 7497 | yes: `Scheme.formalCompletion X I` with levels `V(I^{n+1})` | |
| A6.25 (isotriviality) | SchemeAndStackFoundations §0.9 | yes, main line 767 | yes: `finite_presentation_limits`, the generic point as a limit of principal opens | |
| A6.25 (isotriviality) | EtaleCohomologyFoundations §F.0.2 | yes, main line 268 | yes: Galois-category instance for connected `X`, Galois objects through Mathlib's API | |
| A4.5 | ModularCurves 0.2, 7.1 | yes, main lines 379, 3432 | yes: Cartier duality; `p`-divisible groups and the connected–étale sequence | carried from main |
| A1.6a (comparison) | ShimuraCompactifications §7.33 | yes, main line 3064 | yes: isotriviality on curves | prose comparison |
| A1.6a (comparison) | ArakelovGeometryAndAbelianHeights §5.0b | yes, main line 1291 | it cites A1.6a back (line 1304) | prose comparison |
| A1.6a (comparison) | EllipticSurfacesAndUniruledness Convention 10 | yes, main line 157 | yes: the `j`-invariant convention | prose comparison |
| A6.42 (comparison) | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes, main line 141 | not reread this round | prose comparison |
| A6.42 (comparison) | ShimuraVarieties §5.3 | yes, main line 1538 | not reread this round | prose comparison |
| A6.42 (comparison) | EllipticCurves §1.3 `WeierstrassCurve.HasGeometricCM` | yes, main line 437 in §1.3 (line 381) | yes: the property is defined there | prose comparison |
| A4.12, A6.43 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes, on main (line 2401) and at this head | pointer to a consumer, not a need | |
| A3.9 | JacobianChallenge Layer E | yes, main line 900 (§§E.3–E.5, E.7) | yes: `A^∨` with its Poincaré bundle (E.3), `f^∨` and its composition law (E.4), polarizations `λ : A → A^∨` (E.5), `[n]` an isogeny (E.7) | the change only reflows this needs line |
| A4.CR.7.2 | CrystallineCohomology Layer CR.1 | yes, main line 644; units *Small and big crystalline sites* (line 711) and *Quasi-coherent and finite locally free crystals* (line 1012) | partly: the base-compatible big fppf site, arbitrary `U → X`, and `G_crys(U,T) = G(U)` are stated; the crystal unit is stated only on `CRIS(X/S)` and `Cris(X/S)` with `X` over `S₀` | text is main's verbatim; not raised this round (R01) |
| A4.CR.7.2 | CrystallineCohomology §CR.7.1 | yes, main line 11731; units *Finite projective crystalline coefficients* (11733) and *Filtered Frobenius coefficients on semistable models* (11773) | yes: finite locally free evaluation, PD pullback isomorphisms, tensor and dual; twist `C(r)` scales `φ` by `p^(−r)` and shifts `Fil^i` to `Fil^(i+r)` | the twist is stated on semistable models and used here as the convention |
| A6.25 (relativeHom) | AlgebraicModuliForArithmeticGeometry §2.1 | yes, main line 890 | yes: Hilbert families and `homAndIsomSchemes`, Hom open in the Hilbert scheme of the product, a disjoint union over Hilbert polynomials, for projective flat source over locally Noetherian `S` | the change leaves this needs line as it was |
| A6.25 (relativeHom) | AlgebraicModuliForArithmeticGeometry §3.4 | yes, main line 1493 | yes: `ModuliDescent.relativeHom`, the morphism functor `Mor_S(A, B)` that contains the homomorphisms | the change leaves this needs line as it was |

- Comparison of head and main: 12 changed sections compared, 11 identical, 1 differing only by main's `m ≥ 1`. Of 578 added lines, 573 are verbatim on main. The parent's merge commit 7c87638 is dated 2026-12-16 and lies after the merge base.
- Library declarations opened at the pins: Tau Ceti `TauCeti/Algebra/CentralSimple/Subfield.lean` (`finrank_le_deg`), `MaximalSubfield/Separable.lean`, `Degree.lean` (`deg_matrix`) and `AlgebraicGeometry/GroupScheme/KilledByRank.lean`; Mathlib `EllipticCurve/IsomOfJ.lean`, `ModelsWithJ.lean` (`ofJ`, `ofJ_j`) and `VariableChange.lean`. All are present.
- Cross-roadmap citations resolved on main: 18, as in the table.
- Dependency check: `depcheck: 36 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form, not a finding. Elaboration was not re-run: the change touches no Lean line, and the worker's targeted build passed.
- Change against the merge base: 0 headings removed and 6 added, 0 Lean declarations changed, and the 7 layers of the base kept. Against `main` as it is now, this head lacks Layer A7.

Overlap check: the closest roadmaps (JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli, FiniteFlatGroupsAndIntegralPadicHodgeTheory) were not read this round. The comparison with `main` settles it, since every changed section is already main's text.

Source independence: changed passages only; none were compared this round, since every changed passage is main's text verbatim and the round stops at R01. The diff adds, removes or reorders no layer.

Research link: the roadmap builds abelian schemes, polarizations, level structures, Barsotti–Tate groups and the Serre–Tate and Grothendieck–Messing deformation theory (Faltings–Chai 1990; Katz 1981; Messing 1972), on which PELModuli and ShimuraVarieties build moduli of polarized abelian varieties. This rests on the README's summary and its references.

## Not verifiable

- The seeded-sample locators (the relative Serre tensor through isotriviality over normal bases) were not checked this round. The round stops at R01 because the text is already on `main`.
- Faltings–Chai I, Messing (Lecture Notes in Math. 264) and Berthelot–Breen–Messing (Lecture Notes in Math. 930) are paywalled volumes, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- none
