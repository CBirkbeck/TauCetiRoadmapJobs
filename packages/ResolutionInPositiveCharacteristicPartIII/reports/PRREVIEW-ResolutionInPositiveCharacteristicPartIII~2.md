# Review of ResolutionInPositiveCharacteristicPartIII (pull request #9170 at 09aa2c4)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the folder is unchanged since the head the earlier review read, and a fresh pass found every statement true on the degenerate cases computed, every sampled locator matching the library, the four headline statements elaborating with `sorry` as the only warning, and the dependency and section checks clean. Three small corrections, none blocking: supplier ids and one supplier section that another open pull request also adds, one sentence of the description, and the missing consumer entries in the three suppliers; no format notes. Left to the human reviewers: the reuse of the library's declaration names, and the order with the pull request of ResolutionInPositiveCharacteristicPartII in two supplier folders.

## C01 — Three supplier ids added here are also added by other open pull requests, and for two of the three folders the description states no order with the pull request of ResolutionInPositiveCharacteristicPartII

The second to merge renumbers its addition and its citations. LocalFieldsRamificationPartII §5.7 is also added by #8690 and #9181; DerivedDeRhamCohomology §0.27 by #7897, #9143, #9165 and #9181; DefectOfValuedFields §8.5 by #9181.

The description settles this for one folder only: "this pull request merges first and #9181 is rebased on it, citing the §8.5 added here". But #9181 at its head also adds to LocalFieldsRamificationPartII a §5.7 "Graded rings of valuations" (the object of this pull request's §5.7, written additively) and to DerivedDeRhamCohomology a §0.27 "p-bases of rings". A reader of the description cannot tell that the same rebase is owed there. A sentence that would be right: "#9181 also adds a §5.7 on graded rings of valuations to `TauCetiRoadmap/LocalFieldsRamificationPartII` and a §0.27 to `TauCetiRoadmap/DerivedDeRhamCohomology`; it is rebased on this pull request there too, and cites the §5.7 added here for the graded ring."

## C02 — "Everything else named in the README is a consumer, not a prerequisite" is not true of the comparisons

The README names, as comparisons that nothing uses, ValuationsOfOrderedFields §2.3(b) (in the API of 1.4; an open pull request), SaturationAndQuantifierElimination §§0.4 and 3.2, LocalUniformization §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48 and AdicSpaces §1.2 (Scope, "Compared, not used"). None is a consumer. The paragraph headed "Dependencies (…)" also names no roadmap, so the suppliers must be read off the merge-order block. A sentence that would be right: "Suppliers: LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields, JetSchemesAndArcSpaces and ClassicalAdicEtaleCohomology on main, and ResolutionInPositiveCharacteristicPartV (open); the other roadmaps named in the README are consumers or comparisons."

## C03 — None of the three suppliers names this roadmap among its consumers

The README of LocalFieldsRamificationPartII, of DerivedDeRhamCohomology and of DefectOfValuedFields at this head does not contain the name ResolutionInPositiveCharacteristicPartIII, so a reader of a supplier cannot see which roadmap its new section serves. One entry under `## Downstream consumers` in each would do: this roadmap, naming §5.7 (used in 1.2, 3.5, 3.6, 4.1), §0.27 (used in 2.4, 3.2, 4.1) and §8.5 (used in 2.3) respectively.

## Verified sound

| Statement | Instances tried | Values on the roadmap's side | Values on the other side (library, source or independent) | Result |
|---|---|---|---|---|
| 1.1 log valuations, (c), (d) | −ord_t at (1, t−1); lexicographic ℤ² on k(s,t), first projection | −ord_t(t) = −1, value 0 at 1+t; coarsening ring k(t)[s]_(s) ∋ 1/t | ord_t(1+(t−1)) = 1 > 0 = max; v(1/t) = (0,1) > 0, so 1/t ∉ O_v; library `LogValuation`, `LeOn` match | holds |
| 1.2(d) independent symbols | P = X on x = (0); x = (t) for −ord_t; (s,t) for the φ-valuation | −∞ ≤ −∞ passes, excluded by v(x_i) ≠ −∞; v(P(t)) = −min i; v(s−t) ≤ −2 < −1 | top-degree part of P has value γ iff its image in gr is nonzero; both directions recomputed | holds |
| 1.4 scales | R = 0; R = ε on 3ε+ε², ε²; R = ε² on ε; line ℝ(1+ε) | α₀ = β₀ = id; β_ε = 3ε, 0; α_(ε²)(ε) > 0; projection of 1 is −ε | β∘β = α + s·s_R(R)·R = β; pinned `closedBall` is `Ici c`, `ball` is `Ioi c`: O(R), o(R) | holds |
| 1.6 ultralimits (headline) | principal U; v_i = −ord_t/(i+1); constant −1/2 | w = v_(i₀); O_w = k[t]_(t), w(t) < 0; −1/2 fails c(2v) = 2c(v) | library `exists_ultralimit`: same hypotheses and conclusion; sums x^(m′)y^m with mm′, multiples x^r with mt recomputed | holds |
| 2.1 orthogonal p-monomials | x = (t), g = −ord_(t−1), c = (1, −1); p = 2 | g(1−t) = −1 < 0 = g(1); C_e(t^m) = t^⌊m/p⌋ | for p = 2, 1+t = 1−t, same; library `OrthogonalPMonomials` is the same inequality, `coeff`, `of_coeff` give (a) | holds |
| 2.2 denominators | A = k[t², t³], p = 3; n = 0 over 𝔽_p(s) | C_0(t³) = t ∉ A; m = 3j+2e gives j ≥ 0 for m ≥ 2 | m = 2,3,4,5 give j = 0,1,0,1; [k:k^p] = p, no frame of length 0; library `exists_denominator` | holds |
| 2.3 Abhyankar ⇔ orthogonal p-basis (headline) | −ord_t on k(t); φ-valuation on k(s,t); n = 0 | (t) orthogonal, trdeg gr 1 = 1; v(s−t) ≤ −2; empty basis orthogonal | p^n = e·f ≤ p^(rr)·p^(trdeg κ) ≤ p^n forces equality; library needs `PerfectRing k p`, essentially finite type: both implied | holds |
| 2.4 log volume | y = t+t^p, t−1, t^(p+1) | λ = 0; λ_g = 0+0−(−1) = 1; J = t^p, λ = 0 | (i) recomputed: λ ≤ Σv(x)−Σw+b; library `logVolumeBound_zero_iff`, `cartierTerm_le` with card·(p−1)·b | holds |
| 3.3 contraction of shifts | shifts by 1 and by t on −ord_t, f = t²; g = −ord_(t−1) | costs −1, 0; σ_1 t² = 2t², σ_2 t² = t²; g(σ_1(t−1)) = 0 > −1 | term value p(m(a)−rc)+m(x^e)−tc = m(a^p x^e)−jc; library bound `v d + c ≤ v (x i)`, conclusion card·b | holds |
| 3.4 orbit valuations | Taylor shift on k[t], m = −ord_t, c = 0, −1/2, −2; f = t+t² | μ = 0; μ = c·ord f; μ = m; μ(t+t²) = 0 at order 1 | −ord D^(J)f + cJ ≤ −i₀ + J(1+c) ≤ c·i₀ for J ≤ i₀, < c·i₀ beyond; library `IsOrbit`, `OrbitOn`, `tropicalBounds` | holds |
| 3.5 symbol height | M = ∅, N = {t}, c = −1; f ∈ k | v(t) = −1 ≤ v(1)−1, h({t}) = 1; constants have σ_j f = 0 | elements algebraic over k are fixed by σ (σ(b)^p = σ(b^p)), so no false gain | holds |
| 3.6 chains, agreement | ν₀ = 0, ν₁ = deg on k[t]; ψ = evaluation at 0; valuations not trivial on F | r = 1 ≤ 1; ψ(t) = 0 with ν₁(t) = 1: r = 1 > 0 | route needs only ν₀ = ν_r on F, from a and 1/a; library `chain_length_le_trdeg` has the same four hypotheses | holds |
| 4.1 capped motions | Taylor shift, y = (t), v = −ord_t; shift by t, M = {t}; identity motion | tests pass at c = −1; −1+c ≤ −1 forces c ≤ 0 | identity motion is excluded by "σ_j(f) ≠ 0 for some j > 0"; library `exists_of_finite_tests`, J(d) = pd + d·card·(p−1) | holds |
| 4.2 (AC)_k and (a) | C ∋ 1, C₀ ∋ 1+ε² at R = ε; v(s) = −ε, v(t) = −ε² | β(1) = 1, β₀(1) = 1+ε²; β₀∘v(t) = 0 | c + sR ∈ o(R) forces c ∈ C ∩ O(R) = 0, then s = 0; library `isAbhyankar_of_coarsening` for one complement | holds |
| 4.3 Abhyankar from contraction | v(s) = −ε, v(t) = −ε²; Π ≡ true | dim W∩O(ε²) = 1 < 2, R = ε²; β(aε+bε²) = aα(ε)+(as+b)ε², injective | library `exists_last_scale`, `isAbhyankar_last_induction` (trdeg finite, Π stable under maps) match | holds |
| 4.4 finite orthogonality test (headline) | n = 0; k infinite, A = k[t], the −ord_(t−a) | S = ∅, Z = {(∅,1)}; (y) orthogonal iff p ∤ ord_(t−a)(y) | e = p, f = 1 at each a, so the p values must fill ℤ/p; finitely many a for fixed y; library statement matches | holds |
| 5.1 uniform cutoff, adjusted costs | ι = ∅; no new letters | μ = m, M = L, D = 0; d = c, first alternative | library `uniform_cutoff`, fields of `AdjustedCosts` match (i), (ii) clause for clause | holds |
| 5.2 frames carried back | ι = ∅; n = 0, k perfect; k = A = 𝔽_p(s) in its perfect closure | conclusion = hypothesis; (∅,1) adapted; d·s^(1/p) ∈ k forces d = 0 | library `exists_finite_adaptedPairs_of_orbitOn`: any value group, any k-subalgebra, `ringChar k` prime | holds |
| 5.3 extension data | g = v; X = ∅ | entry pair of (v,v) is coincident; vacuous | library `ExtensionData`, `Refines`, `refines_self` by the entry rule | holds |
| 5.4 simultaneous refinement (headline) | X = ∅; n = 0; r = 0 and the step | Z = ∅; g = v, Z = {(∅,1)}; h(M)+1+r ≤ h(N)+r ≤ n | library `exists_refinement`: same hypotheses apart from (AC); r = n+1 excludes the height alternative | holds |

- Source locators: 53 declarations in 23 files of OAI26lib (commit 25d68c0) read against the fifteen sampled sections, 4.2 and 4.4; each matches in hypotheses and conclusion. The README flags no locator as unverified.
- Library: `#check` of 13 Mathlib names at the pin, with `#print` of `FiniteArchimedeanClass.closedBall` and `.ball`; the other Mathlib names of the supplier list found by declaration; five Tau Ceti names found in `TauCeti/FieldTheory/Frobenius/PBasis.lean`, `TauCeti/RingTheory/Derivation/PBasis.lean`, `TauCeti/RingTheory/Kaehler/PBasis.lean`. The pinned Mathlib has no `Module ℝ ℝ*` or `Algebra ℝ ℝ*`, so the file's two instances make no diamond.
- Cross-roadmap citations: 24 needs citations resolved (table below) and 9 comparison citations (ValuationsOfOrderedFields §2.3(b), SaturationAndQuantifierElimination §§0.4 and 3.2, LocalUniformization §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, AdicSpaces §1.2, DefectOfValuedFields §§0.3 and 2.5, LocalFieldsRamificationPartII §§5.1–5.3).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 145 roadmaps, 739 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No change outside this folder and the three supplier folders. `metadata.toml` has `core = true`.
- Elaboration: `Suggested.lean` gives 4 `sorry` warnings and nothing else. No `set_option`, no sorry'd data.
- Signatures and padding: the elaborated types of the four theorems, `AbhyankarFromCoarsening`, `CartierFrame` and `FormalMotion.HasCutoff` compared with the README; none lost a binder. `rfl`, `trivial`, `infer_instance`, `simp` and `exact?` close none of the four theorems.
- Filed text: 19 sections compared (the preamble and §§1–18 of board issue 40707); departures: none. §12 is carried as corrected by the earlier red-team findings (every complement, with 4.2(a)). The route of §1 cites the owner of the statement, ResolutionInPositiveCharacteristicPartV §1.3, and keeps SaturationAndQuantifierElimination as a comparison; the additions filed in Part II's needs follow their text to LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5.
- Earlier review (at c1192f0): no findings. Its C04 is repaired: the description now reads "new sections at the end of a layer, with their declarations appended to `Suggested.lean`". Its C01, C02 and C05 stand and are C01, C03 and C02 here. Its C03 stands: DefectOfValuedFields §8.5 still cites "DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)" on its needs line; that folder has its own review.

Downstream use: 5.4 `exists_refinement`, 9 clauses: k perfect of characteristic p → Mathlib `PerfectField`, `CharP`; K essentially of finite type → `Algebra.EssFiniteType`; A finitely generated with fraction field K → `Algebra.FiniteType`, `IsFractionRing`; ι finite → `Finite`; (AC)_k → 4.2 `AbhyankarFromCoarsening`; extension data → 5.3 `ExtensionData` (1.1, 3.1); refines → 5.3 `ExtensionData.Refines` (1.5, ResolutionInPositiveCharacteristicPartV §2.2); finite set of frames → 2.2 `CartierFrame` (ResolutionInPositiveCharacteristicPartV §2.1, `TauCeti.IsPBasis`); adapted → 2.2 `CartierFrame.IsAdapted`. The consumer, ResolutionInPositiveCharacteristicPartII at its open head, names this statement SR_k and cites §5.4.

Downstream use: 4.4 `exists_finite_orthogonality_test`, 6 clauses: k, A, M → Mathlib `PerfectField`, `CharP`, `Algebra.FiniteType`, `IsFractionRing`, `Set.Finite`; (AC)_k → 4.2; capped motions → 4.1 `CappedMotion`; contraction at cost → 3.1 `FormalMotion.Contracts`; frames → 2.2; orthogonal → 2.1 `HasOrthogonalPMonomials`, 2.2 `CartierFrame.IsOrthogonal`.

Downstream use: (AC)_k as proved by ResolutionInPositiveCharacteristicPartVII §7.3, 5 clauses: capped motions for M → 4.1; contraction → 3.1; β_R fixes the values → 1.4 `atScale`; α_R∘v Abhyankar → 1.4 `aboveScale`, 1.2 `IsAbhyankar`; every complement → 4.2(a). That section cites §4.2 and §4.2(a) by these ids.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII §5.7 | yes (this pull request) | yes | (a)–(d): graded domain, symbols, trdeg bound, rr + trdeg κ, coarsening |
| 1.2 | DefectOfValuedFields §8.1 | yes (main) | yes | without transcendence defect |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | yes (open head 7146d9a) | yes | clause (c), domination for a local k-subalgebra |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | (a) induction, (b) bound, closure under sums, maxima, negation |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases of fields |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | (a) Cartier coefficients, (c) maximum form |
| 2.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames, adapted pairs; denominator API bullet |
| 2.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames |
| 2.3 | DefectOfValuedFields §§8.1 and 8.5 | yes (main; this pull request) | yes | §8.5(b), (c) as they stand at this head |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | Cartier coefficients |
| 2.4 | DerivedDeRhamCohomology §0.27 | yes (this pull request) | yes | (a) Jacobian criterion and chain rule |
| 3.1 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | Hasse–Schmidt derivations as algebra maps |
| 3.2 | DerivedDeRhamCohomology §0.27 | yes | yes | (b) lift for B = K⟦T⟧, I = (T); (c) transcendence basis |
| 3.4 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | tropical bound pairs |
| 3.5 | LocalFieldsRamificationPartII §5.7 | yes | yes | (a), (b) |
| 3.6 | LocalFieldsRamificationPartII §5.7 | yes | yes | (a), (b) |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | Cartier coefficients |
| 4.1 | LocalFieldsRamificationPartII §5.7 | yes | yes | (e) Gauss valuation with a weight |
| 4.1 | DerivedDeRhamCohomology §0.27 | yes | yes | (c) |
| 4.4 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | common-maximum formulas |
| 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames, adapted pairs |
| 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | tropical bound pairs |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | yes | yes | frames; tropical bound pairs |

Overlap check: read ResolutionInPositiveCharacteristicPartII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI, LocalUniformization and DefectOfValuedFields. Cartier coefficients, frames and tropical bound pairs: owner ResolutionInPositiveCharacteristicPartV §§2.1–2.2, cited here and restated only in Lean under this roadmap's namespace. Log valuations, formal motions, orbit valuations, extension data and (AC)_k: owner this roadmap; ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartVII cite them from here, and ResolutionInPositiveCharacteristicPartIV says (AC)_k is not stated again there. The graded ring of a valuation: owner LocalFieldsRamificationPartII §5.7, which the pull request of ResolutionInPositiveCharacteristicPartII also adds (C01). LocalUniformization: a comparison only. No declaration added to a supplier's Lean file has a name another open pull request adds.

Source independence: 14 passages compared with 1 source (OAI26lib: docstrings and declarations of 23 files), none shared beyond declaration names and a technical phrase; largest share OAI26lib, 25 of 25 locators; contents compared with the folder layout of its Simultaneous, LogValuation, ValueField and Frobenius folders: independent (each layer draws on two to four folders, in an order the needs lines force).

Research link: 2.3 characterises by orthogonal p-bases the Abhyankar valuations of a function field over a perfect field, the valuations without transcendence defect of Kuhlmann (2010) as DefectOfValuedFields §8.1 cites them. 5.4 is the first input of a log resolution statement serving the Tate conjecture for divisors in positive characteristic (OpenAI 2026, unrefereed). Rests on the README and the supplier READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0), which carries all four headlines and (AC); declarations read in the library's text. Field: valuation theory and algebraic geometry in characteristic p. No cited author is the pull request's author.

## Not verifiable

- That `isAbhyankar_of_coarsening` lies in the import closure of the library's affine resolution theorem (4.2, Status). Its statement and the first steps of its proof were read; the import closure was not traced and nothing was built.
- The steps the T2 routes of 3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2 take "by statement": the statements of the cited declarations were read, not their proofs.

## Source issues

- none

## For the human reviewers

- Licence. `exists_ultralimit`, `exists_refinement`, `ExtensionData`, `CappedMotion`, `FormalMotion.HasCutoff`, `exists_finite_orthogonality_test`, `aboveScale` and `atScale` agree in name and statement with openai/math, lean/OAI (S/FieldValues, S/Extension, S/CappedMotion, S/FormalMotion/Cutoff, RingTheory/ValueField/Scale); Apache-2.0 per the filed text.
- Order between pull requests. #9181 adds its own §5.7 on graded rings of valuations to LocalFieldsRamificationPartII and its own §8.5 on valuation p-bases to DefectOfValuedFields; this roadmap precedes it in the merge order, and the description states the rebase for DefectOfValuedFields only.
