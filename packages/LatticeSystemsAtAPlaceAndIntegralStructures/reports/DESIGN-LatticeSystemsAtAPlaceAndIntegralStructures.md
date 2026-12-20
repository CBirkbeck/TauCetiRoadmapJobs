# DESIGN-LatticeSystemsAtAPlaceAndIntegralStructures

## What the design covers

The design is `packages/LatticeSystemsAtAPlaceAndIntegralStructures/design/README.md` with `design/plan.json`. It has 6 layers, 22 sections (targets), 54 Checks and 0 gaps. The plan validator (`lanes.design.validate_plan`) returns no problems, and `design_summary` reads "6 layers, 22 targets, 54 tests, 0 gaps".

- **Layer 1, lattice systems at a place.**
  - 1.1 gives the axioms (A1)–(A5), the scaling formula val(π^s X) = val X − s·#ι, and a new statement: no least or greatest lattice in a nonempty arity.
  - 1.2 is the lattice system P(V, o) of every discrete valuation ring (T5(a)).
  - 1.3 treats balls and 1.4 symmetries.
- **Layer 2, windows and numbers of conditions.**
  - 2.1 treats windows, the filed "layers".
  - 2.2 treats numbers of conditions in every strict calculus, with the chain rule.
- **Layer 3, depth shifts and rays.**
  - 3.1 covers depth shifts and rays.
  - 3.2 covers monotone nets of sequences over any nonempty directed preorder.
  - 3.3 covers limit rays, their universal property, and least/greatest rays.
  - 3.4 covers growth rates.
- **Layer 4, the module of rays.** 4.1 shows it is a dimension module, 4.2 gives dimension as a growth rate, and 4.3 the action of symmetries.
- **Layer 5, integral structures and the index.**
  - 5.1 defines integral structures and equivariance.
  - 5.2 gives the truncated index and the index in [0, ∞].
  - 5.3 covers conditions on images and kernels, and 5.4 the index of composites.
- **Layer 6, rays and integral structures over a discrete valuation ring.**
  - 6.1 is the ray Ψ(W) of a subspace.
  - 6.2 shows the rays of a complete DVR are its subspaces.
  - 6.3 compares lattice systems along the completion.
  - 6.4 shows the rays of every DVR are the subspaces over the completion (T5(b)).
  - 6.5 covers integral structures of saturated lattices (T5(c)).

Headlines proposed for the companion Lean file: 1.2, 3.3, 4.1 with 4.2, 5.2, 5.3(b), 6.4 and 6.5. Limit rays are stated through their characterising property, never `limUnder` or `.choose`. The index is in [0, ∞].

### Filed sections → design sections

The open target LogVolumesOfLabelledMatricesAndTheirModelsPartII (#39820) cites this roadmap as "LP" by filed number. The table is published here, as in the LatticeSystemsWithRealScalingAndPlaces precedent: the README carries no numbering table.

| Filed | Design |
|---|---|
| axioms (L1)–(L5) | (A1)–(A5) of 1.1 (renamed: LatticeSystemsWithRealScalingAndPlaces uses (L1)–(L7)) |
| T1 / LP §1, definition, balls, symmetries | 1.1, 1.3, 1.4 |
| T1(a) / LP §1(a), cond and chain rule | 2.2 |
| T1(b) / LP §1(b), balls | 1.3 |
| T1(c) / LP §1(c), layers | 2.1 (windows win_(s,n)) |
| T1(d) / LP §1(d), symmetries | 1.4(b), 2.1(g) |
| T2 / LP §2, depth shifts and rays, (a), (b) | 3.1 |
| T2(c), first claim (monotone nets) | 3.2 |
| T2(c), limit rays and universal property / LP §2(c) | 3.3 |
| T2(c), growth rate; T2(d) | 3.4 |
| T3 / LP §3, (a) | 4.1 |
| T3(b) / LP §3(b) | 4.2 |
| T3(c) / LP §3(c) | 4.3 |
| T4, definition, equivariance, (a) | 5.1 |
| T4, truncated index, index (G3), (b) | 5.2 |
| T4(c), (d) | 5.3 |
| T4(e) | 5.4 |
| T5(a) | 1.2 |
| T5(b) | 6.1–6.4 |
| T5(c) | 6.5 |
| T5(d), filed 2-adic Checks | Checks of 1.2, 2.1, 5.2, 5.3, 6.5 |
| T5(e), bridge Check | last Check of 1.1 |

### Decisions beyond the triage brief

- **Axiom labels.** The axioms are (A1)–(A5). LatticeSystemsWithRealScalingAndPlaces has axioms (L1)–(L7) of another object, and the bridge Check cites both (G5).
- **Layer order.** The DVR system (T5(a)) is 1.2 rather than a last layer. It needs only 1.1 and Tau Ceti, and every later Check computes in it.
- **T5(b) in full generality.** The fallback "complete O only" of G2 is not used. Tau Ceti has the descent of full lattices across the completion:
  - `Submodule.IsFullLattice.comap_span_image_completion`, `span_image_comap_completion` and `isFullLattice_comap_completion`;
  - `IsBaseChange.isFullLattice_span_image`;
  - the completion's valuation ring as a complete DVR (`UniformSpace.Completion.isDiscreteValuationRing_integer`, `isAdicComplete_maximalIdeal_integer`, `irreducible_algebraMap_integer_iff`, `map_maximalIdeal_integer`);
  - index base change (`Submodule.lengthIndex_baseChange`).

  So T5(b) is split. 6.2 proves rays = subspaces for complete O, by inverse limits: completeness, saturation, and Krull's intersection theorem for injectivity. 6.3 is the comparison of P(V, o) with P(V̂, ô). 6.4 combines the two. 6.1 gives the ray Ψ(W) of a subspace for every DVR, and a Check shows Ψ is not onto for ℤ_(p).
- **The general route of T5(b) differs from G2's sketch.** G2 suggested the inverse limit inside Ô^(dι). The design proves the complete case with Ã = ⋂_n A_n, which is equivalent when O is complete. It reduces the general case to it through 6.3, so no inverse-limit API over a non-complete ring is needed.
- **T5(c) generalised.** The brief asked for O a PID, R = O_(ϖ) or its completion, and K = Frac O. The design takes any discrete valuation ring R with fraction field F, a field map K → F, and any ring O with compatible maps to K and R. The brief's cases are the specialisations: F = K for O_(ϖ), F = K̂ for the completion. The adelic picture (𝓞_K → its completion at a prime) is included. The index formula i(t, S) = idx(Λ(tS), t·Λ(S))/d is proved through the saturation identity Λ(tS) ∩ (tΛ(S) + ϖ^n R) = tΛ(S) + ϖ^nΛ(tS). The formula i(t, ⊤) = v(det t) is a further Check through Tau Ceti `lengthIndex_map_right_self_eq_log_ordFrac_det`.
- **5.4(a) adds an upper bound.** The source has i_n(u, tS) ≤ i_n(ut, S). The design adds the upper bound i_n(ut, S) ≤ i_n(u, tS) + i_n(t, S). It is 5.3(a) with D = B_n read through 5.2(b), and holds in [0, ∞] for i.
- **Tautological integral structure.** M = Rays(P) with L = id is an integral structure over R. It makes every index Check of Layer 5 computable without Layer 6, and its truncated indices measure how far images of rays are from depthwise images.
- **G4 at its generality.**
  - 2.2 is stated for every strict calculus, and its first formula for every submodule calculus.
  - 3.2 covers nets over any nonempty directed preorder.
  - 3.3(c), least ray above and greatest ray below, is a stated target; the source has it only in a docstring.
- **G3.** i(t, S) = sup_n i_n(t, S) is taken in [0, ∞]. Finite index is a predicate, and no example of infinite index is claimed.
- **G5, the window.** The operation is called a window, win_(s,n). The Conventions say once that the filed name "layer" is unrelated to the layer headings.

## Adversarial pass

The computations of the "values" column come from two exact-arithmetic scripts in the job's scratch folder, `checks/design_checks2.py` (HNF model of ℤ_(2)-lattices of ℚ^r) and its subgroup counter. They ran with `python3 -I`, and all 5,472 assertions passed with 0 failures. Hand computations are marked "by hand".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 direction of π | P(K, O), d = 1; reversed convention π^s = ϖ^(−s) | π¹o = ϖO ⊆ O, val −1; reversed: ϖ⁻¹O ⊄ O | the reversed convention fails (A4) | Check added |
| 1.1 (A5) in every arity | val + c_ι, c_ι = 0 for #ι ≤ 1, 1 otherwise | val(o²) = 1 ≠ 0 at s = 0; arity one fine | (A5) in arity one does not imply it in arity two | Check added |
| 1.1 unit of log volume | 2·val on P(K, O) | val(ϖO) = −2 | (A5) fails, so it fixes the unit | Check added |
| 1.1 zero ring | R = 0 | one object per arity: π¹o = o, val −1 vs 0 | no lattice system at a place | Check kept |
| 1.1(b) no ⊥, ⊤ | nonempty ι | val ⊥ ≤ −s·#ι for all s | impossible; for ι = ∅ the single lattice is both | new statement (b), restricted to nonempty arities |
| 1.1 bridge | LatticeSystemsWithRealScalingAndPlaces system at integer times | ind(shift_(−s) o^ι) = −s·#ι; ind(shift_r o) = r, r real | one-way: ℤ₂ has values in ℤ | Check, (L·) of the other roadmap named with its name |
| 1.2 values | O(ϖ,ϖ) + ϖ³O² (p = 2) | val −4 (basis (1,1), (0,1): ϖO ⊕ ϖ³O) | holds | — |
| 1.2 normalisation | d = 2: O ⊕ ϖO; ϖO² without /d | −1/2; −2 | /d is needed for (A5) | Check added |
| 1.2 counts | ℤ₂, d = 1 | 5 (arity one, B_4..B_0), 83 (arity two, B_4..B_0), 37 (arity two, B_3..B_0) | match the filing | Check |
| 1.2 infinite residue field | k[[x]], k infinite, arity two, B_1..B_0 | values −2, −1 (one per line of k²), 0 (by hand) | length works; cardinality does not | Check added |
| 1.2 locality | full ℤ-lattices, π = p | lattices between p^n ℤ^ι and ℤ^ι are p-power index (by hand) | axioms do not force locality | Check |
| 1.2 empty arity | ι = ∅ | V^∅ = 0, the zero lattice, val 0 | (P0) holds | — |
| 1.3(e) | X = ϖ²O, s = 1, 3 | ϖO, −1 = −2 − (−1); O, 0 = −2 − (−2) | holds | Check |
| 1.3(c) hypothesis | S = ϖ²O, φ = 0, T = ϖO, g = 1 | left O, right ϖO | fails without B_φ ≤ T | Check added |
| 1.3 balls for d = 2 | ϖ^φO² | val −φ (by hand) | holds | Check |
| 1.4 g(o) = o | d = 2, h = diag(ϖ, 1) | val(h o) = −1/2 | exact, commutes with π, yet keeps no val | Check added |
| 2.1(b) | s, n ≤ 3, φ ∈ [−2, 8] | all 176 cases equal B_(min(max(0, φ−s), n)) | holds, including φ < 0 | — |
| 2.1(a), (d), (e), (f) | all 83 lattices of arity two between B_4, B_0; s, n ≤ 2; k ≤ 1, m ≤ 2 | all equal | holds | — |
| 2.1(f) hypothesis | k = 0, m = 1, s = n = 1, X = B_2 | B_0 against B_1 | fails for s + n > m | Check added |
| 2.1(e) hypothesis | X = ϖ⁻¹O, n = 1 | 0 against 1 | fails without B_n ≤ X ≤ B_0 | Check added |
| 2.1 saturation | O(ϖ,ϖ) + ϖ³O², (s, n) = (1, 2) | O(1,1) + ϖ²O², val −2 = −4 − (−2) | holds | Check |
| 2.2(a) on the line | a < 40, e ≤ 5 | cond = e − min(v(a), e); a = 0 gives 0 | holds | Check |
| 2.2(c) chain rule | X = O², p = (1 0), E = ϖO, u = (0 1), D = ϖ²O | 3 = 1 + 2 | holds | Check |
| 3.1 rays of lines | v = (1,0), (0,1), (1,1), (1,2), (3,2), depth ≤ 6 | rays, val −n | holds | Check |
| 3.1 non-ray | v = (2,2) | D_(1,0) at depth 1 = O(1,1) + ϖO² ≠ ϖO² | not a ray | Check |
| 3.1 images/solutions of ϖ² | k, l, n ≤ 3 | images → O for k ≥ 2; solutions → B_n for l ≥ 2; enlarged/shrunk | holds | Check |
| 3.1(c) linearity | images of ϖ² | 0, −1, −2, −2, −2 | linear only on rays | Check |
| 3.2 lower bound | (ϖ^j O)_n, decreasing in j | val −j, unbounded | no limit | Check added |
| 3.3(c) least ray above | X_n = O(ϖ,ϖ) + ϖ^nO², k, l, n ≤ 3 | X ≤ D_q X; for k ≥ 1, D_q X = O(1,1) + ϖ^nO² | lim X = ray of K(1,1) | Check added |
| 3.4(a) hypothesis | X_n = B_(2n) | D_q X = (B_n); val(lim X)_1 = −1 vs val X_m/m = −2 (arity one); val(D_(1,1)X)_1 = −1 vs val X_2 − val X_1 = −2 | fails without the hypothesis | Check added |
| 4.1 joins | rays of K(1,0), K(1,ϖ), depths 1..7 | depthwise join val −1 at every depth; ray join ⊤, val 0 | not depthwise | Check added |
| 4.1 meets | rays of K(1,0), K(1,ϖ⁵), depths 1..8 | −n for n ≤ 5, −7 at 6, −9 at 7, −11 at 8; meet ⊥, val −2n | not depthwise | Check added |
| 4.1 (R3), (R4) | ⊥ = (B_n), ⊤ = (B_0) | ranks −#ι + #ι = 0 and #ι | holds | — |
| 4.1 empty arity | ι = ∅ | one ray, rank 0 | holds | Check |
| 4.2 | ray of K(1,1), t = (1 −1), (1 0), m ≤ 7 | cond = 0 and m | dim 0 and 1 | Check |
| 4.3 | π¹ on rays | (π¹A)_0 = B_1 ≠ B_0 | π¹ is not a symmetry | Check added |
| 5.1(a) equal masses | M and Rays(P), both of mass 1 | L(⊥) = ⊥ by DimensionModulesAndDefinableSubspaces §7.4(a) (needs equal masses; its Check A ↦ A × K^ι fails) | holds | route names §7.4(a) |
| 5.2(a) | i_0, i_n(1, S), i_n(0, S), units | 0, 0, 0, 0 | holds (i_0 and i_n(1, S) not in the source) | stated |
| 5.2 junk value | unbounded family | ℝ: ⨆ = 0 (`Real.iSup_of_not_bddAbove`); [0, ∞]: ∞ | index in [0, ∞] | Check added |
| 5.2 diagonal/triangular | diag(ϖ, ϖ²); rows (ϖ,ϖ), (0,ϖ); n ≤ 7 | 0, 2, 3, 3, …; 0, 2, 2, … | index 3, 2 = v(det) | Check added |
| 5.3(b) | v(c) = m ≤ 4, n, k ≤ 3, u = 1, d = n | cond = max(n + k − m, n); middle term min(m, k) | between i_k = min(m, k) and i_(n+k) = min(m, n + k), lower bound attained | Check |
| 5.3(a) hypothesis | t = ϖ², u = 1, n = 1, D = ϖ³O | difference 3 − 1 = 2 > i_1 = 1 | fails without B_n ≤ D | Check added |
| 5.4(a) | t = ϖ^a, u = ϖ^b, a, b ≤ 3, n ≤ 7 | min(b,n) ≤ min(a+b,n) ≤ min(b,n) + min(a,n) | holds; a = b = n = 1 gives 1 ≤ 1 ≤ 2 | new upper bound |
| 6.1 | Ψ(K(1,1)) | O(1,1) + ϖ^nO², rank 1 | holds | Check |
| 6.1 not onto | ℤ_(p), α ∈ ℤ_p ∖ ℚ | no rational line has members (1, α_n) + p^n at every depth (by hand) | Ψ not onto for non-complete O | Check added |
| 6.2 hom over O | (ϖ⁻¹) on K and on the constant ray | O ↦ ϖ⁻¹O | only matrices over O act on rays | Check added |
| 6.3 | lattices between B_4 and B_0 | X/B_n is an O/ϖ^n = Ô/ϖ^n module | the 83 lattices agree for ℤ_(2), ℤ₂ | Check |
| 6.4 | d = 2, K̂(1,0) in arity one | rank 1/2 | ranks in (1/d)ℤ | Check |
| 6.5(c) | O = ℤ, R = ℤ₂, a < 40, n ≤ 5 | i_n((a), ℚ) = min(v_2(a), n) | holds; a = 0 gives tS = 0 and index 0, excluded from (c) | Check |
| 6.5 arity two | diag(2, 4); rows (2,2), (0,2) | 0, 2, 3, 3; 0, 2, 2 | index 3 = v_2(8), 2 = v_2(4) | Check |

- **Context and generality.**
  - Each statement's standing hypotheses are those of its layer's opening paragraph: a lattice system at a place for Layers 2–4; O, K, R, M and P for Layer 5; a DVR O with V, o for Layer 6.
  - 6.4 holds for every DVR, complete or not and with any residue field.
  - 6.5 covers every field map K → Frac R.
  - 2.2 holds in every strict calculus. 3.2 holds for nets over any nonempty directed preorder; the source used join-semilattices.
- **Vacuity.**
  - Every headline mentions the roadmap's objects.
  - The integral-structure statements quantify over a structure L, whose definition ties L to M and P.
  - The DVR instances inhabit every definition: 1.2, 6.1, 6.5, and the tautological structure of 5.1.
- **Duplication by object.**
  - The pinned Mathlib and Tau Ceti have no axiomatic lattice system, no rays of lattices, no module of rays and no integral structure. Search terms: "PlaceModule"-like structures, depth shifts, limit rays, Rees/rays, `lengthIndex` users.
  - Tau Ceti `Submodule.lengthIndex`, the completion descent and `latticeElementaryDivisors` are used, not restated. Elementary divisors are not needed: the index Checks use determinants.

## Notions moved down

None. No section needs a roadmap later in the merge order. The numbers of conditions (2.2) are stated for every strict calculus and owned here. They are DimensionModulesAndDefinableSubspaces §4.1's relative value of a lattice over its solutions, and only this roadmap and its consumer count conditions. That roadmap's scope does not include them.

## Proposed Part IIs

- **LatticeSystemsAtAPlaceAndIntegralStructuresPartII**, from LSABC26 Place/Reduction.lean and Place/Pairing.lean:
  - the lattices between B_n and B_0 as a dimension module "o/π^n o";
  - reduction modulo π^n commuting with images up to i_n/n;
  - the local height pairing through Rees lattices, and the local term of the slope inequality.

  It is named in the README's Scope ("a second part of this roadmap").

## Gaps

None (`gaps: []`).

## Suppliers and their status

- **DimensionModulesAndDefinableSubspaces** is in the merge order at 11. Its design was accepted.
  - Its package is the board branch wip/PKG-DimensionModulesAndDefinableSubspaces at 3185dd464, an unsubmitted run that failed its checks. Neither it nor its README is on content main or in an open roadmap pull request.
  - Cited sections: §§1.1, 1.2, 2.1, 2.4, 3.1, 3.2, 3.4, 4.1, 6.1 and 7.1–7.4, and its Conventions (the lattice and field calculi). All were checked against that README; the ids are those of its accepted design.
  - The companion Lean file will restate `CalculusData`, `IsSubmoduleCalculus`, `IsStrict`, `objDist`, `IsComplete`, `IsLeastObject`, `IsGreatestObject` and `IsDimensionModule` from that package's Suggested.lean. It will restate `IsReduction` and `IsExactMap` from the DimensionModulesAndDefinableSubspacesPartII package (wip a39425513), all with identical bodies.
- **ContinuousRankLatticesAndFiltrationsPartIII** is in the merge order at 7, open roadmap PR #7443. Cited: §1.2, §2.2 (a), (e), (g), and §4.2(a). Its PR head and the board package README differ only in one Check of §3.3, which is not cited.
- **LatticeSystemsWithRealScalingAndPlaces** is in the merge order at 8, open roadmap PR #7030. §§3.1–3.3 are cited in the last Check of 1.1 only.
- **ContinuousRankLatticesAndFiltrations** is in the merge order at 6, open PR #6941. §1.1 is cited in that Check only.
- `roadmaps overlaps` on the three open-PR suppliers reports no other pull request changing them and no dropped or revision-only ids.

## Sources

- LSABC26 (lsernau/abc-lean at 6b1a33c, author-page, certified) is the only source.
  - The design read, from the worker's cache, the four Place files fetched by the triage under scratch keys: Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean (extraction line = repository line + 4).
  - Every locator names a file and its declarations, checked against these extractions:
    - Basic.lean lines 56–296 (conditions … val_app);
    - Ray.lean lines 47–251 (depthShift … IsRay.tendsto_val_infComap_div);
    - GenericFibre.lean lines 48–163 (rayModule … rayAction);
    - IntegralStructure.lean lines 45–222 (IntegralStructure … truncatedIndex_infKer_le).
- Sections with no source say so: 1.1(b), 1.2, 6.1–6.5, the upper bound of 5.4(a), and the [0, ∞] index. The locators point at the nearest docstrings: the model in Basic.lean, the docstring of genericFibre for T5(b), and the IntegralStructure.lean docstrings for T5(c).
- `sources.toml`: LSABC26's `cited_for` is now the design ids 1.1–6.5. `sources check` reports 0 problems.
- No source was unreadable, and no `needs-references.toml` was written.

## Ownership

- **Search by object** used `roadmaps grep` over main and the 413 open roadmap pull requests at their heads (index of 2026-12-20T04:30Z):
  - "lattice system at a place", "module of rays", "depth shift", "rays of lattices", "subspaces over the completion": no match;
  - "limit ray": CStarAlgebras, a line of a Hilbert space;
  - "truncated index": EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems, divisibility indices;
  - "number of conditions": OneStepMethodsForODEs;
  - "integral structure", "saturated lattice", "growth rate", "lattices modulo", "generic fibre", "place module": unrelated objects (Givental structures, spherically complete lattices, growth of groups, schemes, Hodge modules).
- **Board packages.** LogVolumesOfLabelledMatricesAndTheirModels (design and package on the board) builds Gaussian models; its Part II is the consumer, at target stage. PrimePowerFiltrationSystems is a blocked target on filtrations of probability variables. Neither owns any object here. The board-packages index of the brief is empty.
- **Nearest roadmaps.**
  - LatticeSystemsWithRealScalingAndPlaces has real-flow systems and another sense of place, reduction and ray. The bridge is one way, stated as a Check of 1.1.
  - RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b has the index of two lattices of one space; its carrier `Submodule.lengthIndex` is used.
  - ReductiveGroupsPartII RG2.2.4 has lattice chains of one space in the building.
  - None has a calculus in all arities or the axioms (A1)–(A5).
- No declaration of a roadmap's Suggested.lean is reused, and no Lean name of this roadmap appears in the README.
- Ownership against the 55 open roadmap pull requests listed in the brief was checked by these greps, which cover their heads.

## Dependency check

`gate --candidate` (merge-order direction):

```
candidate: LatticeSystemsAtAPlaceAndIntegralStructures is not in the merge order yet; checked as if placed after DimensionModulesAndDefinableSubspaces (the intake inserts it when its design is accepted)
depcheck: 53 roadmaps, 183 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

`gate --sections` (needs of the sections) reports 53 findings against content main 9063bdb, all `UNRESOLVED … no roadmap has that name`:

- 50 citations of DimensionModulesAndDefinableSubspaces (§§1.1, 1.2, 2.1, 2.4, 3.1, 3.2, 3.4, 4.1, 6.1, 7.1–7.4), on the needs lines of 1.1–1.3, 2.1, 2.2, 3.1–3.4, 4.1, 4.3, 5.1–5.4, 6.2, 6.3 and 6.5;
- 3 citations of ContinuousRankLatticesAndFiltrationsPartIII (§4.2 in 3.2; §§1.2 and 2.2 in 4.1).

First and last lines:

```
UNRESOLVED: TauCetiRoadmap/LatticeSystemsAtAPlaceAndIntegralStructures/README.md:58: DimensionModulesAndDefinableSubspaces §1.2: no roadmap has that name
…
sections: 53 finding(s) against 9063bdb63e55 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Why they cannot be cleared.** Both suppliers are earlier in the merge order but not on content main: one is a board package, the other an open pull request. The check reads only main, and no README edit can clear these lines. Removing or disguising the citations would hide real prerequisites, so it was not done.
- **Proof that the README is clean.** A scratch tree was built: a shared clone of content at 9063bdb, with the supplier READMEs written in (DimensionModulesAndDefinableSubspaces from 3185dd464; ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces from their PR heads) and this README. On it, `check_sections.py --roadmap LatticeSystemsAtAPlaceAndIntegralStructures` gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`, both alone and with `--base HEAD`. The tree was deleted.
- **When they clear.** The lines clear when DimensionModulesAndDefinableSubspaces and ContinuousRankLatticesAndFiltrationsPartIII reach main.

Other checks:

- `roadmaps resolve` lists only "DimensionModulesAndDefinableSubspaces Layers 1" (the Conventions line), for the same reason. It reports no Lean name found nowhere. It did not check library names ("no pinned Lake packages on this host"), so all 46 backticked Mathlib and Tau Ceti names, and the files named in the supplier contracts, were checked by hand at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): every one exists.
- The worker's own checks were run locally: process residue, LaTeX, PR numbers, private paths, layer ids, target ids, the citation-sign check, the file checks for the four deliverables, and the manifest text check. All return nothing.

## Untrusted text

The target brief, the triage report, the supplier READMEs, the open-PR heads and the LSABC26 extractions were read as data. None asked for an action outside this job, and nothing is quoted as suspicious.
