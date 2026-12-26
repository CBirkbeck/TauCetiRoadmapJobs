# Review of ResolutionInPositiveCharacteristicPartVII (pull request #9143 at fe5e756)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (every supplier citation on the needs lines now carries its section sign, and all of them resolve against Parts III, IV and VI at their open heads), and so is the complement clause of 7.3, which I checked against the library's scale file and against ResolutionInPositiveCharacteristicPartIII §4.2(a). The fifteen sampled sections, the four headline theorems and the two supplier additions were checked again against the OpenAI library and against the suppliers as they are now. There are three small corrections and one format note, none blocking. Three facts are left for the human reviewers: the suppliers are unmerged, whether 5.4 should be stated in Lean, and a licence note.

## C01 — The reason given for not stating 5.4 in Lean no longer holds: its carriers can be written at the pins

The module docstring of `Suggested.lean` says that defect fields cannot be stated because "the ultrapower is a construction whose normed-field structure is itself a theorem", and the Conventions ("Formal statements") repeat that defect fields "need metric ultrapowers and diagonal data". A reader concludes that nobody can write the statement of the roadmap's first headline. The companion Lean file of ResolutionInPositiveCharacteristicPartIV, at its open head, does write the carriers with real bodies against the same pins: a metric ultrapower as a predicate on a ring map (`IsMetricUltrapower`, through Mathlib's bounded sequences), `DiagonalDatum`, `DiagonalDatum.DiagonalStable`, `DefectField`, and the proposition `EmptinessOfDefectFields`. I copied those declarations (with its residue-field definition and its residue-characteristic instance) into a separate test file and stated `IsEmpty (DefectField p n Z)` for complete, algebraically closed, ultrametric `Z` of characteristic `p`: it elaborates, in about 90 lines.

This file cannot import that roadmap's module, so the choice is the author's. Either say what is true (the carriers are Part IV's definitions, declared in its companion file, and are not restated here because that would copy some seventy lines of another roadmap's definitions), or state 5.4 by restating them, as the file already does for `IsPotentArc`.

## C02 — Five open pull requests add a DerivedDeRhamCohomology §0.27, and the description does not say that this one will be renumbered

#7897, #9165, #9170, #9181 and this pull request each add a different §0.27 at the end of DerivedDeRhamCohomology Layer 0 (here: intersections and the Frobenius chain). By the folder order the description itself gives, this pull request merges last there, so its unit and the eleven citations of `DerivedDeRhamCohomology §0.27` in the README (Conventions, 2.1, 4.1, the Dependencies of Layers 2 and 4, Scope and ownership, the contract entry) take a new id at the rebase. The description's prose says this for DefectOfValuedFields §4.3 and not for §0.27; one sentence there would tell a reader that the id is provisional.

## C03 — The description says that nothing but new sections changes in the supplier folders

"Supplier additions: … (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" leaves out that `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` gains an import of `TauCeti.FieldTheory.Frobenius.PBasis` and two theorems, `isPBasis_iInf_of_directed` and `isPBasis_iInf_frobeniusChain`. Text that would be right: "new sections at the end of a layer, and in DerivedDeRhamCohomology the two Lean statements of the new section with the import they need".

## N01 — The two new Lean declarations are not named in DerivedDeRhamCohomology's README

That README names the declarations of its `Suggested.lean` in the sections they state; §0.27 does not name `isPBasis_iInf_of_directed` and `isPBasis_iInf_frobeniusChain`. Naming them after clauses (1) and (2) would let a reader match statement and declaration.

## Verified sound

Earlier findings at this head:

- R01 (needs lines without a section sign): repaired. For example the needs line of 1.1 now reads "ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §3.5"; no bare id of Parts II–VI remains on any needs line or Dependencies paragraph, and the section check resolves 57 distinct cited sections of Parts III, IV and VI against their open heads.
- C01 of that review (description): the dependency sentence is now covered by the task list; the clause "nothing else in those folders changes" is not repaired (C03 here).
- C02 of that review (§0.27 added several times): stands, now with five adders (C02 here).
- C03 of that review (the library proves 7.3 for one complement): repaired. 7.3 now says "For the one complement of `O(R)` that the library fixes for each `R` … these are exactly the hypotheses of the formal statement; ResolutionInPositiveCharacteristicPartIII §4.2(a) carries the statement from one complement to every complement", and 8.1(c) and the status of 7.3 say the same.
- N01 of that review: not repaired (N01 here).
- Its question (who states clauses (d) and (f) of *p-bases of rings*): settled by #9181, whose unit "p-bases of rings" states (a), (d) and (f).

| statement | instances tried | values computed (README / other side) | result | change |
|---|---|---|---|---|
| 1.4 finite groups of close automorphisms | `S` empty; `σ(s) = s(1+t)` on `𝔽_p(s)((t))` | `H = {1}`; `σ^m(s) = s(1+t)^m ≠ s`, p-rank 2, `Y = {t}` / `automorphisms.finite_closure`, `exists_finite_galoisStable`: same hypotheses | true | none |
| 2.1 coordinate bases | chain `Ω ⊇ F ⊇ F ⊇ ⋯`; `P_i(t)` | intersection `F`; `⋂ P_i(t) = 𝔽_p(t)`, p-basis `(t)` / `CoordinateBasis.iInf` (antitone), `of_finite_extension` twice | true | none |
| 2.2 fixed fields | `H = 1`; `H = Gal(M/D)` | `C = D` in both; `G = H·Gal(M/D)`, fixed field inside `D` / `IsGaloisStable.exists_fixed_field` | true | none |
| 2.4 diagonal stability of fixed fields | no maps | `C = D` / `diagonalStable_fixedField`: countable family, orthonormal p-basis, char p ultrametric | matches | none |
| 2.5 groups of marked embeddings | `r = 0` | `M = D`, `H = {1}`, `C = D` / `exists_realizing_group` (no completeness), `AdmissibleBasis.exists_fixed_field` (iff on restrictions) | matches | none |
| 3.1 unit balls and traces | `y = (1, 1+t)`, `σ: t ↦ t+t²`, `v = (−t⁻³(1+t), t⁻³)` | `v·y = 0`; `σ(v)·y = −t²/(t+t²)³`, norm `2` / `lift`: moment set `s^k·w`, `k ≤ 2·finrank` | true | none |
| 3.2 averaging | `H = {1}` | `ℓ = 0`, `P = T`, `deg Q = 0 < 1` / structure `Averaging`: 16 fields, same clauses; `exists_averaging` under complete, alg. closed `Z` | matches | none |
| 3.3 order bound | `s = 1`, `N = 1`, `r = 0` | `q = 2`, `J = 2`, `B = p²` / `degreeBound = p^jetCount(N(d+1))`, `d = N`; `jetCount = m·n²·(p^m)^r` | equal | none |
| 4.1 Frobenius chains | `𝔽_p(s,t)`, `y = (t)`; `y = ∅` | `A_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)`; `s^(p^j)` alone in rank 2 not a p-basis / `CodimensionOneBasis`, `exists_tower`, `pBasis_iInf` | true | none |
| 4.2 residue witnesses | `e = 0` | `‖z‖ ≥ 1` so `= 1` / `FrobeniusTower.orthonormalPBasis`: `MonomialNormBound` eventually for each `r > 1` | matches | none |
| 4.3 oscillation | Taylor shift on trivially normed `𝔽_p(s)` | `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p` / `exists_oscillation`, `exists_residueWitness` | true | none |
| 4.4 full residue rank | `C = D`, `D′ = D`, `T = D̂` | both generation hypotheses hold / `descend_fullResidueRank` (gD, gL), `fullResidueRank_of_extension`, `not_completeCoordinateBasis_empty` | matches | none |
| 5.2 rigid bases | `D` rigid | hypothesis on `a` vacuous, `C = D` / `exists_rigid_basis`: `u` in the ring of all coordinates, `‖u − a‖ ≤ 1`; Part VI §4.3 hypotheses met by `C_1`, `⋂C_i`, `b` | matches | none |
| 5.4 DE_p (headline) | `n = 0` | empty family p-independent, no defect field / `isEmpty [IsAlgClosed Z]`, induction on coordinates through `exists_admissibleBasis_tail`; test statement elaborates | = Part IV §9.1 | C01 |
| 6.1 PA_p (headline, Lean) | `n = 0`; Hahn field | `hres` false; `s̄` p-independent / `exists_potent_arc_of_residue_rank_lt`: same hypotheses; Part IV `PotentArcTheorem` same body | Lean = README = source; five one-tactic probes fail | none |
| 6.2 Gauss monomial families | `‖K^×‖ = 2^ℤ` | `e^(1/2) = 1.6487`, `2 − 1.6487 = 0.3513 > 0.35` / `GaussCylinder`: six fields, same clauses; `exists_of_denselyNormedField` | true | none |
| 6.4 potent extensions (headline) | `𝔽_p(t,s)` t-adic; `n = 0` | trdeg `1 < 2`, value group `2^ℤ` not dense, so no p-basis of finite distortion | consistent | none |
| 7.3 `(AC)_k` (headline) | `‖x‖ = 2`, `p = 3`, `N = 1`; two complements | `C = 2²·2·1 = 8` / source `(card·(p−1))·(card·N) = 8`; `aboveScale R` is a chosen projection, `R` alone; Part III §4.2(a) needs §§1.1, 1.2, 1.4, 3.1, 4.1 only | holds for every complement, no cycle | none |
| 7.4 rescaling | `k[t²,t³]`, `p = 3`, `x = (t²)` | `σ(t³)² = t⁶ + T³`, `σ_3(t³) = −t⁻³`; `q = t^12`, `q³σ_3(t³) = −t^33 ∈ A`; `r > 0` terms land in `b·A` using `b·x^e ∈ A` / `exists_rescaling` | true | none |
| 8.1 record | source lines | `isAbhyankar_of_coarsening` applies `exists_motion_of_not_isAbhyankar`, then `exists_of_finite_tests`; `isEmpty` applies `exists_admissibleBasis_tail` | chain as stated | none |
| DDR §0.27 | `K = 𝔽_p(s)`, `L = 𝔽_p(s^p)`; `y = ∅` in `𝔽_p(t)` | `s^p = 1^p·y = s^p·y⁰` in `K`, one expansion in `L`; `B = 𝔽_p` | true; pinned Tau Ceti has no such lemma | C02, N01 |
| DVF §4.3 Krasner, closed-subfield form | `ℚ ⊆ ℚ_7`, `√2`; trivial norm; `ℂ ⊇ ℚ`, `i` | `3² ≡ 2 mod 7`; `ε = 1/(2K+2) ≤ 1/2`, `Kε < 1/2`; real `y` has `‖y − i‖ ≥ 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.3, 1.4, 2.4, 4.2, 4.3, 5.2, 6.3, 7.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | #9179 | yes: distortion, (b), (c) | |
| 2.1, 4.4, 5.2, 5.3, 5.4 | ResolutionInPositiveCharacteristicPartIV §3.2 | #9179 | yes: (b) | |
| 5.4, 6.4 | ResolutionInPositiveCharacteristicPartIV §3.3 | #9179 | yes | |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §3.4 | #9179 | yes: (b) | |
| 1.1, 1.3, 1.4, 5.3, 5.4, 7.1 | ResolutionInPositiveCharacteristicPartIV §3.5 | #9179 | yes: (a)–(c) | |
| 5.1 | ResolutionInPositiveCharacteristicPartIV §3.6 | #9179 | yes: (b) | |
| 1.4, 2.5, 3.1 | ResolutionInPositiveCharacteristicPartIV §1.2 | #9179 | yes: (b)–(d) | |
| 3.2, 4.3, 5.1 | ResolutionInPositiveCharacteristicPartIV §§2.1, 2.2 | #9179 | yes | |
| 3.3, 4.4, 5.2 | ResolutionInPositiveCharacteristicPartIV §§5.1, 5.4, 5.5 | #9179 | yes: 5.4(a), 5.5(a), (b) | |
| 5.4, 6.1, 6.3, 6.4, 7.1 | ResolutionInPositiveCharacteristicPartIV §§6.1, 6.2, 6.4 | #9179 | yes: §6.1 = `IsPotentArc` clause by clause; 6.2(c), (d) | |
| 2.1, 2.4, 2.7, 4.3, 5.2, 5.3 | ResolutionInPositiveCharacteristicPartIV §6.3 | #9179 | yes: (a)–(c) | |
| 2.1–2.6, 3.2–6.1, 8.1 | ResolutionInPositiveCharacteristicPartIV §§7.1, 8.3, 9.1, 9.2 | #9179 | yes: 7.1(b), 8.3(i), (ii), DE_p, PA_p | |
| 6.3, 6.4 | ResolutionInPositiveCharacteristicPartIII §1.2 | #9170 | yes | |
| 7.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | #9170 | yes | |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §§1.1, 1.2, 1.4, 2.1, 2.3, 3.1, 3.3 | #9170 | yes: 1.2(a), (c); 1.4; 3.3(ii) | |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §§1.4, 2.4, 3.1, 3.3, 4.1, 4.2 | #9170 | yes: 1.4(d); 2.4(ii); 3.1(b); 3.3(iii); 4.1(o), (i), (ii); 4.2(a) | |
| 7.4 | ResolutionInPositiveCharacteristicPartIII §§2.1, 2.2, 3.1 | #9170 | yes: 2.2(i); 3.1(a) | |
| 8.1 | ResolutionInPositiveCharacteristicPartIII §4.2 | #9170 | yes | |
| 3.3, 4.4, 5.1, 5.2 | ResolutionInPositiveCharacteristicPartVI §§4.3, 5.4, 7.1, 8.4, 10.3, 10.4 | #9165 | yes: `J = m·n·n·(p^m)^ρ`, `Λ`; 5.4(a), (b); 10.4(b), (c) | |
| 1.2, 2.1, 4.4, 5.1, 6.3, 6.4, 7.1, 7.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | #9181 | yes: (a), (d), (f) | cited by title |
| 6.4, 7.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | #9181 | yes: (a), (b), (d) | cited by title |
| 6.2, 6.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | #9181 | yes: (a), (b) | cited by title |
| 2.1, 4.1 | DerivedDeRhamCohomology §0.27 | this pull request | yes: (1); (2), (3) | C02 |
| 6.3 | DefectOfValuedFields §4.3 | this pull request | yes | |
| 2.1, 4.4, 7.2 | DefectOfValuedFields §§1.1, 4.1, 8.1 | main | yes | |
| 1.2, 7.2 | LocalFieldsRamificationPartII §§2.2, 2.3, 5.1 | main | yes | |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | main | yes | |
| 6.2, 6.3, 7.1 | MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5, 6.4 | #7675 | yes | |

Downstream use: `(AC)_k`, which ResolutionInPositiveCharacteristicPartIII §4.3(iii) consumes (7.3), 9 clauses: k perfect of characteristic p → Mathlib `PerfectField`, `CharP`; K over k in one universe → Mathlib; A finitely generated with fraction field K → Mathlib `Algebra.FiniteType`, `IsFractionRing`; M finite → Mathlib `Set.Finite`; v a log valuation trivial on k → Part III §1.1; capped motions, costs, contraction → Part III §§4.1, 3.1; R > 0 → Mathlib `Hyperreal`; β_R, α_R for every complement → Part III §§1.4, 4.2(a); Abhyankar → Part III §1.2.
Downstream use: PA_p (6.1, Part IV §9.2), 8 clauses: F complete ultrametric of characteristic p → Mathlib; k perfect subfield → Mathlib `Subfield`, `PerfectRing`; all radii → hypothesis; x a p-basis → `TauCeti.IsPBasis`; k(x) dense → `Dense`, `Subfield.closure`; κ_F → `Subring.unitClosedBall`, `IsLocalRing.ResidueField`; p-independence → `TauCeti.IsPIndependent`; potent arc → `IsPotentArc`. The statement elaborates.
Downstream use: DE_p (5.4, Part IV §9.1), 3 clauses: Z complete, algebraically closed, ultrametric, characteristic p → Mathlib; defect field → Part IV §7.1 (its companion file's `DefectField`); emptiness → Mathlib `IsEmpty`. A test statement on copies of Part IV's six declarations elaborates; see C01.

- Source locators: 40 OAI26lib locators in the README, one source. The fifteen sampled sections were read in 17 files of the library at commit 25d68c0, the scale file and the statements behind 5.3, 6.1 and 7.3 among them.
- Library declarations opened at the pins: Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.isPIndependent_option_iff`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`, `TauCeti.isPBasis_empty_iff_perfectRing`, `isLocalRing_unitClosedBall`, `PowerSeries.HasGaussNorm.subring`; Mathlib `spectralNorm_unique`, `trace_eq_sum_embeddings`, `IsKrasner`, `PowerSeries.rescale`. Neither library has a potent arc or a p-basis of an intersection.
- Cross-roadmap citations resolved: 57 distinct sections of Parts III, IV and VI at #9170, #9179, #9165; three units of Part II at #9181; six sections of MetricUltraproductsOfNormedRings at #7675; seven on main; two added here.
- Automatic checks at this head: every check passed. Dependency check: "depcheck: 151 roadmaps, 783 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 689413f35e3f", with the citations of Parts III, IV, VI and MetricUltraproductsOfNormedRings read at their open heads.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning. The elaborated types of `IsPotentArc` and `exists_isPotentArc_of_residue_rank_lt` agree with README 6.1, and no binder is lost. `simp`, `rfl`, `infer_instance`, `aesop` and an anonymous-constructor `exact` do not close the theorem.
- Filed text: 19 sections compared (board issue 40831, §§1–19), with the end goal; departures: none. Filed §18 is 7.3, with the complement of `O(R)` made explicit and the filed status kept; the filed "v∘α_R" is written α_R∘v.
- Overlap check: read ResolutionInPositiveCharacteristicPartIV (#9179), PartVI (#9165), PartIII (#9170), PartII (#9181), PartV (#7897), and DefectOfValuedFields and LocalUniformization on main; nothing shared. Part IV owns DE_p and PA_p as propositions and potent arcs; Part III owns `(AC)_k` as a proposition and takes the rescaling of 7.4 by statement; this roadmap owns the routes, 2.7 and 7.4.

Source independence: 14 passages compared with 1 source (OAI26lib, docstrings and statements in 17 files); none shares wording beyond formulas. Largest share: OAI26lib, 40 of 40 locators. Contents compared with the library's file layout: independent; the order of the layers is forced by the needs lines (5.4 needs 4.4 and 5.3, 6.1 needs 5.4, 6.4 needs 6.1, 7.2 needs 6.4 and 7.1, 7.3 needs 7.2 and 7.4).
Research link: The four headlines are the defect-field, potent-arc and Abhyankar-step statements through which the OpenAI collection (OAI26lib, 2026) reaches log resolution in characteristic p, the input DivisorClassesOnSurfacesOverFiniteFields names for function-field BSD. This rests on the README and on the closed terms of OAI26lib.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math, lean/OAI at 25d68c0 (unrefereed) carries all four headlines, whose declarations I opened. Field: valuation theory and algebraic geometry, mathematics. No cited author matches the pull request's author. Lowest rung: Tau Ceti p-bases and unit balls.

## Not verifiable

- OAI26lib files outside the sample (Unramified/Extension, Unramified/Trace, NontrivialShift, Specialization, FiniteMotion, GaussCylinder/PBasis and Reduction, Saturation) were not reopened in this round; the README's text for them is unchanged since the head the previous review read.
- The suppliers Parts II, III, IV and VI and MetricUltraproductsOfNormedRings were read at the heads of their open pull requests, which can still change their section ids.

## Source issues

- none

## For the human reviewers

- Parts II (#9181), III (#9170), IV (#9179), V (#7897), VI (#9165) and MetricUltraproductsOfNormedRings (#7675) are open; this pull request cannot merge before them. The description's task list still shows Part II with no pull request.
- Whether 5.4 should be stated in `Suggested.lean`: it is statable at the pins only by copying about seventy lines of ResolutionInPositiveCharacteristicPartIV's Lean definitions (C01).
- Licence: `IsPotentArc` in `Suggested.lean` has OAI26lib's name, argument order and five clauses, and the headline restates `exists_potent_arc_of_residue_rank_lt` (Arcs/RationalPotency.lean). The README records the repository as Apache-2.0.
