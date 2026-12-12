# Review of MetaplecticAutomorphicForms (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 108 lines changed since `3bddf73`: 19 README lines (the supplier contracts, four `### Dependencies` lines, 4.1a, five `*Needs:*` lines, three locators and four Tau Ceti names), plus the two generated progress files that came with `main`. The repointed citations resolve to sections that state what is used, the renamed declarations exist at the pin, and the two new locators I could read are right; no statement or Lean declaration changed. No finding; three small corrections (two locators still missing, the description does not state this round's changes to the folder, and no order is stated against the open pull request that conflicts in this README) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Sections 1.5 and 6.4b still cite Bargmann61, Bargmann67 and Weil65 without a locator

A reader cannot find the Fock-space statements of 1.5 in a 28-page and a 101-page paper, nor the mean-value formula of 6.4b in Weil65. In the source line of 1.5 (line 363) "Bargmann61; Bargmann67 for (iv)" carries no section or equation, and in 6.4b (line 1756) Weil65 has no section, while 6.4a cites §§V–VI of the same work. The other three locators asked for last round are now given (KV78 pp. 9–11; MVW87, Chapter 3, Théorème 5, p. 70; Ichino07, Theorem 1.1).

Smallest change: add the section or equation numbers in line 363 and the section of Weil65 in line 1756.

## C02 — The description states two corrected `*Needs:*` lines in this roadmap; the head now changes its supplier contracts as well

The description says "MetaplecticAutomorphicForms 3.44 and 6.10a (AnalyticNumberTheoryPartII §5.3g; §§AL.1.2.1 and AL.2.1.4)" and, of suppliers, only that RepresentationTheory/SchurWeyl §8.4 is new. At this head the folder also (a) adds AnalyticNumberTheoryPartI §2.3a and AnalyticNumberTheoryPartII §§5.3g–5.3h as rows of `## Exact supplier contracts` and to the Dependencies of Layers 3–6, and repoints 4.1a, 5.6a, 5.9, 5.14a and 6.20 from AutomorphicLFunctionsAndLocalFactors AL.0 and AL.3 to those sections and to §AL.0.6.1; (b) renames four cited Tau Ceti declarations to their names at the pin; (c) completes three locators.

Text that would be right, after the sentence on 3.44 and 6.10a: "MetaplecticAutomorphicForms also lists AnalyticNumberTheoryPartI §2.3a and AnalyticNumberTheoryPartII §§5.3g–5.3h in its supplier contracts and in the Dependencies of Layers 3–6 (its `*Needs:*` lines on `main` already cite them), cites *Curve additive analysis* as §AL.0.6.1, and cites the isometry group and the centrality criterion of factor-set extensions by their names at the pin."

## C03 — No order is stated between this pull request and #4856, whose head conflicts with this README

The description's merge-order line for this roadmap says "Also changed by #4856" without an order. Merging the head of #4856 (`37fb632`) with this head conflicts in `TauCetiRoadmap/MetaplecticAutomorphicForms/README.md` in two places: the supplier-contract table, where this round inserts the two AnalyticNumberTheory rows, and the reference list at Bargmann61. Say which of the two is rebased on the other.

## N01 — In the first Check of 3.9a, (iii) for `n=0` is trivially true, not vacuous

Unchanged (line 851): for `n=0` the hypothesis of (ii) holds and `U(V)=1`, so (iii) asserts a vector with `‖φ‖²>0`, which exists. "Holds trivially" would be the accurate word.

## Questions for the author

- 6.4a (line 1732) restricts the range `n<m≤2n` to `F` totally real, `E` totally imaginary and polynomial Fock data, as "the setting of Ichino07", and line 1736 now cites Ichino07, Theorem 1.1. Does that theorem carry these conditions? Ichino07 has no open copy, so I could check neither the theorem number nor its hypotheses.

## Previous findings

- The previous report, of `3bddf73`, had no finding (it accepted); its three non-blocking remarks are accounted for here.
- C01 (stale owners of the number-field Fourier analysis) — repaired: the contract table has rows for AnalyticNumberTheoryPartI §2.3a and PartII §§5.3g–5.3h; Layers 3–6 Dependencies, 4.1a, 5.6a, 5.9, 5.14a, 6.20 cite §5.3g, §5.3h, §AL.0.6.1; no heading name remains that the supplier lacks.
- C02 (missing locators, KV78 page) — partly repaired: KV78 "pp. 9–11", MVW87 "Chapter 3, Théorème 5, p. 70", Ichino07 "Theorem 1.1" are given; lines 363 and 1756 read as before; written again as C01.
- N01 (`n=0` "vacuous") — not repaired: line 851 reads "(iii) is vacuous"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 5.14a, 6.20, 5.6a → AnalyticNumberTheoryPartII §5.3h | `V=ℚ`, `f=exp(−πx²)⊗1_Ẑ`, idele `t=2` at `∞` | left `1+2e^(−4π)=1.0000069747`; right `½(1+2(0.455938+0.043214+0.000851+…))=1.0000069`; `g^*=g⁻¹`, factor `|det g|⁻¹=½` | §5.3h states vector-space Poisson summation and the subspace/partial transforms; supplies what is cited |
| 5.9, 5.14a, Layer 3 Dependencies → §5.3g | `ψ_v(a·)` with `B`; `ℝ²` alternating pairing | §5.3g: same as `ψ_v` with `aB`; `f̂̂(x)=f(−τx)`, `τ=−1` gives `f̂̂=f`; `f(−1,0)=e^(−4π)≈3.5·10⁻⁶≠1` | supplies change of character, inversion, partial transforms |
| 4.1a, Layer 4 Dependencies → §AL.0.6.1 | `ℙ¹`, `ω=dt` | heading "AL.0.6.1 Curve additive analysis" under AL.0.6; `deg div(dt)=2g−2=−2`; AL.3 is Rankin–Selberg | citation now right in body and `*Needs:*` |
| Contract row → §AL.0.5, §AL.0.3.1 | headings at head and on `main` | AL.0.5 "Bessel transforms" (AL.0.5.2, AL.0.5.3, K-Bessel kernel); AL.0.3.1 defines `S(F)`, `S(V)`, `vol(L)vol(L^∨)=1` | row matches the supplier |
| Contract row → AnalyticNumberTheoryPartI §2.3a | heading at head (line 1369) and on `main` (line 1271) | "2.3a Hecke continuation and functional equation"; 6.10a `*Needs:*` cites it | supplies what the row says |
| 0.9/3.1 `LinearMap.isometryGroup` | `M=R=ℤ`, `B(x,y)=xy`, `e=c·` | carrier `{e | ∀x y, B(e x)(e y)=B x y}`: `c²=1`, so `{±1}=O(1)`; `c=2` gives `4xy≠xy` | the cited object is the isometry group |
| 2.5a locator KV78 pp. 9–11 | page markers 10, 11 | marker 11 carries running head "10 M. Kashiwara and M. Vergne", so II.1 begins on printed p. 9 (KV78 line 409) | locator right |
| 3.9a locator MVW87 via Kudla96 | Kudla96 III.8, printed p. 58 | Kudla96 lines 2323–2325: after Theorems 8.1–8.2 (Jacquet-module filtrations), the type-I analogue is credited to its [46], Chapter 3, Théorème 5, p. 70; [46] is MVW87 (line 4095) | locator as the README gives it |

The rows of the previous reviews stand for every statement, as in the review of `3bddf73`: the change touches no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | ClassicalGroups (RepresentationTheory/ClassicalGroups) Layer 0 | yes, at this head | yes (the complex classical groups) | citation unchanged (line 586); the line's Tau Ceti name changed |
| 3.9a | SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.3.1 | yes | yes (Jacquet functors and induction; cuspidal support) | citation unchanged; locator changed |
| Layer 3 Dependencies | AnalyticNumberTheoryPartII §5.3g | yes, head and `main` | yes (change of additive character) | |
| 4.1a | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes (residue character, self-dual measures, scalar Poisson on a curve) | |
| 4.1a | AnalyticNumberTheoryPartII §5.3h | yes | yes (number-field vector-space Schwartz–Bruhat and Poisson) | |
| 4.1a | AdelicAlgebraicGroups §§0.2–0.3 | yes | yes (measures, products and transport) | unchanged |
| Layer 4 Dependencies | AnalyticNumberTheoryPartII §5.3h; AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1, AL.0.6.1 | yes | yes | matches the `*Needs:*` of 4.3, 4.4, 4.5 |
| 5.6a | AnalyticNumberTheoryPartII §5.3h | yes | yes (partial transforms along an orthogonal decomposition, placewise) | |
| 5.6a | AutomorphicFormsOnReductiveGroups §4.2; AdelicAlgebraicGroups §§2.2–2.3 | yes | yes | unchanged |
| 5.9 | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes | yes (local and adelic `S(V)`) | |
| 5.9 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | unchanged |
| 5.14a | AnalyticNumberTheoryPartII §§5.3h, 5.3g | yes | yes (Poisson summation; local inversion) | |
| Layer 5 Dependencies | AnalyticNumberTheoryPartII §§5.3g–5.3h | yes | yes | no section of Layer 5 cites AL.0 any more |
| 6.4a | AutomorphicSpectralTheory §§1.1–1.3, 2.4, 2.6 | yes | yes | citation unchanged; locator changed |
| 6.20 | AnalyticNumberTheoryPartII §5.3h | yes | yes | |
| 6.20 | IntegralLattices Layer 1 | yes, on `main` (the folder is not changed by this pull request) | yes (finite quadratic modules and discriminant forms of an even lattice, 1G–1I) | citation unchanged |
| Layer 6 Dependencies | AnalyticNumberTheoryPartI §2.3a; AnalyticNumberTheoryPartII §§5.3g–5.3h | yes | yes | |
| Supplier contracts | AnalyticNumberTheoryPartI §2.3a; PartII §§5.3g, 5.3h; AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1, AL.0.5, AL.0.6.1 | yes | yes | |

- Seeded sample: none of its fifteen targets has a changed line; they were not re-read against their sources.
- Source locators checked against the text: 2 (KV78 II.1 page range; Kudla96 III.8 p. 58 for MVW87). Ichino07, Theorem 1.1 could not be read.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `LinearMap.isometryGroup` (`LinearAlgebra/SesquilinearForm/IsometryGroup.lean`), `LinearMap.BilinForm.mem_isometryGroup` and `LinearMap.BilinForm.isometryGroupEquivIsometryEquiv` (`LinearAlgebra/BilinearForm/Isometry.lean`), `TauCeti.FactorSet.range_inl_le_center_iff` (`GroupTheory/GroupExtension/Of/FactorSet.lean`); the other seventeen names of the contract line are unchanged and were found again in `FactorSet.lean`, `Algebra/GroupAction/Trivial.lean` and `LinearAlgebra/Matrix/Cholesky/Equiv.lean`. The old names `TauCeti.BilinForm.isometryGroup` and `TauCeti.FactorSet.inl_range_le_center` do not exist at the pin, so the renames are corrections.
- Cross-roadmap citations resolved: 18 rows above, each at this head and, for the three AnalyticNumberTheory sections and the AL.0 headings, on `main`; both AnalyticNumberTheory roadmaps are on `main`.
- Record: no layer, item or id removed or renumbered; the 19 deleted README lines are each replaced by the same line with a corrected citation, name or locator. `PROGRESS.md` and `STATUS.md` are generated files that came with `main` (the folder's change against `main` is the README alone).
- Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass. `Suggested.lean` is unchanged since `3bddf73` and elaborates with four `sorry` warnings only.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII; the number-field Fourier analysis is owned by AnalyticNumberTheoryPartII §§5.3g–5.3h and the curve case by AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, both cited here, not restated; 3.3d (a) for a non-split acting space stays owned here as before; nothing else shared. No cited id is dropped by an open pull request; #2772 and #5417 merge cleanly with this head, #4856 conflicts (C03).

Source independence: changed passages only; 3 passages compared with 2 sources (the source lines of 2.5a and 3.9a against KV78 and Kudla96, and the new rows of the contract table against the suppliers' headings), none shared; largest share BFH90, 94 of 297 locator lines (as before); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 3–6 carry the local Howe duality of Gan–Takeda (2016) and the Siegel–Weil and Rallis inner product formulas of Gan–Qiu–Takeda (2014); the added sections are the unitary inputs (Harris–Kudla–Sweet 1996, Li 1989, Liu 2021, Wu 2013, Weil 1965) of arithmetic theta lifting. Rests on the README overview and the sources read.

## Not verifiable

- Ichino07, Theorem 1.1 (line 1736): paywalled, no open copy; the theorem number and its hypotheses were not checked (see the question above).
- MVW87, Chapter 3, Théorème 5, p. 70: not held; checked only through Kudla96, III.8, p. 58, which gives exactly this locator.
- Kudla94, Weil65, Bargmann61, Bargmann67, Li92, Mínguez08, Liu11, Rallis82, Braun41: not read (paywalled or not held), as in the previous review; no line citing them changed except by the additions above.

## Source issues

- none

## For the human reviewers

- none
