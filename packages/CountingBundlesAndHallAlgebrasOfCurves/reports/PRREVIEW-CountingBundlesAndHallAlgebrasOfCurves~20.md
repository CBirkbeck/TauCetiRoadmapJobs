# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 90 changed lines since `6370523`. The change repairs the earlier small correction on the degree: §0.2 now names Tau Ceti's `vectorBundleDegree` and its four basic lemmas, `Suggested.lean` drops its own copy and defines `absIndecCount` on the library's degree, and the file elaborates; the other changed lines are `main`'s replacement of the complete-Adams contract by HabiroNahmSeries §5.8, which states what is used. No finding; one small correction and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Four supplier contracts of this roadmap stay declared, as on `main`

The supplier contracts still carry `gap:coherent-ext-serre-duality` (SchemeAndStackFoundations), `gap:reductive-character-git` (AlgebraicModuliForArithmeticGeometry), `gap:macdonald-admissibility` (QSeriesPartitionsAndMockModularForms) and `gap:affine-bundle-compact-shift` (EtaleDualityAndPerverseSheaves), at README lines 1508, 1516, 1558 and 1576. All four are on `main`, and this pull request does not claim to close them; the fifth of the earlier review, on HabiroNahmSeries, is closed on `main` by its §5.8. Each is repaired as the good-lines contract was here: state it in the supplier as a new section at the end of its layer and cite that section, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README lines cite sources by line numbers of a private text extraction

The README has over a hundred locators of the form "S16 line 520" (one stands in the changed first paragraph of §0.2). A reader holding the paper cannot resolve them; the section, theorem and printed page stand beside each one, so the "line N" parts can be dropped in a separate pull request.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 now needs

The *Needs:* line of §0.2 gained `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, while the Dependencies list that closes Layer 0 still names only `FixedRank`, `FixedRank.pullback`, `eulerCharBelow`, `Indecomposable`, `eulerDegree` and `fixedRankOneEquiv`. Adding the name to the list's `FixedRank` item would keep the two in step.

## Previous findings

The review of `6370523` had no finding (no R-numbered point). Its small corrections and format note:

- C01 of that review — repaired: §0.2 carries an `*In Tau Ceti:*` line naming `FixedRank.vectorBundleDegree` and four lemmas; `bundleDegree` is gone from `Suggested.lean`, and `absIndecCount` uses `FixedRank.vectorBundleDegree k E = d`. The repair introduced no new problem.
- C02 of that review — partly repaired (inherited from `main`, not blocking): `gap:complete-adams-series` is replaced by citations of HabiroNahmSeries §5.8; four contracts remain, restated as C01 above.
- N01 of that review — not repaired (untouched text): restated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §0.2 degree = Tau Ceti `vectorBundleDegree` (body `eulerCharBelow k X E 2 − r·eulerCharBelow k X O_X 2`) vs the removed `bundleDegree` | O(1) on P¹; O⊕O(1), r=2; trivial rank r; r=0 | O(1): 2−1·1=1; O⊕O(1): 3−2·1=1=0+1; trivial: r·χ−r·χ=0; r=0: 0−0=0 | same body, same values; none |
| `*In Tau Ceti:*` line of §0.2: four lemmas against the four README bullets they realise | each lemma opened at the pin | `_congr`: iso of underlying sheaves; `_biprod_of_isProper`: binary sum over a proper base; `_free`: 0; `_eq_eulerDegree_toInvertible`: rank one, `toInvertible` = inverse of `fixedRankOneEquiv` | match; the Riemann–Roch bullet is claimed by no name; none |
| `absIndecCount` (changed body) and the headline `absIndecCount_eq_of_degree` of §10.4 | r=0; P¹, r=1, d and d′ arbitrary; P¹, r=2; genus 1, r=2, d=0,1 | r=0: 0=0 (zero sheaf not indecomposable); P¹ r=1: 1=1 (only O(d)); P¹ r=2: 0=0; genus 1: both `#X(k)` (Atiyah) | holds; statement of the headline unchanged |
| HabiroNahmSeries §5.8 as cited in §§0.1, 2.x, 4.x, 8.x: Exp and Log mutually inverse over complete Adams-filtered ℚ-algebras | ℚ[[t]], ψ_r(t)=t^r; all ψ_r=id | Exp(t)=(1−t)⁻¹, t² coefficient 1; Exp(−t)=1−t, t² coefficient 0, as the README's HabiroCyclotomicCompletions paragraph says; ψ_r=id: sums t, 3t/2, 11t/6 diverge, excluded by the scaling condition | agree; none |
| Description: "README files (48) and seven Lean files"; title "96" | recount of the diff against `main` | 55 files: 48 `README.md`, 7 `Suggested.lean`; 89 citations + 7 consumer statements = 96 | agree; none |

The rows for untouched statements stand as in the previous review, of `6370523`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ClassicalGroupsPartII §§CG.0.4, CG.0.5, CG.2.6 | yes | yes | diagonal GSp torus, reciprocal Weyl action on the Laurent character algebra, rational character isomorphism `R_g(K) ≃ L_g^W` in characteristic zero; unchanged citation |
| §0.1 | FunctionFieldArithmetic §§5.1–5.4 | yes | yes | zeta series and point counts, rationality and functional equation, comparison with the Jacobian; unchanged citation |
| §0.1 | DeligneWeightsAndPurity §§0.10, 0.12, 0.16–0.18, 1.7 | yes | yes | `det(1 − tF)` and traces of powers, weights under finite base extension, pairings and weight decomposition, weights of `H⁰, H¹, H²` of a curve; unchanged citation |
| §0.1 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | §5.1 the formal Nahm series; §5.8 (new on `main`) Exp/Log over complete Adams-filtered ℚ-algebras: inverse pair, functoriality, finite-extension Möbius identity, Adams operations on coefficients and variables |
| §0.1 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §0.2 | GlobalShtukasAndFunctionFieldLanglands §§0.1, 0.5–0.6, 0.13 | yes | yes | bundles on the curve, slopes and HN data, bounded loci, mass identities; unchanged citation |
| §0.2 | SchemeAndStackFoundations §§1.18–1.21, 3.3, 4.14 | yes | yes | §3.3 degree formula and rank-one comparison, as in the previous review; stacks and Quot schemes unchanged |
| §2.3 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §2.3 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §4.9 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §4.9 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §5.2 | GlobalShtukasAndFunctionFieldLanglands §0.13 | yes | yes | torsion series `∏ Z_X(q^(−i)s)` and its plethystic form; unchanged citation |
| §5.2 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §5.2 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §5.8 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §5.8 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §5.8 | FunctionFieldArithmetic §§5.1–5.4 | yes | yes | zeta series of the curve; unchanged citation |
| §6.1 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §6.1 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §6.3 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §6.3 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §6.6 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §6.6 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §8.2 | AutomorphicSpectralTheory §§6.22c, 6.24 | yes | yes | Higgs slopes and HN flags; coprime scalar-nilpotent vanishing; unchanged citation |
| §8.2 | SchemeAndStackFoundations §§2.20, 3.3, 3.6–3.7 and its coherent-duality contract | yes | yes, with the contract of C01 | sections state Serre duality, degrees, Picard torsors and stacks; the Ext-duality contract is declared on `main` (C01) |
| §8.2 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §8.2 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §8.3 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §8.3 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §10.1 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §10.1 | QSeriesPartitionsAndMockModularForms §3.5 and its Macdonald contract | yes | partly, as on `main` | §3.5 states the ordinary partition series only; the Macdonald part is the contract declared on `main` (C01), not introduced by this change |
| §10.2 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §10.2 | QSeriesPartitionsAndMockModularForms §3.5 and its Macdonald contract | yes | partly, as on `main` | §3.5 states the ordinary partition series only; the Macdonald part is the contract declared on `main` (C01), not introduced by this change |
| §10.3 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §10.3 | QSeriesPartitionsAndMockModularForms §3.5 and its Macdonald contract | yes | partly, as on `main` | §3.5 states the ordinary partition series only; the Macdonald part is the contract declared on `main` (C01), not introduced by this change |
| §10.3 | SchurWeyl §7.5 (RepresentationTheory/SchurWeyl) | yes | yes | the stable ring `Λ_R`, its Hall form and `ω`; unchanged citation |
| §11.2 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §11.2 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §11.2 | GlobalShtukasAndFunctionFieldLanglands §§0.1, 0.5–0.6, 0.13 | yes | yes | bundles, HN data, bounded loci and mass identities; unchanged citation |
| §11.4 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §11.4 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §11.6 | HabiroNahmSeries §§5.1, 5.8 | yes, on `main` | yes | as in the §0.1 row: §5.8 gives the plethystic Exp/Log this section uses |
| §11.6 | QSeriesPartitionsAndMockModularForms §§2.4, 3.5 | yes | yes | §2.4 q-binomial and Euler identities, §3.5 partition-series adapters; unchanged citation, as in the previous review |
| §7.1, §7.3 (changed against `main`, unchanged since `6370523`) | EndoscopicTransferAndUnitaryTraceComparison §§3.6–3.7, 3.20 | yes | yes | that folder has no change since `6370523`; §3.20 stands at its heading and in the downstream-consumers paragraph |

- Changed passages: 90 lines since `6370523`. 42 are this pull request's (§0.2, its *Needs:* line, §10.4's sentence on the degree, the Tau Ceti supplier contract, `Suggested.lean`); the rest are `main`'s HabiroNahmSeries §5.8 citations, arrived by the merge of `main`.
- Source locators checked in the text: none new; no seeded target lies in a changed statement (the first paragraph of §0.2 changes only the name of the degree), and the 15 were not re-read.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 7 — `vectorBundleDegree`, `vectorBundleDegree_congr`, `vectorBundleDegree_free`, `vectorBundleDegree_eq_eulerDegree_toInvertible`, `vectorBundleDegree_biprod_of_isProper` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`), `InvertibleSheaf.fixedRankOneEquiv`, `fixedRankOneEquiv_inverse` (`TauCeti/AlgebraicGeometry/VectorBundle/FixedRank.lean`).
- Cross-roadmap citations resolved: 44 rows above (each cited heading opened at this head); the citation resolver lists none as missing.
- Title and description: read at this head. The paragraph on this roadmap states the dropped definition `bundleDegree`, the `*In Tau Ceti:*` line, the four proved properties, the supplier-contract sentence and that the headline's statement is unchanged; each agrees with the head. The bullet on §3.20 agrees as before. No heading or layer is removed; the one removed Lean declaration is the one the description names.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 83, 93). Elaborated types of the 4 declarations compared with the README: no binder lost; `absIndecCount` keeps `k`, `X`, the `Over` instance, `r`, `d`.
- Changes outside the folder: all 55 files the pull request changes against `main` are a `README.md` or `Suggested.lean` of one of its own roadmap folders. Record: no layer or item removed or retitled against the merge base.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews; the list of roadmaps closest in results is empty; nothing shared. One other open pull request changes this folder (a marking of core roadmaps) and merges cleanly with this one. Two-adder note: the ids that this pull request and other open pull requests both add (for example EndoscopicTransferAndUnitaryTraceComparison §2.17) are not cited by this roadmap, which cites only §3.20; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 2 passages compared (the changed sentences of §0.2 with S16 §2.1, and the docstring of `absIndecCount` with the docstring of Tau Ceti's `vectorBundleDegree`), none shared; largest share S16, as in the previous review; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- M20, FH58, SPR66, HES81: settled as uncertified and cited by locator only; no changed passage depends on their text.
- The description's split "81 of the new units and 8 of sections that `main` already had" and its "26 consumer roadmaps" were not recounted; they concern the other folders.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in S16 at §6.2, p.337: the source says the stack of Higgs sheaves of class (r,d) has dimension 2(g−1)r²; it should be that this is its virtual dimension, the stable open having dimension 2(g−1)r²+1 (rank one: 2g−1); affects nothing.

## For the human reviewers

- none
