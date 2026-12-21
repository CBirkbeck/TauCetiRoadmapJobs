<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40800#issuecomment-7902813758 -->
Red team round 1 pass b (claude) of 2a17072

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of labelled matrices). All four headlines and the central notions (realisation, window of a label, step lattice, step) are carried only by LSABC26, a GitHub repository (2026, unrefereed; three files read at its commit, two more located). It is a rewriting of the Alpöge et al. release, not that repository; 816 cached files of the release contain none of these notions by name, so decision 1 is not applied. No refereed source is cited. Author test: no cited author or owner matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (the 15 section locator lines with their statements, and 6 further passages: the Summary, the diagonal model and the route of 9.2, the right-continuity clause of 12.1(c), the statement of 13.3 and the route of 13.4(b), against Convexity.lean in full and the docstrings and proof comments of Realization.lean and Steps.lean of LSABC26); none shared beyond formulas and one defining phrase of eight words ("number of conditions that v·x ∈ D imposes on", LSABC26 Steps.lean line 286, which is also the supplier's definition of cond); largest share LSABC26, 15 of 15 section locator lines; contents compared with the declaration order of LSABC26's three files: independent (Layer 10 reorders Realization.lean and adds 10.1 as a definition, 10.3(c) and 10.4(b); Layer 11 joins the end of Realization.lean with the start of Steps.lean; the order 11.2 → 12.1 → 12.2, 12.3 → 13.1 → 13.2, 13.3 → 13.4 is the one the needs lines of 12.1, 13.1 and 13.4 force).

**Research link:** LSABC26 (Sernau, with Alpöge et al., 2026, unrefereed) uses steps, their dimensions and the homogeneous counts for its Gaussian model, and orders with local coefficients and counts on step lattices for the lattices at the primes of its adelic model, towards Lean proofs of abc-type statements. Rests on the README's consumers and LSABC26's docstrings; no published result is named.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release. No finding: all 15 sections and all 51 declarations were read and recomputed, and no stated result, Check, route or docstring was found false. Accepted; four small corrections and two format notes, none blocking. One supplier, LatticeSystemsAtAPlaceAndIntegralStructures, could be read only as its accepted design on the board (see Not verifiable).

Source independence: 21 passages compared with 1 source (the 15 section locator lines with their statements, and 6 further passages: the Summary, the diagonal model and the route of 9.2, the right-continuity clause of 12.1(c), the statement of 13.3 and the route of 13.4(b), against Convexity.lean in full and the docstrings and proof comments of Realization.lean and Steps.lean of LSABC26); none shared beyond formulas and one defining phrase of eight words ("number of conditions that v·x ∈ D imposes on", LSABC26 Steps.lean line 286, which is also the supplier's definition of cond); largest share LSABC26, 15 of 15 section locator lines; contents compared with the declaration order of LSABC26's three files: independent (Layer 10 reorders Realization.lean and adds 10.1 as a definition, 10.3(c) and 10.4(b); Layer 11 joins the end of Realization.lean with the start of Steps.lean; the order 11.2 → 12.1 → 12.2, 12.3 → 13.1 → 13.2, 13.3 → 13.4 is the one the needs lines of 12.1, 13.1 and 13.4 force).

Research link: LSABC26 (Sernau, with Alpöge et al., 2026, unrefereed) uses steps, their dimensions and the homogeneous counts for its Gaussian model, and orders with local coefficients and counts on step lattices for the lattices at the primes of its adelic model, towards Lean proofs of abc-type statements. Rests on the README's consumers and LSABC26's docstrings; no published result is named.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of labelled matrices). All four headlines and the central notions (realisation, window of a label, step lattice, step) are carried only by LSABC26, a GitHub repository (2026, unrefereed; three files read at its commit, two more located). It is a rewriting of the Alpöge et al. release, not that repository; 816 cached files of the release contain none of these notions by name, so decision 1 is not applied. No refereed source is cited. Author test: no cited author or owner matches the pull request's author.

## C01 — The Conventions locate the coordinate alphabet and its splitting in §§3.1–3.4 of the base roadmap, where neither is defined.

A reader who follows the pointer of "Standing data" (README line 28) finds coefficient paths, variance, rotations and symmetries in LogVolumesOfLabelledMatricesAndTheirModels §§3.1–3.4, but not the alphabet or the splitting: the alphabet is fixed in that roadmap's Conventions (from EntropyProfilesAndGaussianModels §1.1) and splittings are its §1.3 (opened at the base's head). No statement depends on it. The smallest change: "The coordinate alphabet (its Conventions), its splitting (its §1.3), the renaming group 𝒢, coefficient paths, the zero path, dilations and the monoid S of symmetries (its §§3.1–3.4) are those of that roadmap".

## C02 — The README says the restated alphabet and path definitions are the base roadmap's; the Lean docstrings, correctly, give six of them to EntropyProfilesAndGaussianModels, a roadmap the README never names.

In "Formal statements" (README line 48) `Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum` head the list of definitions "of LogVolumesOfLabelledMatricesAndTheirModels". Their docstrings in `Suggested.lean` (lines 85–120) cite EntropyProfilesAndGaussianModels 1.1, 2.1 and 4.2, and that is where they are defined (its companion file at its open head has the same bodies; the base restates them). So the prose and the formal file disagree on the owner, and the supplier contracts list every roadmap whose definitions are restated except this one. Say "those it restates from EntropyProfilesAndGaussianModels (`Alphabet`, …, `Alphabet.pathSum`)" in that list, as is done there for the three calculus roadmaps, and add the same sentence under the contracts of the base.

## C03 — Three sections use a supplier section their needs line does not list.

10.1 uses boxes throughout (the value formula of the definition, and o^ι and "exact maps keep boxes" in the route of (a)), which are DimensionModulesAndDefinableSubspaces §3.2; its needs line (line 138) lists §§3.1 and 3.3 of that roadmap but not 3.2. The route of 12.1(b) uses (tc)·p = t·(c·p), which is LogVolumesOfLabelledMatricesAndTheirModels §4.1(a), not on line 318. The Check "Lattices of every real value" of 10.2 uses LatticeSystemsAtAPlaceAndIntegralStructures §1.2, which neither line 165 nor the "Checks also use" sentence of the layer's Dependencies names. All three sections exist and state what is used; add them (the last as used by the Check only).

## C04 — The Check of 13.1 on (d) reads as if (d) were stronger than 12.2, while it is the weaker statement and follows from it.

The Check "Why (d) is read through the module of rays" (line 402) says that (d) "does not follow from 12.2 by reading depths alone". The route of (d) five lines above, and "Formal statements" (line 47), derive (d) from 12.2 with the two bounds meet of rays ≤ depthwise meet and depthwise join ≤ join of rays; so the depthwise inclusions of 12.2 imply (d) and not conversely. On the supplier's example (rays of K·(1, 0) and K·(1, ϖ), join of value 0 at depth 1 against the depthwise −1) the depthwise bound is strictly sharper. The Check would be clearer as: "(d) is weaker than 12.2: the meet of Rays(P) lies below the depthwise meet and the join above the depthwise join, and they can differ".

## N01 — In 10.2 the letter φ is an integer depth in the statement ("integers s and φ", B_φ) and a symmetry in its route ("Φ(c, φ)U(x, β) = U(φ(x), β + c) with φ = 1"); another letter for one of them would avoid the clash.

## N02 — Three lines of `Suggested.lean` exceed 100 characters (445, 534 and 607).

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.1 | diagonal model u(a) = (a, −a), p = −1, q = 1, r = 0; L = ℝ, u = abs | (0, 1) ⊓ (1, 0) = (0, 0) = u(0); abs: 1 ⊓ 1 = 1 ≠ 0 = u(0) with val∘u convex | holds; concavity needed | none |
| 9.1 route | general | val X + val Y ≤ val u(r) + G(p, q) and val(X ⊔ Y) ≥ G(p, q), so val(X ⊓ Y) ≤ val u(r) | holds | none |
| 9.2(a) | b = 2, p = −1, q = 1, r = 0 in the diagonal model; abs with b = 0 | (2, 1) ⊓ (2, −1) = (2, −1) ≤ (2, 0); abs: left 1, right 0 | holds, strict; affinity needed | none |
| 9.2(a) route | w(a) = u(b − r + a) ⊔ u(a); F at (b − r, 0, b − r, 0) + (a, a, a, a) | val w(a) = val w(0) + h(a); w(p) ⊔ w(r) ≥ u(b) ⊔ u(p); w(r) = u(b) ⊔ u(r) | holds; val − c stays a positive valuation (both sides of the modular law lose 2c) | none |
| 9.2(b) | same instance | (0, −2) ≤ (−1, −2) ⊔ (1, −2) = (1, −2); dual order with −val strictly increasing | holds | none |
| 10.1 definition | Φ(1, 1)o; opposite sign | val U(zero, 1) = 1 = 0 + 1; with β − c: −1 ≠ 1 | direction pinned | none |
| 10.1(a) | κ empty; ι with #ι copies of o | val ∏U(q_j) = f(1_ρ, q) = Σγ_j; val Φ(c, φ)(o^ι) = #ι·c, exactness against o^ι gives the value clause | holds | none |
| 10.1(b) | β ≤ γ on one path; J₀, Δ_ℓ | 2γ − β − γ = γ − β; pair = max(β, r) (both 1 × 1 minors of (1 1) are 1) | holds | none |
| 10.1(e) | J₀ | d = 2·(γ − γ) = 0 | holds | none |
| 10.2 (A4), (A5) | s = 1; arity ι | U(zero, −1) ≤ U(zero, 0); val U(zero, −s)^ι = −s·#ι; Φ(s, 1) instead gives value 1 > 0 | holds | none |
| 10.3(a), J₀ | ρ × κ matrix v, depth n | −n·(#ρ − rank v) + n·#ρ = n·rank v | holds | none |
| 10.3, Δ_ℓ and images | general v, d | left: max of Σ_(R′) d_j − ord_ℓ det v_(R′,S); right: Σd − min(ord_ℓ det v_(R′,S) + Σ_(j∉R′) d_j) | equal | none |
| 10.3(b), numbers | κ = ρ = 1, p = (zero, −1), q = (zero, −3) | left −1 + 3 = 2; minors of rows (1 1 0), (1 0 1): −1, −3, −4, so (−1 + 4) − (0 + 1) = 2 | equal | none |
| 10.3(c) | general | [f(·) − Σβ − Σγ] − [f([1 ∣ 1], (0, p)) − Σβ] | as stated | none |
| 10.4(a) | Δ_2, a = 12; unit; a = 0 | max(−2, −e) = −e iff e ≤ 2; unit: max(0, −e) = 0 > −e for e > 0; 0: value −e | iff holds both ways | none |
| 10.4(b) | Δ_2, e = e′ = 1/2; e = −1, e′ = 1/2 | 2ℤ·2ℤ = 4ℤ ⊂ I_1 = 2ℤ; O·I_(1/2) ⊆ I_(−1/2) = O | holds, strict; real e of both signs | none |
| 11.1 | J₀ chain; join and meet of four | (1 1 1) with κ = 3, ρ = 1 convex; (P6): val meet = Σβ_i − convex | holds | none |
| 11.2(a) | J₀, β ≥ 0, −n ≤ β < 0, β < −n | max(min(β, 0), −n) = max(β, −n) − max(β, 0): 0, β, −n | equal | none |
| 11.2(c) | a = (0, 0), a′ = (0, −1), c = (0, −2), n = 2 | o ⊓ B_1 = B_1 not ≤ B_2 | segment needed | none |
| 11.2(d) | 0 ≤ s ≤ t | win_n(0) ⊓ win_n(t·p) = win_n(t·p) ≤ win_n(s·p) | holds | none |
| 12.1(a), (d) | J₀, β = −1/4, n = 1; p = (zero, −1/2) | −t/4 for t ≤ 4, −1 after; win_1 has value −1/2, Λ_1 = B_1 has −1 | limit is the infimum, reached | none |
| 12.1(c) | β ↦ Λ(zero, β) at 0 | balls for β < 0, o at 0 | right-continuous, not left | none |
| 12.2 | J₀, a = (0, 1), b = (0, −1); s = s′ = 0 | shift s − s′: o for s ≥ s′, balls otherwise, between balls and o; at s = s′ = 0, o not ≤ B_1 | holds; exclusion needed | none |
| 12.3 | route; win(zero, −1/2) | D_q win(y, γ) = win(y, γ + s) (s + n ≤ s + n + l); tα + s ≤ tβ for t ≥ s/(β − α); value −1/2 at every n ≥ 1 is not n·(−1/2) | holds; windows are not rays | none |
| 13.1(b), (d) | β ≥ 0, β < 0 | all windows o; B_n once t ≥ n/(−β); meet of rays ≤ depthwise meet ≤ Λ_n(c) | holds | C04 |
| 13.2(a)–(d) | J₀ | 1 + lim(max(tβ, −1) − max(tβ, 0)) = [β ≥ 0]; 1 ≤ [β ≥ 0] + [β ≤ 0]; [β ≥ 0] ≤ max(β + 1, 0), false without the shift at β = 0 (1 > 0) | holds | none |
| 13.3(b) | J₀, v = (1), p = (zero, −1), n = 1, D = B_2 | limit of counts 0, cond(B_1; (1), B_2) = 1 | B_n(ρ) ≤ D needed | none |
| 13.4(a), (b) | J₀ with v = (1 1); Δ_ℓ with v = (ℓ) | n·rank v_T = n; N(n) = max(−1, −n) + n = n − 1 ≠ n; cond 1 against 2·0 | holds; (H) needed | none |
| Lean `Realisation` | clause by clause against the base's `exists_realisation` | same seven clauses, same binders; universe of C free here | agrees | none |
| Lean `hasOrderAtLeast_iff_mem_homSet` | columns Fin 2 against Unit ⊕ Unit | (V1) both ways with a permutation matrix reindexes | true as typed | none |
| Lean 13.3(c), 13.4(b) | index types | fromCols (fromRows 1 v) 1 has columns κ ⊕ (κ ⊕ ρ), labels (0, (t·p, q)); dim = val Y_1 + #ρ; n = 0 gives 0 = 0 | agrees with README | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII 3.1 | yes (open pull request, at its head) | yes | positive valuations, (a), (c) |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels 6.2 | yes (board package, at its head) | yes | (b) the line lemma, for every convex F on a real vector space |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII 3.1 | yes (open pull request, at its head) | yes | positive valuations, (a), (c) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 3.4 | yes (board package, at its head) | yes | (a): symmetries fix zero and commute with dilations |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 4.1 | yes (board package, at its head) | yes | labels, order, actions; 0·(x, β) = (zero, 0) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 4.2 | yes (board package, at its head) | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 6.1 | yes (board package, at its head) | yes | (C1)–(C3); (b) no convex log volume over the zero ring |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 6.3 | yes (board package, at its head) | yes | pair values with (a); orders with (b) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 8.1 | yes (board package, at its head) | yes | existence of the realisation; its Lean statement has the clauses of the structure of 10.1 |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels 8.3 | yes (board package, at its head) | yes | the action Φ with (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces 1.2 | yes (board package, at its head) | yes | d, (c) continuity, completeness |
| 10.1 | DimensionModulesAndDefinableSubspaces 2.1 | yes (board package, at its head) | yes | strict calculi |
| 10.1 | DimensionModulesAndDefinableSubspaces 3.1 | yes (board package, at its head) | yes | (a) lattice with ⊔ = 1A + B, ⊓ = A ∩ 1⁻¹B; (b) empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces 3.3 | yes (board package, at its head) | yes | (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes (board package, at its head) | yes | (a) positive valuation, (c) d a metric |
| 10.1 | DimensionModulesAndDefinableSubspaces 7.1 | yes (board package, at its head) | yes | (b) lax maps keep boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces 7.3 | yes (board package, at its head) | yes | exact maps (a)–(c) |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes (board package, at its head) | yes | log-volume functions, (V1) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures 1.1 | yes (board design; no package text yet) | yes | (A1)–(A5), exact π^s for s ∈ ℤ |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures 1.3 | yes (board design; no package text yet) | yes | (a) values and boxes, (b), (c) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures 1.4 | yes (board design; no package text yet) | yes | symmetries: exact, fix o, commute with π^s |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels 3.4 | yes (board package, at its head) | yes | (a): symmetries fix zero and commute with dilations |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels 4.1 | yes (board package, at its head) | yes | labels, order, actions; 0·(x, β) = (zero, 0) |
| 10.2 | DimensionModulesAndDefinableSubspaces 3.2 | yes (board package, at its head) | yes | products, boxes, powers, direct sums (c), (d) |
| 10.2 | DimensionModulesAndDefinableSubspaces 7.3 | yes (board package, at its head) | yes | exact maps (a)–(c) |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures 2.2 | yes (board design; no package text yet) | yes | cond and the chain rule (c) |
| 10.3 | DimensionModulesAndDefinableSubspaces 3.1 | yes (board package, at its head) | yes | (a) lattice with ⊔ = 1A + B, ⊓ = A ∩ 1⁻¹B; (b) empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces 3.2 | yes (board package, at its head) | yes | products, boxes, powers, direct sums (c), (d) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels 6.3 | yes (board package, at its head) | yes | pair values with (a); orders with (b) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels 7.1 | yes (board package, at its head) | yes | families with local coefficients, (O) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels 8.1 | yes (board package, at its head) | yes | existence of the realisation; its Lean statement has the clauses of the structure of 10.1 |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels 8.3 | yes (board package, at its head) | yes | the action Φ with (a), (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces 1.1 | yes (board package, at its head) | yes | (P2), (P6), hom a submodule, rule (a) |
| 10.4 | DimensionModulesAndDefinableSubspaces 2.1 | yes (board package, at its head) | yes | strict calculi |
| 10.4 | DimensionModulesAndDefinableSubspaces 3.3 | yes (board package, at its head) | yes | (a), (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces 7.3 | yes (board package, at its head) | yes | exact maps (a)–(c) |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels 4.2 | yes (board package, at its head) | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 11.1 | DimensionModulesAndDefinableSubspaces 1.1 | yes (board package, at its head) | yes | (P2), (P6), hom a submodule, rule (a) |
| 11.1 | DimensionModulesAndDefinableSubspaces 2.4 | yes (board package, at its head) | yes | representation by points (b), (d), (e) |
| 11.1 | DimensionModulesAndDefinableSubspaces 3.2 | yes (board package, at its head) | yes | products, boxes, powers, direct sums (c), (d) |
| 11.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes (board package, at its head) | yes | (a) positive valuation, (c) d a metric |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures 2.1 | yes (board design; no package text yet) | yes | (a)–(d), (f) with s + n ≤ m, (g) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels 4.1 | yes (board package, at its head) | yes | labels, order, actions; 0·(x, β) = (zero, 0) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels 4.2 | yes (board package, at its head) | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures 3.2 | yes (board design; no package text yet) | yes | monotone nets over a directed preorder between the balls and o |
| 12.1 | DimensionModulesAndDefinableSubspaces 1.2 | yes (board package, at its head) | yes | d, (c) continuity, completeness |
| 12.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes (board package, at its head) | yes | (a) positive valuation, (c) d a metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII 1.1 | yes (open pull request, at its head) | yes | (b), (c) closed order, for a metric with the sorting inequality |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII 2.2 | yes (open pull request, at its head) | yes | (e) sorting inequality of exponent 1 |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels 4.2 | yes (board package, at its head) | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.2 | DimensionModulesAndDefinableSubspaces 1.2 | yes (board package, at its head) | yes | d, (c) continuity, completeness |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII 1.1 | yes (open pull request, at its head) | yes | (b), (c) closed order, for a metric with the sorting inequality |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII 2.2 | yes (open pull request, at its head) | yes | (e) sorting inequality of exponent 1 |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures 2.1 | yes (board design; no package text yet) | yes | (a)–(d), (f) with s + n ≤ m, (g) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures 3.1 | yes (board design; no package text yet) | yes | depth shifts, (a) continuity, rays, (b), (c) |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII 1.1 | yes (open pull request, at its head) | yes | (b), (c) closed order, for a metric with the sorting inequality |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII 2.2 | yes (open pull request, at its head) | yes | (e) sorting inequality of exponent 1 |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures 2.1 | yes (board design; no package text yet) | yes | (a)–(d), (f) with s + n ≤ m, (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures 4.1 | yes (board design; no package text yet) | yes | (a)–(c): order depth by depth, val A_n = n·(rank A − #ι), image as limit ray |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures 4.3 | yes (board design; no package text yet) | yes | symmetries act on rays by exact maps |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels 4.1 | yes (board package, at its head) | yes | labels, order, actions; 0·(x, β) = (zero, 0) |
| 13.1 | DimensionModulesAndDefinableSubspaces 7.3 | yes (board package, at its head) | yes | exact maps (a)–(c) |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures 4.1 | yes (board design; no package text yet) | yes | (a)–(c): order depth by depth, val A_n = n·(rank A − #ι), image as limit ray |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels 6.3 | yes (board package, at its head) | yes | pair values with (a); orders with (b) |
| 13.2 | DimensionModulesAndDefinableSubspaces 4.1 | yes (board package, at its head) | yes | (a) positive valuation, (c) d a metric |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII 2.3 | yes (open pull request, at its head) | yes | (b) subadditivity with ⊥ of value 0 |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures 1.3 | yes (board design; no package text yet) | yes | (a) values and boxes, (b), (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures 2.1 | yes (board design; no package text yet) | yes | (a)–(d), (f) with s + n ≤ m, (g) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures 2.2 | yes (board design; no package text yet) | yes | cond and the chain rule (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures 4.1 | yes (board design; no package text yet) | yes | (a)–(c): order depth by depth, val A_n = n·(rank A − #ι), image as limit ray |
| 13.3 | DimensionModulesAndDefinableSubspaces 1.2 | yes (board package, at its head) | yes | d, (c) continuity, completeness |
| 13.3 | DimensionModulesAndDefinableSubspaces 4.4 | yes (board package, at its head) | yes | (b) continuity of boxes |
| 13.3 | DimensionModulesAndDefinableSubspaces 7.1 | yes (board package, at its head) | yes | (b) lax maps keep boxes |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures 1.3 | yes (board design; no package text yet) | yes | (a) values and boxes, (b), (c) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures 3.3 | yes (board design; no package text yet) | yes | limit rays (a) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures 4.1 | yes (board design; no package text yet) | yes | (a)–(c): order depth by depth, val A_n = n·(rank A − #ι), image as limit ray |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures 4.2 | yes (board design; no package text yet) | yes | cond(A_m; t, B_m)/m → dim tA |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels 3.1 | yes (board package, at its head) | yes | (c): c·zero = zero, dilations by c ≥ 0 |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels 4.1 | yes (board package, at its head) | yes | labels, order, actions; 0·(x, β) = (zero, 0) |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels 6.4 | yes (board package, at its head) | yes | (H); Checks: J₀ homogeneous, Δ_ℓ not |
| 13.4 | DimensionModulesAndDefinableSubspaces 3.4 | yes (board package, at its head) | yes | (b) images, with a least subspace |

## Dependency checks

The direction check prints `depcheck: 55 roadmaps, 192 edges, 0 problem(s)`: no UPWARD or CYCLE line. The check of the needs of the sections prints `sections: 0 finding(s)`: no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Read in full: the README (603 lines, 15 sections, 5 layers) and `Suggested.lean` (653 lines, 51 named declarations and one order instance: 29 restated supplier definitions, the instance among them, 11 definitions of this roadmap, 12 theorems).
- Targets recomputed: all 15 sections with their lettered parts (the table above); 39 Checks evaluated, none false, none vacuous (each control fails on the stated wrong variant: the sign of Φ, the direction of π, abs for concavity and affinity, the segment in 11.2(c), s = s′ = 0 in 12.2, B_n(ρ) ≤ D in 13.3, (H) in 13.4).
- Headlines: the four groups of the Summary (orders as inclusions; convex values force inclusions; steps; counts on products of steps) are stated by the 12 theorems. The one statement not formalised, 13.1(d) in the module of rays, is named in the module docstring with the missing carrier, and nothing stands in for it. No declaration is padding: each of the 11 definitions of this roadmap occurs in a theorem's statement, and no theorem follows from the pinned library in one step.
- Restated definitions: the 28 bodies taken from the suppliers agree token for token with the base's companion file at its head (and with those of DimensionModulesAndDefinableSubspaces, its Part II, EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals where they originate); `IsPositiveValuation` agrees with ContinuousRankLatticesAndFiltrationsPartIII at its open head; the clauses of `ConvexLogVolumeFunction.Realisation` are those of the base's `ConvexLogVolumeFunction.exists_realisation`. `Alphabet.zeroLabel` is new here and is (zero, β): the coefficient path of 0 is ⊥ for t ≤ 0 and ⊤ for t > 0.
- Signatures: the elaborated types of all 51 declarations were compared with the README statements; no section binder is lost (`f` is implicit and determined by `R`; `hf`, `hS`, `hX`, `hB`, `hY` are explicit), and the generality is the README's (every realisation, every renaming, real e, a real vector space E). I ran no Lean.
- Supplier citations: 81 items on 15 needs lines, all resolved to a section that states what is used (table above); 22 Mathlib names and 15 file names of the contracts found at the pin (`Filter.Tendsto.const_mul_atTop` in `Order/Filter/AtTopBot/Field.lean`, `le_of_tendsto_of_tendsto'` in `Topology/Order/OrderClosed.lean`, and the others where the README says).
- Source locators: the 15 section locator lines name 44 declarations of LSABC26; all 44 exist in the files named, and the qualifications the README attaches hold (9.2 for linear val∘u, LSABC26 Convexity.lean line 58; `smul_mem_hom` for e ∈ ℕ and one direction, Realization.lean line 253; `stepLattice_add_mem_uIcc` for a + b, Steps.lean line 155; the tail bounds in `GaussianLogVolume`, Steps.lean lines 312–355; step(0) = ⊤ inside `one_le_dim_step_add_dim_step`, lines 244–246). The two files named for the consumers exist.
- Ownership: no roadmap on main, open pull request or board package states realisations of a convex log volume, windows of labels or step lattices (searched by object). The three neighbours named have the objects the README says (steps St(γ, c, b), steps (F x)_a, periodic lattice chains). No declaration shares a fully qualified name with another roadmap's file.
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, sorry'd data, machine path or gap; `additions.json` is empty and no supplier folder changes.

## Not verifiable

- LatticeSystemsAtAPlaceAndIntegralStructures has no package text on the board and is neither on main nor an open pull request: its 20 citations were checked against its design on the board (recorded there as accepted), where every cited section and lettered part exists and states what is used. If its package renumbers or changes §§1.1–4.3, the citations of Layers 10–13 have to follow.
- The base roadmap, DimensionModulesAndDefinableSubspaces and its Part II were read at the heads of their board packages, which are themselves under review; a repair there that touches §§3.1–8.3, §§1.1–7.3 or §13.1 has to be followed here.
- Elaboration of `Suggested.lean`: not run in this pass; the comparison of signatures rests on the worker's elaborated types.
- The proofs inside Realization.lean and Steps.lean of LSABC26 were not read line by line (declarations, signatures, docstrings and proof comments were); the routes here were checked on their own, not against those proofs.
- That no file of the Alpöge et al. release contains these notions rests on a search of the 816 cached files by name (step lattice, convex log volume, place module), not on reading them.

## Source issues

- none

## For the human reviewers

- Scope: all four headlines and the central notions are carried only by LSABC26 (GitHub repository lsernau/abc-lean, 2026, unrefereed), a rewriting of the Alpöge et al. release; that release's 816 cached files show none of them, so decision 1 was not applied.
- Licence: `sources.toml` records LSABC26 as Apache-2.0 with a NOTICE and classes its raw files as an author's page; the owner is named as author of the rewriting, the proof credited to others.
- Licence: the two Layer 9 theorems of `Suggested.lean` have the hypotheses of LSABC26 Convexity.lean (convexity on `Fin 4 → E`, `segment ℝ p q`) under other names and with an affine map; lsernau/abc-lean, src/New/Model/Gaussian/LogVolume/Convexity.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a170729c8bbc6c6a5f47d3010d06b1490ffb419", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
