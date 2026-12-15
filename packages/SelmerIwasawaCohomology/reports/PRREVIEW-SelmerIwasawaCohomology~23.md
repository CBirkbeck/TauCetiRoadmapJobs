# Review of SelmerIwasawaCohomology (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6dc83a9`, so this round read the pull request's title and description, at their live text, against this head. Every sentence of the description about this roadmap agrees with the head: the six new sections, the six corrected sentences, the tokens its consumers keep, the sections through which `main` closes RankZeroOneBSDPartII's declaration, the library declarations named, and the order against #3403. Accepted, with no small correction and one format note carried over; nothing is left for a human to decide.

## N01 — The bookkeeping lists do not name what the new sections own or use

The list under "This roadmap owns" (from line 3215) names none of the objects of §§2.26–2.28, 3.23, 4.31 and 4.32, and `### From Mathlib` (line 3230) lacks `ContinuousCohomology.tateShafarevich`, which the *Needs* lines of §§2.12a and 2.27 cite. One clause in each list would do.

## Previous findings

- The previous review, of `6dc83a9`, had no finding (no R01) and no small correction.
- Earlier N01 (bookkeeping lists) — not repaired: the folder is unchanged; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.26, sequence `0 → E(F)[p^∞]/p^m → Sel_{p^m} → Sel_{p^∞}[p^m] → 0` (cited by the description's row for RankOneConverse) | `E(F)[p^∞] = ℤ/p^k`, `Sel_{p^∞} = 0`; `k = 2`, `m = 1`; `E(F)[p] = 0`, `Sel_{p^∞} = ℚ_p/ℤ_p` | `(ℤ/p^k)/p^m = ℤ/p^{min(m,k)}`; for `k = 2`, `m = 1`: `ℤ/p`, and order-`p` points lie in `p·ℤ/p²`, class 0; `(ℚ_p/ℤ_p)[p^m] = ℤ/p^m`, limit `ℤ_p` | the three Checks agree with the sequence; torsion-free hypothesis needed for the isomorphism | none |
| Description: "§§2.26–2.28, §3.23, §4.31, §4.32" added | headings of the head against the merge base | six headings added, none removed; no layer removed, retitled or renumbered; no Lean declaration changed | agrees | none |
| Description: "six of SelmerIwasawaCohomology" sentences corrected, and the §3.15 remark | lines the head replaces against the merge base | §3.22 (i), its third Check, its *Needs* line; §4.30's *Needs* line; the ClassFieldTheory and DerivedModuleAlgebra contracts: 6; §3.15 remark now names §3.23; other replaced lines are list entries extended | agrees | none |
| Description: "seven keep their token" | tokens at this head in RankOneConverse, CMRankZeroConverse, ZagierConjecturePolylogarithms, RankZeroOneBSDPartII | `quadratic-abelian-sha`, `good-local-torsion-comparison` (RankOneConverse); `central-jstar-control` and three more (CMRankZeroConverse); `decorated-flag-lengths`; RankZeroOneBSDPartII has no token: 2 + 4 + 1 = 7 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.26 | EllipticCurves Layer 7; ArithmeticGaloisDuality §R02.1.2 | yes, at this head | yes | unchanged since `6dc83a9`; resolved again after the merge of `main` |
| §2.27 | AbelianSchemesAndArithmeticModuli §§A6.30–A6.33 | yes (Weil restriction; geometric splitting; abelian schemes; Tate module) | yes | as above |
| §2.28 | AbelianSchemesAndArithmeticModuli §§A6.31, A6.34 | yes (A6.34 *Quadratic twists*) | yes | as above |
| §3.22 | PadicMeasuresIwasawaAlgebras §§4.4–4.5 | yes | yes | as above |
| §3.23 | ArithmeticGaloisDuality §§R02.4.3, R02.4.4, D7.3; SchemeAndStackFoundations §§2.2, 2.15; DerivedModuleAlgebra §1.1; ProfiniteCohomology Layer 11 | yes, all seven | yes | as above |
| §4.30 | ClassFieldTheory Layers 5, 6 | yes | yes | as above |
| §4.31 | EllipticCurves Layer 7 | yes | yes | as above |
| §4.32 | ArithmeticGaloisDuality §§R02.1.2, R02.1.3, Layer R02.4; EllipticCurves Layers 1–4 | yes | yes | as above |

- Changed passages: none in the folder since `6dc83a9`; the pins of `lake-manifest.json` are unchanged too.
- Title and description, read at the live text (about 38,800 characters) against this head: 24 README files and eight Lean files changed, as it says; none of the eight is this folder's `Suggested.lean`. RankZeroOneBSDPartII cites SelmerIwasawaCohomology §§2.16, 3.2–3.3, 4.12 and 4.26 (its lines 156 and 200) and carries no token. ArithmeticKTheoryPartII §§0.6 and 0.7 cite SelmerIwasawaCohomology §3.15 for the `K(π,1)` comparison. Open pull request #3403 has `### 2.12b` and `### 3.15a` at its head and conflicts with this one in this README, as the description says and orders.
- Library declarations the description names for these units, opened at the pins: `TauCeti.FunctorOfPoints.weilRestriction_obj` (`TauCeti/AlgebraicGeometry/FunctorOfPoints/Moduli/WeilRestriction/Basic.lean`), `TauCeti.ContinuousCohomology.shapiroMap_comp_corestriction` (`TauCeti/RepresentationTheory/Homological/ContCohomology/Corestriction/AllDegrees.lean`), `WeierstrassCurve.hasse_bound` (`TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`), `PowerSeries.exists_isWeierstrassFactorization` (`Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean`), `CochainComplex.isKProjective_of_projective` (`Mathlib/Algebra/Homology/HomotopyCategory/KProjective.lean`): five, all present.
- Source locators: the change adds none, and no sampled target lies in a changed passage; none was read again.
- Cross-roadmap citations resolved: the 20 of the table above.
- Record: against the merge base no layer or item is removed, retitled or renumbered.
- Dependency check: `depcheck: 30 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks of this folder all pass; run without the list of the pull request's own folders, the check of changes outside the folder lists those 23 folders, which are its own.
- `Suggested.lean` is unchanged; elaborated with `lake env lean`: six `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjecturesPartII as the previous review did; nothing changed, so ownership is as there: ArithmeticGaloisDuality supplies cochains and duality, EulerSystemsAndKolyvaginSystems §8.31 is discrete control, the Kato `j_*` complex is consumed by the main-conjecture roadmaps; the only shared objects are those of open pull request #3403 in this roadmap (its §§2.12b and 3.15a against §§2.27–2.28 and 3.23 here), which the description orders.

Source independence: changed passages only; the folder has no changed passage since `6dc83a9`, so no passage was set beside a source, and no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the Selmer complexes and Iwasawa cohomology are those of Nekovář (2006) and Mazur–Rubin (2013); §3.23 is Kato's (2004) `j_*` Iwasawa cohomology with its specialization; §§2.26–2.28 and 4.31–4.32 serve the p-converse theorems of Skinner (2020) and Castella–Grossi–Lee–Skinner through RankOneConverse and RankZeroOneBSDPartII. Rests on the README's references and those consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
