<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40051#issuecomment-7881583347 -->
Review (claude) of 8c87265

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It rewrites the Alpöge et al. release and is not that repository; a search of 812 files of the release finds none of these notions, so decision 1 is not applied. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 1 source (the statements and locator lines of the 15 sampled sections, the locator lines of the other 7, and 4 further passages: the glosses of 2.1 and 3.1, the route of (P6) in 4.1 and the Check of 5.3, against the four LSABC26 files read in full, and a scan of the whole README for runs of six shared words); none shared beyond formulas, declaration names and statements of at most ten words; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place and its stated reading order: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 has no counterpart, two files of the folder are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order forced by the needs of 3.1 (2.1), 4.1 (3.1–3.4) and 5.1 (4.1).

**Research link:** the source uses these objects in its step 3 (Gaussian model) and step 4 (adelic model: the index is the term of a prime in a slope inequality) of its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result that uses the headlines; the line rests on the module docstrings of LSABC26.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline and central notion rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release, not that release. The design is accepted: the three findings of the first round (the hypothesis of 6.5(c), five sentences that followed the source, the false congruence in 3.1) are repaired, the changed passages were recomputed, and I found no new finding in the 22 sections, which I read against the four source files, the supplier sections and the pinned libraries. There are two small corrections and four format notes, none blocking.

Source independence: 26 passages compared with 1 source (the statements and locator lines of the 15 sampled sections, the locator lines of the other 7, and 4 further passages: the glosses of 2.1 and 3.1, the route of (P6) in 4.1 and the Check of 5.3, against the four LSABC26 files read in full, and a scan of the whole README for runs of six shared words); none shared beyond formulas, declaration names and statements of at most ten words; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place and its stated reading order: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2, Layer 6 has no counterpart, two files of the folder are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order forced by the needs of 3.1 (2.1), 4.1 (3.1–3.4) and 5.1 (4.1).

Research link: the source uses these objects in its step 3 (Gaussian model) and step 4 (adelic model: the index is the term of a prime in a slope inequality) of its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result that uses the headlines; the line rests on the module docstrings of LSABC26.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It rewrites the Alpöge et al. release and is not that repository; a search of 812 files of the release finds none of these notions, so decision 1 is not applied. No refereed source is cited.

## Repairs of the first round

- **F01, repaired.** 6.5(c) now reads "t = (a) with a of nonzero image in K" and "a square t whose determinant has nonzero image in K … Here v is read on the images of a and det t in F". On the refuting instance (O = ℤ[x], x ↦ 0, K = F = ℚ, R = ℤ_(p), t = (x)) the hypothesis fails, as it should; the instance is now the Check "The hypothesis of (c) is read in K". Recomputed: for O = ℤ → ℚ, R = ℤ₂ and a = 12, Λ(S) = ℤ₂, t·Λ(S) = 4ℤ₂, i_n = min(2, n).
- **F02, repaired.** The five passages are rewritten (the glosses of 2.1 and 3.1, the Checks "A window saturates", "Images and solutions of ϖ^a" and "(b) on a line"). A scan of the README against the four files finds no run of six shared words other than formula fragments, the declaration names of the locator lines, and short statements ("a ray is its own limit ray", "is the least ray above X", "if and only if it maps X into"); the longest run of plain words is 7. The examples are still the source's examples, stated with the README's own computations; see the last section.
- **F03, repaired.** The Check of 3.1 now writes the solutions as "{x ∈ O : ϖ^a·x ∈ ϖ^n·O} = ϖ^(max(n − a, 0))·O". For O = ℤ₃, a = 2, n = 3 this is 3ℤ₃, the solutions of 9x ≡ 0 modulo 27.
- **C01, repaired.** 6.5(a) states "M is a dimension module over K" and its route proves (P0)–(P6), strictness and (R1)–(R4); 6.2 adds "Through Ψ this calculus satisfies the axioms of Rays(P(V, o))".
- **C02, repaired.** The *Needs:* line of 4.1 lists DimensionModulesAndDefinableSubspaces §7.1; that of 5.1 lists §§1.4 and 4.3 and DimensionModulesAndDefinableSubspaces §7.3; the Dependencies paragraphs agree.
- **C03, repaired.** The consumer is "a second part of LogVolumesOfLabelledMatricesAndTheirModels", described as outside this roadmap; no roadmap that does not exist is named as an owner.
- **N01–N06, applied**: depths are φ_i and φ_j; the six "(Verified for …)" parentheses are gone; the scope names the two arithmetic Gaussian roadmaps; 5.3(a) says "with i_n read in [0, ∞]"; the manifest's version note no longer tells how the files were fetched; the negative control of 6.5(c) is a Check.

Pattern sweep: no other hypothesis is stated in O where the ring map O → K need not be injective (Layer 5 states everything through the action on M and P; its Checks use O = K = R); every other congruence "a·x ≡ 0" takes a ∈ O (2.2, Check).

## C01 — The Check "Matrices of arity two" of 6.5 no longer says over which rings it computes, and read with the Check before it, it is false.

The Check (in 6.5, after the new Check on ℤ[x]) says "For d = 1 and S = ℚ²: t = diag(2, 4) has i_n = min(1, n) + min(2, n) and index 3 = v_2(det t)". It was written to continue the Check "ℚ and ℤ₂" (O = ℤ, R = ℤ₂). The repair inserted the Check with R = ℤ_(p) between the two, and a reader who carries those rings forward gets, for odd p, units 2 and 4 and every i_n = 0. Only the subscript of v_2 shows what is meant. Begin the Check with "For O = ℤ, K = ℚ, R = ℤ₂, d = 1 and S = ℚ²", or place it before the Check on ℤ[x].

## C02 — The route of 3.2 uses axiom (A1) of 1.1, which its *Needs:* line reaches only through 1.3.

The route says "whose metric is complete by (A1)"; the *Needs:* line of 3.2 and the Dependencies paragraph of Layer 3 list 1.3 but not 1.1. Since 1.3 needs 1.1, no scheduling changes; add 1.1 to both so that the line lists what the route cites.

## N01 — In the scope, "and the adelic model, with one lattice system at a place for each prime …, to a later part of that family" has lost its verb, and "that family" is not defined; say "is planned for a later roadmap" or the like.

## N02 — The Conventions write "Tau Ceti's completion of a valued field (`UniformSpace.Completion`)"; the type is Mathlib's, and Tau Ceti states lemmas in its namespace (`TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`).

## N03 — The list of nearby words in the scope could name the image defect ldef_r(t, S) = rel_T(r(tS), t·r(S)) of ArithmeticGaussianGeometriesPartII, Layer 3: it plays for a saturated realisation in a closed system the part that the index of 5.2 plays here, on another carrier.

## N04 — The Check "The zero ring" of 1.1 uses DimensionModulesAndDefinableSubspaces §2.4, which the Dependencies paragraph of Layer 1 does not mention (it mentions the suppliers of the last Check only).

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 axioms, Checks | c_ι added to val (0 for #ι ≤ 1, else 1); zero ring; 2·val | (P6) gains c_ι + c_κ on both sides, val(o²) = 1 ≠ 0; one object, val(π¹o) = −1 against val o = 0; val(ϖO) = −2 | holds | none |
| 1.1 Check, real flows | (A4), (A5) from (L5)–(L7) of the supplier | shift_(−1)(o) ⊆ o from o ⊆ shift_1(o); ind(shift_(−s)(o^ι)) = −s·#ι | holds | none |
| 1.2 (headline) | sign and unit of idx at the pin; d = 2; subgroups of (ℤ/2^n)²; k[[x]]; ℤ-lattices | `lengthIndex` = length(A/A∩B) − length(B/A∩B); `lengthIndex_smul_right_self` gives idx(L, ϖ^s L) = s·d·#ι, `Ring.ordFrac_irreducible` gives exp 1; val(O ⊕ ϖO) = −1/2; Σ_k (2(n−k)+1)·2^k = 37, 83; vals −2, −1, 0; idx(ℤ^ι, p^s ℤ^ι) = s·#ι | holds | none |
| 1.3 Balls | (e) X = ϖ²O, s = 1, 3; (c) S = ϖ²O, φ = 0, T = ϖO; d = 2 | ϖO, −1 = −2 − (−1); O, 0 = −2 − (−2); O against ϖO; val(ϖ^φ O²) = −φ | holds | none |
| 1.4 Symmetries | h = diag(ϖ, 1) on O²; π¹ | val(h·o) = −1/2 ≠ 0; π¹o = B_1 ≠ o | holds | none |
| 2.1 Windows | (b) s = 2, n = 3, φ = 4, 1, 9; (f) k = 0, m = 1, s = n = 1, X = B_2; (e) X = ϖ⁻¹O; X = O(ϖ,ϖ) + ϖ³O², (1, 2) | B_2, B_0, B_3; B_0 against B_1; 0 against 1; X ∩ K(1,1) = ϖO(1,1), window O(1,1) + ϖ²O², −2 = −4 − (−2) | holds | none |
| 2.2 Conditions | (a·x ≡ 0 mod ϖ^e) on O, a = 0; chain rule X = O², E = ϖO, D = ϖ²O | e − min(v(a), e); 0; 3 = 1 + 2 | holds | none |
| 3.1 Checks (changed) | v = (ϖ,ϖ), D_(1,0) at depth 1; images B_min(a,n), k ≥ a; solutions B_max(n−a,0), l ≥ a; a = 2 | O(1,1) + ϖO² against ϖO²; B_min(max(0, a−k), n) = B_0; depth n + l − a ≥ n gives B_n; vals 0, −1, −2, −2, −2 | holds | none |
| 3.2 Monotone nets | X^(j) = (ϖ^j O)_n; index ℕ² | val −j, unbounded below, no limit; directed, not linear | holds; lower bound needed | *Needs:*, C02 |
| 3.3 Limit rays (headline) | images and solutions of ϖ^a under every D_(k,l); X_n = O(ϖ,ϖ) + ϖ^n O² | depth min(max(0, min(a,k+n+l)−k), n) ≤ min(a, n); depth ≥ max(n−a, 0); D_q X_n = O(1,1) + ϖ^n O² for k ≥ 1, X_n for k = 0 | holds | none |
| 3.4 Growth rates | X_n = B_(2n); t = (ϖ^a), A = (B_0), A′ = (B_n) | D_q X = (B_n), rate −#ι against −2·#ι, increment −#ι against −2·#ι; I_m = B_min(a,m), val/m → 0 | holds; hypothesis of (a) needed | none |
| 4.1 Module of rays (headline) | arity ∅; K(1,0), K(1,ϖ) at depth 1; K(1,0), K(1,ϖ⁵) at depth 7 | one ray, rank 0; O(1,0) + ϖO², val −1, against ⊤; ϖ²O ⊕ ϖ⁷O, val −9, against −14 | holds | none |
| 4.2 Growth rate (headline) | ray of K(1,1), t = (1 −1), (1 0) | tA_m + B_m = ϖ^m O, cond 0; = O, cond m | holds | none |
| 4.3 Symmetries on rays | π¹ on a ray | (π¹A)_0 = B_1 ≠ B_0 | holds | none |
| 5.1 Integral structures | tautological structure, t = (ϖ^a), ⊤ in arity one | t⊤ = ⊤, t·B_0 + B_n = B_min(a,n), i_n = min(a, n) | holds | none |
| 5.2 Index (headline) | i_0; t = 1; t = 0; (b); diag(ϖ, ϖ²); rows (ϖ,ϖ), (0,ϖ) | 0; 0; lat(⊥, n) = B_n, 0; n(dim tS − #κ) − i_n + n·#κ; 0, 2, 3, 3; tO² = ϖO², 0, 2, 2 | holds | none |
| 5.3 Conditions (Check changed) | (a) t = (ϖ²), u = (1), n = 1, D = ϖ³O; (b) v(c) = m, u = (1), D = B_n | 3 − 1 = 2 > i_1 = 1; n + k + 0 − max(n+k−m, n) = min(m, k), between min(m, k) and min(m, n+k) | holds | none |
| 5.4 Composites | difference in 5.3(a) with D = B_n; a = b = n = 1 | i_n(ut, S) − i_n(u, tS) ∈ [0, i_n(t, S)]; 1 ≤ 1 ≤ 2 | holds | none |
| 6.1 Ray of a subspace | ray property; rank; ℤ_(p), α ∉ ℚ | x ∈ o^ι with ϖ^k x ∈ (W∩o^ι) + ϖ^(k+n+l) o^ι lies in (W∩o^ι) + ϖ^(n+l) o^ι; length d·#ι − dim W, rank dim W/d; no rational line fits | holds | none |
| 6.2 Complete O (route changed) | y_∞ − y_m; arity ∅ | in B_m ≤ A_m, so y_∞ ∈ every A_m and y ∈ Ã + B_n; rank 0 | holds | none |
| 6.3 Completion | factor of `lengthIndex_baseChange`; t(X) ⊆ Ô·X′ | length_Ô(Ô/𝔪_O Ô) = 1 by `map_maximalIdeal_integer`; intersect with V^κ: t(X) ⊆ X′ | holds | none |
| 6.4 Rays of a DVR (headline) | d = 2, K̂(1,0) in arity one | rank 1/2; ranks are the multiples of 1/2 in [0, #ι] | holds | none |
| 6.5 Saturated lattices (headline; (a), (c) changed) | (b) Λ(tS) ∩ (tΛ(S) + ϖ^n R^(dκ)); (c) a = 12 over ℤ₂; square t, general d, ι = ∅; ℤ[x], x ↦ 0; (R2); diag(2, 4) over ℤ₂ and over ℤ_(p), p odd | = tΛ(S) + ϖ^n Λ(tS); min(2, n); length(R^(dι)/tR^(dι))/d = d·v(det t)/d, 0; i_n = 0 and hypothesis fails; distances in (1/d)ℤ; 0, 2, 3, 3 against 0, 0, 0 | holds; the Check names no rings | C01 |

## Supplier citations

DimensionModulesAndDefinableSubspaces is read in its accepted design on the board (`packages/DimensionModulesAndDefinableSubspaces/design/README.md`); it is earlier in the merge order and not yet on main or in a pull request. ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations are read at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §§1.2, 2.1, 3.2, 7.1, 7.3 | yes | yes | completeness; strict calculi; powers 3.2(c), (d); 7.1(b); 7.3(a), (b) |
| 1.1 (Checks) | DimensionModulesAndDefinableSubspaces §§2.1, 2.4, 4.1 | yes | yes | Check "Lattice systems" of 2.1; Check "The zero ring" of 2.4; 4.1(e) |
| 1.1 (Checks) | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2, 3.3 | yes | yes | (L5)–(L7); 3.2(a), (b); 3.3(c) |
| 1.1 (Checks) | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) |
| 1.2 | DimensionModulesAndDefinableSubspaces §§2.1, 4.1 | yes | yes | 4.1(c), d a metric |
| 1.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2, 4.1 | yes | yes | 1.1(c); points; 3.2(d); 4.1(a) |
| 1.4 | DimensionModulesAndDefinableSubspaces §§7.1, 7.3 | yes | yes | 7.1(b); 7.3(a), (c) |
| 2.1 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 7.1, 7.3 | yes | yes | 1.2(c); 3.1(a) modular; 7.1(a), (c); 7.3(b) |
| 2.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.2, 4.1 | yes | yes | (P2), (P3), (P6); 1.1(b), (d); 4.1(b) |
| 3.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | 4.1(c) |
| 3.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | 4.1(a), (c) |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes | yes | (a): nets, no ⊥ or ⊤ assumed, limit the least upper bound |
| 3.3 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 4.1 | yes | yes | 1.1(c); 1.2(c); 4.1(c) |
| 3.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | val 1-Lipschitz |
| 4.1 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.4, 4.1, 6.1, 7.1 | yes | yes | (R1)–(R4) are the labels of 6.1; lax maps 7.1 |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2 | yes | yes | 1.2; 2.2(e), (g) |
| 4.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | definition, (b), (c) |
| 5.1 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1, 7.1, 7.2, 7.3, 7.4 | yes | yes | Layer 7 allows M over an O-algebra and σ : O → S; 7.4(a) with equal masses; equivariance in 7.3 |
| 5.2 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1 | yes | yes | 3.4(c); rank–nullity 6.1(b) |
| 5.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | 3.2(d) |
| 5.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | s(tA) = (st)A; A ∩ ker [k; p] |
| 6.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1 | yes | yes | 1.1(d) with strictness |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | 1.1(d) |
| 6.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps |
| 6.5 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 6.1, 7.3 | yes | yes | the axioms, completeness, strictness, (R1)–(R4), exact maps; the field calculus is in the Conventions there, and 6.5(a) proves the axioms itself |

4.2 and 6.1 cite no other roadmap.

## Verified sound

- Sources: the four files of LSABC26 under src/New/Foundations/Place were read in full. For the 15 sampled sections, every declaration named on a locator line exists in the file named and states what the section states, with the same hypotheses: 1.1 (PlaceModule, twist_add, val_twist), 1.3 (11 names), 1.4 (4), 2.1 (10), 2.2 (6, in ValuedModule.Sub), 3.2 (exists_tendsto_of_mem_Icc, over a join-semilattice as the README says), 3.3 (5; the least and greatest ray are in a docstring only, as the README says), 4.2, 4.3, 5.1 (9), 5.2 (9; the source's index is a real supremum, as the README says), 5.4 (2). 1.2, 6.3 and 6.5 say that no source states them, and the docstrings they point to say what is claimed (the model ℚ → ℤ_p and min(n, ord a) for 6.5). The author flagged no locator as unverified.
- Library at the pins: of the 24 Mathlib names of the supplier contracts, 22 were found in the files named (`Matrix.map` and `ENNReal` were not looked up), and all 19 Tau Ceti declarations exist in the files named. Opened for content: `Submodule.lengthIndex` (ℤ-valued, the sign of the Conventions), `lengthIndex_smul_right_self`, `lengthIndex_map_right_self_eq_log_ordFrac_det` (needs det ≠ 0, which 6.5(c) supplies), `lengthIndex_baseChange`, `Submodule.IsFullLattice.exists_maximalIdeal_pow_smul_le`, `comap_span_image_completion` and `span_image_comap_completion` (a field with a valuative relation and `IsDiscreteValuationRing 𝒪[K]`, as the Conventions now say), `Ring.ordFrac_irreducible`.
- Principles: no gap, no "must provide", no machine path, no pull-request number, no LaTeX delimiter, no algorithm, no process word; one direction of supply.
- Duplication by object: "lattice system at a place", "depth shift" and "module of rays" occur in no roadmap on main or in an open pull request; "limit ray", "truncated index" and "place module" occur only for other objects. The pointers of the scope resolve: RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b, ReductiveGroupsPartII RG2.2.4, LatticeSystemsWithRealScalingAndPlaces Layers 9 and 12 and §12.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, EffectiveCountsOfNumberFieldsAndClassGroupTorsion; nothing shared (the image defect of ArithmeticGaussianGeometriesPartII, Layer 3, is owned there and lives on closed systems; the index of 5.2 is owned here; see N03).
- Dependency check: "candidate: LatticeSystemsAtAPlaceAndIntegralStructures is not in the merge order yet; checked as if placed after DimensionModulesAndDefinableSubspaces (the intake inserts it when its design is accepted)"; "depcheck: 53 roadmaps, 183 edges, 0 problem(s)". No UPWARD or CYCLE line.
- Citation forms: every list of another roadmap's sections on a *Needs:* line or in a Dependencies paragraph carries the full name and §§.
- Downstream use: Rays(P) is a dimension module over R (4.1; the statement the planned consumer of the README uses), 7 clauses: strict calculus → DimensionModulesAndDefinableSubspaces §2.1; complete → §1.2 there; exact maps π^s → §7.3 there; powers in (A5) → §3.2 there; rays → 3.1; the two operations as limit rays → 3.3 and 3.4(b); dimension module → §6.1 there.
- Downstream use: the saturated lattices form an integral structure in which every matrix has finite index (6.5(a), (b); third headline of the Summary), 7 clauses: discrete valuation ring → Mathlib `IsDiscreteValuationRing`; P(F^d, R^d) → 1.2; M a dimension module over K → 6.5(a), from DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 6.1; reduction along O → R → §7.2 there; Rays(P) → 4.1; Ψ → 6.1; index → 5.2.
- Downstream use: the rays of P(V, o) are the subspaces over the completion (6.4; third headline), 5 clauses: completion and its valuation ring → Tau Ceti `Topology/Algebra/ValuativeRel/Completion.lean`; descent of lattices → Tau Ceti `Algebra/Module/Lattice/Completion.lean`; index under base change → `Submodule.lengthIndex_baseChange`; complete case → 6.2; comparison → 6.3.
- Elaboration: not available (this lane does not elaborate); the design has no Lean file, so the one-tactic probe and the `#check` comparison do not apply.

## Not verifiable

- Whether the Alpöge et al. release carries the notions of this roadmap under other names: only a search by name over 812 files of the release was made, with no hit.
- Which instance arguments the transport from an abstract discrete valuation ring to the valuative setting of 6.3 needs: nothing was elaborated.
- Automatic checks set aside as false positives: the section check prints 59 lines of the form "UNRESOLVED: … DimensionModulesAndDefinableSubspaces §x.y: no roadmap has that name" (56) and the same for ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2, 4.2 (3), and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Both roadmaps are earlier in the merge order and absent only from the content checkout; each cited section was opened (table above). The citation lead that DimensionModulesAndDefinableSubspaces exists nowhere is set aside for the same reason.

## Source issues

- none

## For the human reviewers

- Scope: every headline and central notion rests on LSABC26 alone, an unrefereed repository of 2026 that rewrites the Alpöge et al. release. Does maintainers' decision 1 extend to this rewriting? I did not apply it.
- Scope: 1.1(b), 1.2, 3.3(c), the index in [0, ∞], the upper bound of 5.4(a) and all of Layer 6 are the design's own statements, with no source of any kind; I recomputed them and found no error.
- Licence: LSABC26 is Apache-2.0, "Copyright 2026 Anthropic PBC" (its README, last section). The glosses of 2.1 and 3.1 and the Checks of 2.1, 2.2, 3.1 and 5.3 keep the source's worked examples in the README's own words.
- Arrangement: Layers 3, 4, 5 correspond in order to the source files Ray, GenericFibre, IntegralStructure; I judged the order forced by the needs of 3.1, 4.1 and 5.1.
- Personal mathematics: the source's authors (Sernau; Alpöge et al.; Claude) are not named as the design's author anywhere I could read; the design's author is not named to me.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c87265f230dcac00e5ec2ae44d3e44f3d1068bb", "job": "REV-DESIGN-LatticeSystemsAtAPlaceAndIntegralStructures~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
