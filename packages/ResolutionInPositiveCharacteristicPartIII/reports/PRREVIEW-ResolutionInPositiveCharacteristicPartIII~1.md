# Review of ResolutionInPositiveCharacteristicPartIII (pull request #9170 at c1192f0)
**Verdict:** accepted

**Summary.** Accepted, with no findings: every sampled locator matches the library, the four headline statements, (AC)_k and the three supplier sections hold on the degenerate cases I computed, all four Lean files elaborate with `sorry` as the only warning, and the dependency and section checks are clean. Five small corrections, none blocking: two supplier ids also added by other open pull requests, missing list lines in the supplier additions, one whole-layer citation, and two sentences of the description; no format notes. Left to the human reviewers: two ownership overlaps (the ResolutionInPositiveCharacteristicPartII package, and PartVI's DerivedDeRhamCohomology addition) and the reuse of the library's declaration names.

## C01 — Two of the new supplier ids are also added, with other content, by other open pull requests

Whichever pull request merges second renumbers its addition and its citations. DerivedDeRhamCohomology §0.27 is also added by #7897 (ResolutionInPositiveCharacteristicPartV: p-bases of local rings), #9143 (PartVII: intersections and the Frobenius chain) and #9165 (PartVI: lifting along a p-basis and the p-rank). LocalFieldsRamificationPartII §5.7 is also added by #8690 ("Overrings and convex subgroups").

## C02 — The supplier additions add no line to their suppliers' own lists, so those roadmaps do not record the new supply edges

A reader of a supplier's contracts or Dependencies cannot see what its new section needs, or which roadmap uses it.

- None of the three supplier READMEs names ResolutionInPositiveCharacteristicPartIII under `## Downstream consumers`: LocalFieldsRamificationPartII line 1591, DefectOfValuedFields line 1832, DerivedDeRhamCohomology line 5375.
- DefectOfValuedFields' Layer 8 Dependencies (line 1618) and its `## Exact supplier contracts` (line 1919) do not name DerivedDeRhamCohomology, although the new §8.5 needs its §§0.23 and 0.27.
- DerivedDeRhamCohomology's "From Tau Ceti" list (line 5584) does not have `TauCeti.IsPBasis.derivationEquiv` or `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, which the new §0.27 needs.

The repair is one entry in each list: this roadmap, naming §5.7, §0.27 and §8.5 respectively; DerivedDeRhamCohomology §§0.23 and 0.27 for DefectOfValuedFields; and the two Tau Ceti names for DerivedDeRhamCohomology.

## C03 — DefectOfValuedFields §8.5 cites the one DerivedDeRhamCohomology section it uses by its whole layer

Its *Needs:* line (DefectOfValuedFields README, lines 1598–1600) reads "DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)". The tools read that as a dependency on all of DerivedDeRhamCohomology Layer 0, so §8.5 is held behind every other section of that layer. The route at line 1580 also only uses clause (c) of that section. This roadmap's own README already cites the section by its id. Write "DerivedDeRhamCohomology §§0.23 and 0.27" on the needs line and "DerivedDeRhamCohomology §0.27(c)" in the route, renumbering with C01 if needed.

## C04 — The description says only README sections change in the three supplier folders, but each supplier's `Suggested.lean` changes too

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes", and its validation line later reports that no file outside the roadmap's folder changes. A pull request may change files outside its own folder only as supplier additions, so a reviewer of the supplier folders relies on the description to say which files those additions touch. In fact each supplier's `Suggested.lean` also gains declarations: three theorems in DerivedDeRhamCohomology, a definition and a theorem in DefectOfValuedFields, and one theorem in LocalFieldsRamificationPartII. Outside this roadmap's folder the diff touches six files. A wording that would be right: "a new section at the end of a layer of each README, with its declarations appended to that roadmap's `Suggested.lean`; nothing else in those folders changes". The diff count would say "outside this folder and the three supplier additions".

## C05 — "Everything else named in the README is a consumer" is not true of ValuationsOfOrderedFields

The README names ValuationsOfOrderedFields §2.3(b) in the API of 1.4 and under "Compared, not used" in Scope. That roadmap is in an open pull request (#8690), is a comparison and not a consumer, and is not in the merge-order paragraph. The paragraph headed "Dependencies (…)" also lists no roadmap. A sentence that would be right: "Suppliers: LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields, JetSchemesAndArcSpaces and ClassicalAdicEtaleCohomology on main, and ResolutionInPositiveCharacteristicPartV (open); the other roadmaps named in the README are consumers or comparisons."

## Verified sound

| Statement | Instances tried | Values on the roadmap's side | Values on the other side (library, source or independent) | Result |
|---|---|---|---|---|
| 1.3 realisation | K = k(t), O = k[t]_(t); O = K; v = 0 on k(t) | v = −ε·ord_t: v(t) = −ε, O_v = O; O = K gives v = 0 | Library `exists_infinitesimal_of_subring` has the same hypotheses; v = 0 has v(t) = 0, t⁻¹ ∉ O, so domination fails | holds |
| 1.4 scales | R = ε, ε², 0; projection along ℝ(1+ε) | β_ε(3ε+ε²) = 3ε, β_ε(ε²) = 0, α_(ε²)(ε) > 0 | Projection along ℝ(1+ε) sends 1 to −ε < 0; library `BigO 0 x ↔ x = 0`, so α_0 = β_0 = id | holds |
| 1.5 PL and tropical bounds | pair (m, g) with m < g; φ = 2·id; constant −1/2 | Negating gives −m > −g, which the bound refutes; c(2v) = 2c(v) for max(value(t), 0) | Library `TropicalBounds.neg` applies to coincident pairs only; −1/2 fails c(2v) = 2c(v), so it is not PL | holds |
| 1.6 ultralimits (headline) | principal ultrafilter at i₀; v_i = −ord_t/(i+1); I empty | w = v_(i₀); O_w = k[t]_(t), w(t) < 0; an empty I has no ultrafilter | Lean matches library `exists_ultralimit` clause for clause, the carrier aside | holds |
| 2.1 Cartier coefficients, orthogonality | x = (t); g = −ord_(t−1), c = (1, −1); p = 2 | C_e(t^m) = t^⌊m/p⌋ for e ≡ m; g(1−t) = −1 < 0 = g(1) | For p = 2, (−1)² = 1 and 1+t = 1−t, same values; library `OrthogonalPMonomials` is the same inequality | holds |
| 2.2 denominators | A = k[t², t³], p = 3; n = 0 over 𝔽_p(s) | C_0(t³) = t ∉ A; d = t² gives t^(2+j) ∈ A for j ≥ 0 | m = 3j + 2e forces j ≥ 0 for m ≥ 0; [k : k^p] = p, so no frame of length 0 | holds |
| 2.3 Abhyankar ⇔ orthogonal p-basis (headline) | −ord_t on k(t); the φ-valuation on k(s,t); n = 0; Γ₀ = {0, 1} | (t) orthogonal, trdeg gr 1 = 1; v(s−t) ≤ −2 < −1; trivial value group: every p-basis orthogonal | Library `OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis` (any Γ); at n = 0, symbolTrdeg = 0 = trdeg | holds |
| 2.4 log volume | y = t+t^p, t−1, t^(p+1) on k(t) | J = 1, λ = 0; λ_g = 0 + 0 − (−1) = 1; J = t^p, λ = 0 | (p+1)v(t) − v(t) − p·v(t) = 0 for every v; library `logVolumeBound_zero_iff`, `cartierTerm_le` with N(p−1)b | holds |
| 3.1 motions, contraction, cutoffs | Taylor shift on −ord_t; f = t^n; σ(t) = t(1+T); s = ∅ | σ_1(t) = 1 forces c ≤ −1; ord D^(j)t^n = n−j ≥ n+jc iff c ≤ −1 | σ_j(t^n) = C(n,j)t^n gives c ≤ 0; library `Contracts`, `HasCutoff` have the same quantifiers | holds |
| 3.2 shifts | A = k[t², t³], p = 3, x = (t²), d = t² | τ(t) = t − T/t + T²/t³ + T³/t⁵; τ_3(t³) = −t^(−3) ∉ A; q = t^12 gives −t^33 ∈ A | Binomial coefficients of 1/2 mod 3: 1, −1, 1, 1; τ(t)² = t² + T up to T³; library `exists_shift_of_denominator` | holds |
| 3.3 contraction of shifts | shifts by 1 and by t on −ord_t; f = t²; g = −ord_(t−1) | costs −1 and 0; σ_1(t²) = 2t², σ_2(t²) = t², both of value ≤ −2 | g(σ_1(t−1)) = 0 > −1 = g(t−1): not contracted at 0; library `contracts_shift_of_orthogonalPMonomials` | holds |
| 4.1 capped motions | Taylor shift, y = (t), v = −ord_t; shift by t with M = {t} | Tests pass at c = −1; −1 + c ≤ −1 forces c ≤ 0 | Library `exists_of_finite_tests` with J(D) = pD + D·N(p−1); `exists_shift_of_orthogonal` | holds |
| 4.2 (AC)_k and (a) | C ∋ 1 and C₀ ∋ 1+ε² at R = ε; v(s) = −ε, v(t) = −ε² | β(1) = 1, β₀(1) = 1+ε²; β₀∘v(t) = 0, not injective on ℤε+ℤε² | Step 5: c + sR ∈ o(R) forces c ∈ C ∩ O(R) = 0, s = 0; library `isAbhyankar_of_coarsening` for one complement | holds |
| 4.4 finite orthogonality test (headline) | n = 0; k infinite, A = k[t], the −ord_(t−a); trivial valuation | S = ∅, Z = {(∅,1)}; (y) orthogonal iff p ∤ ord_(t−a)(y), true for finitely many a | Every capped motion contracts the trivial valuation (cost 0), which has a frame: not vacuous; library `exists_finite_orthogonality_test` | holds |
| 5.1 uniform cutoff, adjusted costs | ι = ∅; no new letters | μ = m, M = L, D = 0, t = s; d = c, progress by its first alternative | Library `uniform_cutoff` and the fields of `AdjustedCosts` match (i) and (ii) clause for clause | holds |
| 5.2 frames carried back | ι = ∅; n = 0, k perfect; k = A = 𝔽_p(s) inside its perfect closure | conclusion = hypothesis; (∅,1) adapted, m(1) = g(1) = 0 | d·s^(1/p) ∈ k forces d = 0, so no frame; library `exists_finite_adaptedPairs_of_orbitOn`, no finiteness on A | holds |
| 5.4 simultaneous refinement (headline) | X = ∅; n = 0; g = v | Z = ∅; g = v, Z = {(∅,1)}; g = v refines, but frames adapted to (v,v) need v Abhyankar | Library `exists_refinement`, same hypotheses apart from (AC); the PartII package's SR_k has the same form | holds |
| LocalFieldsRamificationPartII §5.7 | k(t) t-adic; lexicographic rank two and its coarsening; u trivial, t = γ < 1 and t = 1 | trdeg gr = 1 = 1+0; 2 = 2+0 = 1+1; u_γ is X-adic, value group γ^ℤ | max_j γ^j over the support is γ^(j₀); t = 1 gives the trivial valuation of k(X); (d) by Abhyankar for the residue valuation | holds |
| DerivedDeRhamCohomology §0.27 | (t+t^p), (t^p) on k(t); k = 𝔽_p(s), K = k(s^(1/p)); lift with I² = 0 | J = 1 and J = 0; p-basis {s^(1/p)} of size 1, trdeg 0 | (a+ε)^p = a^p for ε ∈ I, I² = 0: the lift is well defined, and k-linear as k = k^p | holds |
| DefectOfValuedFields §8.5 | k(t) t-adic and trivial; φ-valuation on 𝔽_p(s,t); trivial valuation on 𝔽_p(s) | e·f = p = [K:K^p]; p·1 < p²; {s} has 1 element, n = 0 | dim Γ/pΓ ≤ rr Γ and [κ:κ^p] ≤ p^trdeg; the Abhyankar inequality forces equality in (b) | holds |

- Source locators: 31 declarations in 25 files of OAI26lib (commit 25d68c0), read against 1.3–1.6, 2.1–2.4, 3.1–3.3, 4.1, 4.2, 4.4, 5.1, 5.2 and 5.4; each matches in hypotheses and conclusion.
- Library: Mathlib `Analysis/Real/Hyperreal.lean` has no ℝ-module structure on ℝ*, so the file's `Algebra ℝ ℝ*` instance creates no diamond. Also opened: `LinearAlgebra/Projection.lean` (`Submodule.projectionOnto`, onto `p` along `q`), `Algebra/Order/Module/Archimedean.lean` (`FiniteArchimedeanClass.closedBall` is `Ici`), and Tau Ceti `FieldTheory/Frobenius/PBasis.lean`, `RingTheory/Derivation/PBasis.lean`, `RingTheory/Kaehler/PBasis.lean`. 25 cited names were resolved with `#check`.
- Cross-roadmap citations: 32 needs citations resolved (table below) and 11 comparison citations (SaturationAndQuantifierElimination §§0.4, 3.2; LocalUniformization §0.2; PadicDifferentialEquationsAndRigidCohomology §RD.0.48; Completed/AdicSpaces §1.2; ValuationsOfOrderedFields §2.3(b) at its open head; DefectOfValuedFields §§0.3, 2.5, 8.2; LocalFieldsRamificationPartII §§5.1–5.2; ResolutionInPositiveCharacteristicPartVII §7.3).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 151 roadmaps, 783 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` gives 4 `sorry` warnings and nothing else; the supplier files of DerivedDeRhamCohomology, LocalFieldsRamificationPartII and DefectOfValuedFields elaborate with `sorry` only (11, 10 and 16 warnings).
- Signatures: 31 elaborated types compared with their README statements; none lost a binder. The one-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`) closes none of the 4 theorems.
- Filed text: 19 sections compared (the preamble and §§1–18 of board issue 40707); departures: none. §12 is carried as the earlier red-team findings corrected it; by 4.2(a) that form is equivalent to the filed one.

Downstream use: 5.4 `exists_refinement`, 9 clauses:
- k perfect of characteristic p → Mathlib `PerfectField`, `CharP`;
- K essentially of finite type → `Algebra.EssFiniteType`;
- A finitely generated with fraction field K → `Algebra.FiniteType`, `IsFractionRing`;
- ι finite → `Finite`;
- (AC)_k → 4.2 `AbhyankarFromCoarsening` (1.4, 4.1);
- extension data → 5.3 `ExtensionData` (1.1, 3.1);
- refines → 5.3 `ExtensionData.Refines` (1.5, ResolutionInPositiveCharacteristicPartV §2.2);
- finite set of frames → 2.2 `CartierFrame` (ResolutionInPositiveCharacteristicPartV §2.1, `TauCeti.IsPBasis`);
- adapted → 2.2 `CartierFrame.IsAdapted`.

The consumer's SR_k (ResolutionInPositiveCharacteristicPartII package, 6.2) has the same clauses.

Downstream use: 4.4 `exists_finite_orthogonality_test`, 6 clauses:
- k, A, M → Mathlib `PerfectField`, `CharP`, `Algebra.FiniteType`, `IsFractionRing`, `Set.Finite`;
- (AC)_k → 4.2;
- capped motions → 4.1 `CappedMotion`;
- contraction at cost → 3.1 `FormalMotion.Contracts`;
- frames → 2.2;
- orthogonal → 2.1 `HasOrthogonalPMonomials`, 2.2 `CartierFrame.IsOrthogonal`.

Downstream use: 2.3 `isAbhyankar_iff_exists_orthogonal_pBasis`, 5 clauses:
- Abhyankar → 1.2 `IsAbhyankar` (through 1.2(d));
- trivial on k → Mathlib `Valuation.IsTrivialOn`;
- p-basis → Tau Ceti `TauCeti.IsPBasis`;
- orthogonal → 2.1 `HasOrthogonalPMonomials`;
- length n in A → Mathlib `Algebra.trdeg`, `Subalgebra`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII §5.7 | yes (this pull request) | yes | (a)–(d): graded domain, symbols, trdeg bound, coarsening |
| 1.2 | DefectOfValuedFields §8.1 | yes (main) | yes | without transcendence defect |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | yes (#7897 head) | yes | clause (c), domination for a local k-subalgebra |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | (a) induction, (b) bound, closure API |
| 2.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases of fields |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | (a) Cartier coefficients, (c) maximum form |
| 2.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames; denominator API bullet |
| 2.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames |
| 2.3 | DefectOfValuedFields §§8.1 and 8.5 | yes (main; this pull request) | yes | §8.5(b), (c) |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | Cartier coefficients |
| 2.4 | DerivedDeRhamCohomology §0.27 | yes (this pull request) | yes | (a) Jacobian criterion, chain rule |
| 3.1 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | infinite-order Hasse–Schmidt derivations as maps into B⟦u⟧ |
| 3.2 | DerivedDeRhamCohomology §0.27 | yes | yes | (b) lift, (c) transcendence basis |
| 3.4 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | tropical bound pairs |
| 3.5 | LocalFieldsRamificationPartII §5.7 | yes | yes | (a), symbols in a graded domain |
| 3.6 | LocalFieldsRamificationPartII §5.7 | yes | yes | (a), (b) |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | Cartier coefficients |
| 4.1 | LocalFieldsRamificationPartII §5.7 | yes | yes | (e) weighted Gauss valuation |
| 4.1 | DerivedDeRhamCohomology §0.27 | yes | yes | (c) |
| 4.4 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | common-maximum formulas |
| 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | frames, adapted pairs |
| 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | yes | yes | tropical bound pairs |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | yes | yes | frames; tropical bound pairs |
| LocalFieldsRamificationPartII 5.7 | ClassicalAdicEtaleCohomology §5.3 | yes (main) | yes | Gauss valuation, value group, residue field κ(T) |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §5.3 | yes (main) | yes | Abhyankar inequality |
| DefectOfValuedFields 8.5 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases |
| DefectOfValuedFields 8.5 | DerivedDeRhamCohomology Layer 0 (section on p-bases of fields) | yes (§0.27, this pull request) | yes | clause (c); cited by layer (C03) |

Overlap check: I read the scope of ResolutionInPositiveCharacteristicPartV, PartVII, PartIV, PartVI, MetricUltraproductsOfNormedRings, LocalUniformization and DefectOfValuedFields. Shared objects and their owners:
- Cartier coefficients, frames and tropical bound pairs: owned by ResolutionInPositiveCharacteristicPartV §§2.1–2.2; this README cites them and restates them only in Lean, under its own namespace.
- (AC)_k: owned by this roadmap, 4.2; PartVII §7.3 proves it and cites 4.2.
- The lift along a p-basis: owned by this pull request's DerivedDeRhamCohomology §0.27(b), since PartIII precedes PartVI in the merge order; PartVI's §0.27(a) states it again, more generally.
- Valuation p-bases in height one: MetricUltraproductsOfNormedRings Layer 6 and PadicDifferentialEquationsAndRigidCohomology §RD.0.48, comparisons only.
- LocalUniformization and PartIV: nothing shared.

Source independence: 12 passages compared with 1 source (OAI26lib: docstrings and declarations of 25 files); none shares more than a technical phrase of six words. Largest share OAI26lib, 25 of 25 locators. Contents compared with the folder layout of OAI26lib's Simultaneous, LogValuation, ValueField and Frobenius folders: independent (each layer draws on two to four folders, in an order the needs lines force).

Research link: 2.3 characterises by orthogonal p-bases the Abhyankar valuations of a function field over a perfect field, which are the valuations without transcendence defect of Kuhlmann (2010) as DefectOfValuedFields §8.1 cites them. 5.4 is the first input to a log resolution statement serving the Tate conjecture for divisors in positive characteristic (OpenAI 2026, unrefereed). Rests on the README, the supplier READMEs and the collection's history.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0; family 386 of its December 19, 2026 history), which carries all four headlines and (AC). Field: valuation theory in characteristic p. No cited author is the pull request's author.

## Not verifiable

- That `isAbhyankar_of_coarsening` is a closed term in the import closure of the library's affine resolution theorem (4.2, Status). I read its proof in S/CappedMotion/Abhyankar.lean, which calls `Approximation.exists_motion_of_not_isAbhyankar`, but did not trace that import closure, and nothing was built.
- The steps the T2 routes of 3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2 take "by statement". I read the statements of the cited declarations, not their proofs.

## Source issues

- none

## For the human reviewers

- Ownership with a board package. The ResolutionInPositiveCharacteristicPartII package (merge order 504, after this roadmap's 503) restates statements this README owns (its 1.3, 1.4, 3.4, 4.2–4.4, 4.6, 5.1–5.3, 6.1) and says this roadmap uses them; README line 1045 says PartII cites them here.
- Ownership with an open pull request. PartVI (#9165) adds at DerivedDeRhamCohomology §0.27(a) a lift along a p-basis that contains this pull request's §0.27(b) (any ring maps; kernels killed by Frobenius, nilpotent or complete); this roadmap precedes PartVI in the merge order.
- Licence. `exists_ultralimit`, `exists_refinement`, `ExtensionData`, `CappedMotion`, `FormalMotion.HasCutoff` and `exists_finite_orthogonality_test` agree in name and statement with openai/math, lean/OAI (S/FieldValues, S/Extension, S/CappedMotion/Basic, S/CappedMotion/Orthogonality, S/FormalMotion/Cutoff); field names differ; Apache-2.0 per the filed text.
