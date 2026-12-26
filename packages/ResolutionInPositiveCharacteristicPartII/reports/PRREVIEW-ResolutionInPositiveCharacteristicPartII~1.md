# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at 280cdfa)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding (P2). Three of the five supplier sections this pull request adds restate theorems that the open pull request of ResolutionInPositiveCharacteristicPartIII adds to the same three suppliers: the graded ring of a valuation, p-bases of function fields, and valuation p-bases of function fields. Part III comes earlier in the merge order, so once both merge each statement would have two owners. No defect was found in the roadmap's own statements, in its Lean file or in how it carries the filed text. There are two small corrections, no format notes, and one licence question for the human reviewers.

## R01 (P2) — Three supplier additions restate what ResolutionInPositiveCharacteristicPartIII's open pull request (#9170) adds to the same suppliers, so once both merge each supplier states these theorems twice

Part III comes before this roadmap in the merge order, and this pull request's merge-order paragraph names its pull request as a prerequisite. If both merge as they stand, LocalFieldsRamificationPartII, DerivedDeRhamCohomology and DefectOfValuedFields each get two sections, and two sorried `Suggested.lean` theorems, for the same statements. An implementer would prove each one twice, and a later citation could land on either copy.

How I know, comparing this head with Part III's head:

- **LocalFieldsRamificationPartII.** This pull request's **5.7 Graded rings of valuations** (supplier README line 1385) states, in (a), that gr_v A is a graded domain whose homogeneous elements are the symbols. In (c) it states that trdeg_k gr_v A ≤ trdeg_k A, that trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v, and the coarsening inequality. Part III's **5.7 The graded ring of a valuation and Gauss valuations** (same file, line 1385 at its head) states the same results in its (a), (b), (c) and (d).
- **DerivedDeRhamCohomology.** The last sentence of this pull request's §0.27(f) says that over a perfect k, a finite family of a finitely generated K is a p-basis exactly when it is a separating transcendence basis. Its (b) gives the Jacobian criterion and its (d) the lifts into power series. Over a field, all three are Part III's §0.27 *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* (line 409 at its head), clauses (c), (a) and (b). In Lean, this head's `DerivedDeRham.isPBasis_iff_isTranscendenceBasis_and_isSeparable` and Part III's `DerivedDeRham.isPBasis_iff_isTranscendenceBasis` state the same equivalence.
- **DefectOfValuedFields.** This pull request's §2.7(c) says a valuation p-basis exists exactly when [K : Kᵖ] = (Γ : pΓ)·[κ : κᵖ], that is, when K is inseparably defectless, and that its entries can be taken in any subring with fraction field K. Its §8.5(b) says that a function field over a perfect k has no transcendence defect exactly when it has a valuation p-basis, which then has trdeg(F/k) members. Part III's §8.5 *valuation p-bases of function fields over a perfect field* (line 1553 at its head) states the same in its opening paragraph and its (b) and (c). In Lean, `exists_valuation_pBasis_iff_isInseparablyDefectlessField` here duplicates `exists_isValuationPBasis_iff` there.

This README depends on the overlap in four places. Section 1.4 takes the graded ring and its symbols from LocalFieldsRamificationPartII §5.7(a), which is Part III's §5.7(a). Section 8.3 cites §5.7(c) for trdeg_k gr_W K ≤ n, which is Part III's §5.7(b). Sections 4.2 and 8.2 cite DerivedDeRhamCohomology §0.27(f), which is Part III's §0.27(c).

The smallest change: Part III keeps the overlapping statements, as the earlier owner. Cut each of the three additions down to what Part III's sections do not state, and cite Part III's sections for the rest (by title until the ids are settled, see C01). That would leave, for instance:

- in §5.7: the linear-independence criterion, the ℤ-independence criterion over κ_v, Gauss valuations on monoid algebras with the graded-domain clause, and the localisation and finite-generation clauses;
- in §0.27: the ring statements (a), (c), (e) and (g), and the ring forms of (b) and (d);
- in DefectOfValuedFields: §2.7(a), (b) and (d), and §8.5(a).

Alternatively, one of the two pull requests carries a merged section and the other cites it. ResolutionInPositiveCharacteristicPartVII cites this pull request's three sections by title and would follow.

## C01 — Three supplier ids that this pull request uses are also used by other open pull requests

DerivedDeRhamCohomology §0.27 is also added by the open pull requests of Parts V, III, VI and VII; LocalFieldsRamificationPartII §5.7 by those of ValuationsOfOrderedFields and Part III; DefectOfValuedFields §8.5 by Part III's. Whichever pull request merges second renumbers its addition and its citations. Parts V and III come before this roadmap in the merge order. Until this pull request renumbers, its citations would name their sections: for example, "DerivedDeRhamCohomology §0.27(f)" in 4.2 would point at Part V's §0.27, which has only clauses (a)–(c), about local rings.

## C02 — The description understates what the change does outside this folder

The description's validation line says that no file outside this roadmap's folder changes, and its list of supplier additions says of the supplier folders that "nothing else in those folders changes". Both understate the change. Besides the new README sections, the head appends theorems to the four suppliers' `Suggested.lean` files: three in SaturationAndQuantifierElimination, two in DefectOfValuedFields, and one each in DerivedDeRhamCohomology and LocalFieldsRamificationPartII. In all, eight paths outside this folder change. This matters because a pull request may change another roadmap's folder only to add sections to a supplier, and those additions are reviewed as part of this work. A reader who trusts the description would not open the four supplier folders, and would miss the declarations their Lean files gain. Suggested wording: drop the claim that nothing outside the folder changes, and write "Supplier additions: new sections at the end of a layer, with their declarations appended to each supplier's `Suggested.lean`; nothing else in those folders changes."

## Verified sound

k is perfect of characteristic p in the rows that need it; ε is a positive infinitesimal; deg is the degree log valuation on k(t).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (b), (c) | v = ½·deg, w = deg on k[t]; p-adic v on ℚ(t), A = ℤ[t] | v(c) ≤ 0 and v(c⁻¹) ≤ 0 give v(c) = 0; v(p) = −1 without k ⊆ A | true; Check right | none |
| 1.1 locator | OAI26lib LV/Basic.lean, LV/Subalgebra.lean | `LogValuation` structure; `LeOn` is v ≤ w on a subalgebra | supports text | none |
| 1.2 (a)–(c) | L = {0}, U = {1/m}; ℤ² lexicographic ↦ aε + bε² | 0 < ε < 1/m cofinitely; (1, −N) ↦ ε − Nε² > 0; ℝ fails both | true | none |
| 1.2 locator | VF/Ultrapower.lean, VF/Embedding.lean | spec: ordered field, surjection from ℕ → ℝ, order via `hyperfilter ℕ`; `realizes_countable_cut` (L < U countable); `exists_infinitesimal_embedding` (countable G) | supports (b), (c) | none |
| 1.4 | weights (1, ½) on k[s, t]; coordinates (s, t − s) | v(t) = ½ ≠ 1 with r = 1 < 2; v(t − s) = 0 ≠ 1, symbols coincide | each hypothesis needed | none |
| 1.5 Checks | P = {id}: \|x\|, x²; entry (0, 1) | x² forces 4 = φ(2) = 2φ(1) = 2; (0, −1) underivable, (−1, 0) by weakening | true | none |
| 2.1 uniqueness Check | degree weight of k[t], λ(1/(1 + t)) = 1, shifts at −ω + r | product rule: c·tⁿ·t^(r−n)λ(t^(n−r)g) = c·t^r λ(t^(n−r)g); new component 1 at −ω | second weight, as claimed | none |
| 2.2(b) headline | χ = a + b√2; χ = a + b; J = ∅ | W(s + t) = √2, lead t; collapsed lead(s + t) = s + t ∉ P_d; trivial weight | true; injectivity needed | none |
| 2.2(c) | M = ℤ/2; finitely supported ℝ → ℕ | 2χ(1) = 0 forces χ(1) = χ(0); rank ≤ continuum handled by the `…_lift_rank_le` lemma | true | none |
| 3.1 | p = 2, A = k[t², t³], x = (t³) | C_0(t²) = t ∉ A; C_1(t⁵) = t, t²·t^j ∈ A; OAI `CartierFrame` has trdeg coordinates | d = 1 fails, t² works | none |
| 3.2 | p = 2, −ord_t; x = (t), (1 + t) | term values −2·ord c_0 and −2·ord c_1 − 1 differ in parity; 1 + (1 + t) = t: −1 < 0 | true both ways | none |
| 3.2 locator | S/CartierFrame/Basic.lean | `IsAdaptedPair (m g : LogValuation)`; README takes any function m, declared as its own wider notion | consistent | none |
| 3.4 | x = (t), y = (1 + t), y = (t^(p+1)), reverse | λ = 0 − 1 − 0 = −1; λ = −p − 1 + (p + 1) = 0; reverse λ = +1 > 0 | true; agrees with 3.2 | none |
| 4.5 | Taylor shift, degree weight; u = t + t², p odd | σ_j(t^m) = C(m, j)t^(m−j), degree m − j; σ_1(t) = 1/(1 + 2t), not homogeneous | true; homogeneity needed | none |
| 4.5 locator | G/Weight/Motion.lean, G/Weight/BasisShift.lean | `GradedMotion`; `gradedMotion_of_shift`: p prime, `CharP K p`, homogeneous x, q, no perfectness | matches statement | none |
| 4.7 | Taylor shift, f = t^a, R = 1 | words of degree > a kill t^a; weighted values a − deg w, maximum a at the empty word | true | none |
| 5.2 | X = s = ℝ≥0, c(x) = x, m = deg | orbit value at t = max(1, x) = max of entry (1, max(1, x)) and (x, x); at t², max(2, 2x) | true | none |
| 5.3 | Taylor shift c = 2, μ = g = 2·deg | ((t), t): μ(t) = g(t) = 2, m(t) = 1 ≠ 2; ((t), 1) adapted to both | true | none |
| 6.1 | A = k[t], L = {t}, cost 0, m = deg | g = 2·deg contracted at 0, g(t) = 2 ≠ 1: not a refinement; cutoff with b = 0 | true | none |
| 6.2 Checks | X = ∅; trivial m; k = 𝔽_p(u), A = K = k | Z = ∅; every frame adapted to (m, m); no frame since u ∉ Kᵖ | true | none |
| 7.1 | cusp, M = {t², t³}; M = {1} | smooth off (t², t³); S = M resolves (Part I §3.3 Check); S = {1} | true; OAI `MarkedAlgebra` fields match | none |
| 7.4 | k[t], G = {1, t}; k[s, t], M = {s} | ½·deg ≤ W on G, hence on A; v(s) = 1 ≤ 1, v(t) = 2 > 1 | true; OAI `le_weight` needs v trivial on k, as stated | none |
| 8.1 | tilt family on k[t], M = {t} | tilt_x = (1 − depth)·deg on K; r_x(t^a) = −a·depth; ((t), 1) adapted | true; OAI `ValuationFamily`, `HasFiniteCover` match | none |
| 8.2 | cusp p = 2, depth 0 and depth 2ε | x(t) = 0 gives tilt(t²) = 2 = W(t²); homogeneous denominators c·t^a, a ≥ 2, tilt = a − aε < a | true | none |
| 8.3 headline | route steps 1–7; k[t], cusp | m(x)(x_i) ≥ W(d^(2p)) + W(x_i) − W(d^(2p)); 1.4 with r = n ≥ trdeg gr_W K; mark gap ≤ W(f) − depth | route complete given SR_k | none |
| 8.4 | tilt family, f = t^a | N = 1, b = {t^a}, b′ = {1}: r_x(t^a) = a·x(t) = b(x), r_x(1) = 0 | true; OAI `HasIdealValues` takes all f ∈ A, 0 trivial | none |
| 9.2 headline | cusp graded by degree; J = ∅ | marked cusp with I = a; affine case; Lean: `CharP K p` from `CharP k p`, `EssFiniteType` from `FG` + fraction field | true given SR_k, RC_k | none |
| R01: LocalFieldsRamificationPartII §5.7 | this head vs Part III's head | trdeg gr ≤ trdeg: (c) here, (b) there; rr formula: (c) and (c); coarsening: (c) and (d); domain: (a) and (a) | stated twice | R01 |
| R01: DerivedDeRhamCohomology §0.27(f) | this head vs Part III's §0.27(c) | K f.g. over perfect k: finite p-basis ⟺ separating transcendence basis; two Lean theorems | stated twice | R01 |
| R01: DefectOfValuedFields §§2.7(c), 8.5(b) | this head vs Part III's §8.5 | existence ⟺ [K : Kᵖ] = (Γ : pΓ)[κ : κᵖ]; function field ⟺ no transcendence defect; count trdeg | stated twice | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | open head | yes | (c), (d) |
| 1.2 | SaturationAndQuantifierElimination §0.4 | main | yes | Keisler, countably incomplete |
| 1.2 | SaturationAndQuantifierElimination §3.1 | main | yes | language of ordered groups |
| 1.2 | SaturationAndQuantifierElimination §3.5 | this head (addition) | yes | (i), (iii) |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | Abhyankar inequality |
| 1.4 | ResolutionInPositiveCharacteristicPartIII §3.6 | open head | yes | (ii), same hypotheses |
| 1.4 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | gr, symbols; see R01 |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | induction, f ≤ f′, closure |
| 1.5 | ResolutionInPositiveCharacteristicPartIII §1.5 | open head | yes | (c), (d), API |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | weight, (a)–(c), API |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | ℕ^J-gradings |
| 2.2 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | (a), (d), API |
| 3.1 | ResolutionInPositiveCharacteristicPartIII §2.2 | open head | yes | denominator |
| 3.2 | ResolutionInPositiveCharacteristicPartIII §2.1 | open head | yes | (a), (b) |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | orthogonal frame, adapted pair |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation basis |
| 3.2 | DefectOfValuedFields §2.7 | this head (addition) | yes | definition |
| 3.3 | DefectOfValuedFields §2.7 | this head (addition) | yes | (a) |
| 3.3 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a); see C01 |
| 3.3 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | (a) |
| 3.4 | ResolutionInPositiveCharacteristicPartIII §2.4 | open head | yes | (o)–(iii) |
| 4.1 | ResolutionInPositiveCharacteristicPartIII §3.1 | open head | yes | definitions, (a)–(d) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | infinite order = maps into B⟦u⟧ |
| 4.2 | ResolutionInPositiveCharacteristicPartIII §3.2 | open head | yes | (i) for any subalgebra; (iii) compared |
| 4.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (f); see R01, C01 |
| 4.3 | ResolutionInPositiveCharacteristicPartIII §3.3 | open head | yes | (ii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIII §2.4 | open head | yes | (iii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIII §3.3 | open head | yes | (iii) |
| 4.5 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a) p^r-bases; (d) for a Check |
| 4.6 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | words, (a) |
| 5.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | open head | yes | (c) |
| 5.1 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | (i)–(iii); (ii) an outline, said |
| 5.2 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | (iv) |
| 5.3 | ResolutionInPositiveCharacteristicPartIII §5.2 | open head | yes | outline, said |
| 6.1 | ResolutionInPositiveCharacteristicPartIII §5.3 | open head | yes | (a), (b); marks M there |
| 6.2 | ResolutionInPositiveCharacteristicPartIII §5.4 | open head | yes | conclusion of `exists_refinement` |
| 6.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (f), second Check only |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | definition, (a), (b) |
| 7.1 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off, resolves; cusp Check |
| 7.1 | ResolutionInPositiveCharacteristic §4.2 | open head | yes | unit-span Check |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | (a)–(c), depth-0 criterion |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | (c) |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (a)–(c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | definitions, (a), (b) |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | regular ⟺ formally smooth |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | depth-0 criterion |
| 8.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a), (f), (g); see C01 |
| 8.3 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | (c) inequality; see R01 |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | (a), (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | resolving centre |
| 9.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | finite cover |
| 9.1 | ResolutionInPositiveCharacteristicPartV §7.4 | open head | yes | Lean statement matches `ResolvingCentres` |
| 9.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | Lean definitions identical |
| 9.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | `IsGrading`, `IsFiniteHomogeneousSpan` |
| 9.2 | ResolutionInPositiveCharacteristic §4.2 | open head | yes | `GAR` identical |

Downstream use: 9.2 (SR_k and RC_k imply GAR_k), 9 clauses: k perfect of characteristic p → Mathlib `PerfectField`, `CharP`; K and finite J → Mathlib; A finitely generated with fraction field K → `Subalgebra.FG`, `IsFractionRing`; the grading → ResolutionInPositiveCharacteristic §4.1 (`IsGrading`); a nonzero finite homogeneous span → §4.1 (`IsFiniteHomogeneousSpan`); smooth off → §3.3 (`IsSmoothOff`); SR_k → 6.2 / Part III §5.4; RC_k → 9.1 / Part V §7.4; resolves → §3.3 (`Resolves`, with LocalUniformization §2.6 and SchemeAndStackFoundations §4.26).

Downstream use: 8.3 (finite frame cover given SR_k), 7 clauses: K of characteristic p, essentially of finite type → Mathlib; marked algebra → 7.1 / Part V §1.2; valuation family → 8.1 / Part V §2.3; common-maximum formulas → 1.5 / Part V §2.2 (`TropicalBound`) with the parameters of 7.2 and the tilts of 7.3; Cartier frames → 3.1 / Part V §2.1 on `TauCeti.IsPBasis`; adapted pairs → 3.2; SR_k → 6.2.

Downstream use: 2.2(b) (weights of multigradings), 4 clauses: finite J and fraction field → Mathlib; grading → ResolutionInPositiveCharacteristic §4.1; weight → 2.1 / Part V §1.1 (`Weight`); homogeneous → `Weight.IsHomogeneous`.

- Source locators checked against the text: the 15 sampled targets, through about 60 OAI26lib declarations in 25 files at commit 25d68c0 (read through the sources service); also Tei03 §2.3 (p. 11) and Proposition 3.5 (p. 19). No README locator is flagged unverified.
- Library declarations opened at the pins: Mathlib `Module.Free.exists_linearMap_injective_of_lift_rank_lt` and `…_of_linearIndependent_of_lift_rank_le` (LinearAlgebra/Dimension/Free.lean), `ArchimedeanClass.mk_one` (Algebra/Order/Ring/Archimedean.lean), `Hyperreal.archimedeanClassMk_epsilon_pos`, `HahnSeries.leadingCoeff`, `RingHom.rangeRestrictFieldEquiv`, `LocalSubring.exists_le_valuationSubring`; Tau Ceti `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.IsPBasis.coordDerivation`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.gauss`, `Valuation.le_gauss_iff`.
- Cross-roadmap citations resolved: 57 on *Needs:* lines (table above), plus the comparisons in the Conventions and Scope (LocalUniformization §§0.1, 1.2, 2.6; SchemeAndStackFoundations §4.26; NashBlowups §§5.1–5.3; EnhancedDerivedSheaves §E1.6; PadicDifferentialEquationsAndRigidCohomology §RD.0.48; ClassicalAdicEtaleCohomology §5.3; ValuationsOfOrderedFields §4.2; DerivedDeRhamCohomology §0.23; DefectOfValuedFields §§2.5, 8.1), each found where cited.
- Lean: `lake env lean` elaborates the file with three `sorry` warnings only. The elaborated types of the three theorems match README 2.2(b), 8.3 and 9.2. The restated definitions agree body for body with the Lean files of Part I, Part V and Part III, up to field names; `CartierFrame.IsAdapted` is wider, as 3.2 says. A one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the three.
- Automatic checks, rerun here: full gate OK; dependency check 0 problems (151 roadmaps, 784 edges); section check 0 findings; supplier-gap check 0.
- Filed text: 11 sections compared (board issue 40703); departures: none.

Overlap check: read ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization. Part III owns log valuations, orthogonality, log volume, motions, orbits, extension data and SR_k, cited here. Part V owns the vocabulary of its Layers 1–2 and RC_k, cited here. Part III and this pull request both add the graded ring of a valuation, field p-bases and valuation p-bases of function fields to the same suppliers (R01). Parts IV, VI, VII and LocalUniformization share nothing this roadmap owns.

Source independence: 21 passages compared with 2 sources: the 15 sampled targets, plus 2.1, 6.1, 8.1 and the 9.2 route, against OAI26lib's statements, docstrings and proof comments, and the definition of the graded ring in the LocalFieldsRamificationPartII addition against Tei03 §2.3. Nothing is shared beyond formulas and standard phrases. Largest share: OAI26lib, 48 of the README's 48 locators. Contents compared with OAI26lib's module folders: independent (Layers 3, 4 and 8 each draw on three or more folders, and the order follows the *Needs:* lines).

Research link: the graded ring of a valuation and its transcendence-degree formula, which 1.4 and 8.3 use, are the tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5, the latter credited there to Spivakovsky and Piltant). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Weight` in `Suggested.lean` has the thirteen fields of openai/math's `Weight` (lean/OAI/AlgebraicGeometry/Resolution/Graded/Weight/Basic.lean at 25d68c0, Apache-2.0), in the same order and renamed (`coeff` → `comp`). `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` follow that repository's structures in the same way. Whether attribution is needed is for a human to decide.
