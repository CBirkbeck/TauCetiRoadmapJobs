<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40800#issuecomment-7902810186 -->
Red team round 1 pass a (claude) of 2a17072

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: number theory (lattices and log volumes), mathematics. All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026; three files read), no refereed source found in the README or the manifest. Maintainers' decision 1 names two other repositories and is not stretched to this one. No cited author or owner matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (three files of LSABC26), none shared beyond runs of five words (the three phrases of C03); largest share LSABC26, 44 of 44 locators; contents compared with the layout of LSABC26 (three files, six headed parts): independent.

**Research link:** Layers 9–13 are the stage "steps of a convex log volume" of the Gaussian model in LSABC26 (Sernau with Claude, 2026, proofs credited to Alpöge et al.), a machine-written Lean development of abc. This rests on the source files read; the README names no refereed paper.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) LatticeSystemsAtAPlaceAndIntegralStructures has companion definitions of lattice systems at a place, balls, windows, rays and limit rays, so "it has no companion definitions" is false and 10.2 is statable

   An implementer reads, in Conventions (Formal statements, line 46), in the supplier contracts (line 571) and twice in the module docstring of `Suggested.lean` (lines 44–45 and 62–65), that the supplier has nothing to restate, and so takes `ConvexLogVolumeFunction.Realisation.windowOf`, `IsRayOf` and `IsLimitRayOf` for the only formal versions of these notions and the absence of 10.2 for forced. Neither holds at the supplier's current head. Its package on the board, at the head its review names (0b91d7a), has `packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean` with `CalculusData.IsLatticeSystemAtPlace` (the axioms (A1)–(A5), over a `CalculusData` with a base object `o` and maps `π : ℤ → …`), `CalculusData.IsBallFamily`, `CalculusData.window`, `CalculusData.condCount`, `CalculusData.shiftDepth`, `CalculusData.IsDepthRay` and `CalculusData.IsLimitRayOf`, and its README names them at its Conventions and §§1.1, 2.1, 2.2, 3.1 and 3.3. Its headline theorems (`CalculusData.IsLatticeSystemAtPlace.exists_isLimitRayOf`, `…tendsto_condCount_div`) take the hypothesis `P.IsLatticeSystemAtPlace o π`; the bridge from a realisation to that hypothesis is exactly 10.2, which the Summary's second sentence announces and which the companion file omits "because their owner has no companion definitions".

   I compared the bodies. With π^s = Φ(−s, 1), `windowOf B s n X` is the supplier's `window π B s n X` (the same `relImage 1 (relPreimage (B 0) 1 (π(−s) X)) (B n)`), `IsRayOf` is `IsDepthRay` written out over `shiftDepth`, and `IsLimitRayOf` is the supplier's with the same net over ℕ × ℕ; so nothing stated here becomes false, and the repair is local.

   The smallest change: (i) replace the three sentences by what is true, that the supplier's `CalculusData.IsLatticeSystemAtPlace`, `CalculusData.window`, `CalculusData.IsDepthRay` and `CalculusData.IsLimitRayOf` exist and that `windowOf`, `IsRayOf` and `IsLimitRayOf` are their specialisations to π^s = Φ(−s, 1) and to a family of balls of one arity; (ii) restate `CalculusData.IsLatticeSystemAtPlace` with its body, as the file already does for `CalculusData.IsStrict` and `CalculusData.IsBox`, and state 10.2 for every realisation `R`: `R.C.IsLatticeSystemAtPlace (R.U (A.zeroLabel 0)) (fun s ι _ X => R.Φ (Multiplicative.ofAdd (-(s : ℝ)), 1) ι X)`, named at 10.2. I checked this statement against the route of 10.2 on the fields of the structure: strictness and (A1) are `isStrict` and `isComplete`; (A3) is `isExactMap`, `map_one` and `map_mul` at (−s, 1)·(−s′, 1) = (−s − s′, 1); (A4) is `map_U` at c = −1 with `one_mem_homSet_of_le`; (A5) is the value formula with κ empty and (C1), which gives −s·#ι. It is not one tactic from the structure ((A5) needs 10.1(a)), so it is not padding. If 10.2 is deliberately left to the README, say that, and drop the false reason.

**Summary.** Possibly out of scope: every headline rests only on LSABC26, an unrefereed machine-written Lean repository that no maintainers' decision names. The mathematics of all 15 sections was recomputed and holds, every Check gives the printed numbers, all 44 source locators and all 81 supplier citations resolve, and the restated definitions agree with their owners' files. One finding (P2): the text says three times that LatticeSystemsAtAPlaceAndIntegralStructures has no companion definitions, which is false at that roadmap's current head, and the reason given for not stating 10.2 falls with it. Three small corrections and two format notes, none blocking.

Source independence: 16 passages compared with 1 source (three files of LSABC26), none shared beyond runs of five words (the three phrases of C03); largest share LSABC26, 44 of 44 locators; contents compared with the layout of LSABC26 (three files, six headed parts): independent.

Research link: Layers 9–13 are the stage "steps of a convex log volume" of the Gaussian model in LSABC26 (Sernau with Claude, 2026, proofs credited to Alpöge et al.), a machine-written Lean development of abc. This rests on the source files read; the README names no refereed paper.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: number theory (lattices and log volumes), mathematics. All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026; three files read), no refereed source found in the README or the manifest. Maintainers' decision 1 names two other repositories and is not stretched to this one. No cited author or owner matches the pull request's author.

## C01 — The Check of 13.1 says that (d) "does not follow from 12.2 by reading depths alone", while the route of (d) and Conventions derive it from 12.2

The Check "Why (d) is read through the module of rays" (line 402) reads as if 12.2 were not enough for 13.1(d); Conventions (line 47) and the module docstring say "13.1(d) follows from the depthwise inclusions of 12.2", and the route does exactly that. What is true: the meet of Rays(P) lies below the depthwise meet and the join above the depthwise join (LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c)), so 12.2 gives (d) with the order depth by depth, and (d) does not give 12.2 back: (d) is the weaker statement. Would write that sentence in the Check.

## C02 — Conventions lists `Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum` as definitions "of LogVolumesOfLabelledMatricesAndTheirModels"; they are those of EntropyProfilesAndGaussianModels, which the README never names

A reader who looks for the originals in the base roadmap finds restatements there too. The docstrings of `Suggested.lean` give the owner correctly ("EntropyProfilesAndGaussianModels 1.1 … Restated with its body"), and I compared the six bodies with `TauCetiRoadmap/EntropyProfilesAndGaussianModels/Suggested.lean` at its open head: identical. In the Formal statements paragraph (line 48), say "those it restates from EntropyProfilesAndGaussianModels" for these six, as the same sentence already does for the two DimensionModules roadmaps and RealisationOfMatrixRankFunctionals.

## C03 — Three phrases are the source's own titles or turns of phrase

The heading of 11.1, "Lattices along a segment", is the bold title of the docstring of sup_inf_sup_le_of_mem_segment (LSABC26, Realization.lean; the worker's text of that file, line 198), four words of four. The title of Layer 9 and of the second headline, "Convex values force inclusions", is the bold title of sup_inf_sup_le_of_convexOn with one word exchanged (Convexity.lean, line 61 of its text). The Summary's "A step plays the event {X + β ≥ 0} of a Gaussian variable X, and its dimension the probability of that event" follows the docstring of step and the comment before one_le_dim_step_add_dim_step (Steps.lean, lines 200 and 238 of its text) with the unusual verb kept. None is a copied sentence and the statements themselves are the roadmap's own; would reword the three, for instance "Inclusions along a segment in one frame", "Inclusions from convexity of values", "The step of (x, β) stands for the event {X + β ≥ 0}, and its dimension for the probability".

## N01 — The needs lines and Dependencies paragraphs cite supplier sections as "DimensionModulesAndDefinableSubspaces 3.1", without the section sign; each id carries its roadmap's name, so no edge is lost, and the form elsewhere in the README is `§3.1`.

## N02 — The routes of 10.1, 11.2 and 12.3 cite a supplier as "§2.1(b) there" where "there" is fixed two sentences earlier; the full name once per bullet would save the reader the search.

## Verified sound

**Counts.** 51 declarations read (39 definitions and structures, 12 theorems); 15 targets read (9.1–13.4) with their 40 lettered clauses; 44 source locators verified in three files; 39 Checks recomputed; 81 supplier citations checked in 5 roadmaps; 22 Mathlib names checked at the pin.

**Where the suppliers were read.** LogVolumesOfLabelledMatricesAndTheirModels and LatticeSystemsAtAPlaceAndIntegralStructures are neither on main nor open roadmap pull requests; I read their board packages at the heads their reviews on the board name (cbebd24 and 0b91d7a). DimensionModulesAndDefinableSubspaces and its Part II at their package commits on the board (f006b90, d27abb8). ContinuousRankLatticesAndFiltrationsPartIII, EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals at their open heads.

**Dependency check** (the command of the brief): `depcheck: 55 roadmaps, 192 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. **Sections check**: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The two roadmaps later in the merge order that the README names (GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModelsPartII) stand under "Neighbours, with no statement taken from them", and no needs line cites them.

**Supplier additions.** None (`additions.json` is empty); no gap token and no "must provide" in the README.

**Changes of the pull request.** Five files, all in `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/` (README.md, Suggested.lean, additions.json, metadata.toml, the package report).

**Policy.** No `set_option`, no `lemma`, no sorried data, no `#eval`, no pull-request number or process word in the README or the docstrings, no machine path; every section has a source line or says the statement is this roadmap's; 653 lines; seven Mathlib module imports, no Tau Ceti import.

### Declarations of Suggested.lean

I ran no Lean (none is allowed in this pass). I read every signature in the file and the elaborated types the worker produced for the 51 declarations; every theorem carries its binders in its own signature, and the two `variable` lines in scope (`{O} [CommRing O] {A} {τ}` and `{f}`) are mentioned by every declaration under them.

| declarations | context | compared with | result |
|---|---|---|---|
| `Alphabet`, `Alphabet.Space`, `IsRenamingOn`, `zeroPath`, `pathDilation`, `pathSum` | none | EntropyProfilesAndGaussianModels companion file, open head | bodies identical |
| `pathTransport`, `copyPath`, `Splitting`, `coeffPath`, `IsCoeffPath`, `pathScale`, `IsUnitPair`, `rotatePath`, `symmetries`, `PathLabel`, its `PartialOrder`, `frameLabel`, `ConvexLogVolumeFunction` | `{A}` for the two under `Alphabet.Splitting` | base companion file at cbebd24 | bodies identical, line for line |
| `IsLabelIncreasing` | none | RealisationOfMatrixRankFunctionals companion file, open head | identical |
| `LogVolumeFunction`, `CalculusData.IsExactMap` | none | DimensionModulesAndDefinableSubspacesPartII companion file | identical |
| `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsBox` | none | DimensionModulesAndDefinableSubspaces companion file | identical |
| `IsPositiveValuation` | none | ContinuousRankLatticesAndFiltrationsPartIII companion file | identical |
| `Alphabet.zeroLabel` | none | README Conventions | path is `pathTransport (refl) (coeffPath 0)`: level ⊥ for t ≤ 0 (all coordinates compared) and ⊤ for t > 0 (none), which is `zeroPath`; shift β |
| `pairVol`, `HasOrderAtLeast`, `IsHomogeneous` | `{O} [CommRing O] {A} {τ}` | base §§6.3, 6.4 | matrices (1 1), (a 1), (1) and labels as there; (H) for surjective v and c > 0 |
| `Realisation` | same | base `ConvexLogVolumeFunction.exists_realisation` | nine clauses, one for one; the fields C, U, Φ are its three existentials |
| `depthBall`, `windowOf`, `IsRayOf`, `IsLimitRayOf` | `{f}` | supplier `CalculusData.window`, `IsDepthRay`, `IsLimitRayOf` | agree with π^s = Φ(−s, 1) (R01) |
| `labelWindow`, `IsWindowLimit` | `{f}` | 11.2, 12.1 | (o ⊓ U p) ⊔ B_n; limit over `NNReal` along `atTop`, depth by depth |
| 12 theorems | as stated in each | README sections named in the docstrings | table below |

**Padding probe, by reading.** None of the 12 theorems restates a definition, mirrors a Check or treats a boundary case; none closes by a field of `Realisation` or one library lemma (the nearest, the first clause of `value_eq_mul_and_tendsto_pairVol`, needs 12.3 and the supplier's identity of rays). **Headlines.** The four headline bullets of the Summary are all stated (9.2(a), (b); 10.4(a), (b); 11.1; 12.1(a), 12.2, 12.3, 13.2(a), (b); 13.3(c), 13.4(b)); 13.1(d) is named in the docstring as not stated, with a true reason (no carrier for the module of rays). 10.2 is R01.

### The mathematics pass

J₀ is the largest label sum of a basis of columns over a field; Δ_ℓ the largest label sum minus ord_ℓ of the minor over ℤ. "Diag" is the model L = ℝ², u(a) = (a, −a), val the sum.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.1 | Diag, p = −1, q = 1, r = 0; L = ℝ, u = abs | (0, 1) ⊓ (1, 0) = (0, 0) = u(0); abs: 1 ⊓ 1 = 1 ≠ 0 with val∘u not concave | holds; control fails as printed | none |
| 9.1 route | general θ | val X + val Y ≤ val u(r) + val(u(p) ⊔ u(q)) ≤ val u(r) + val(X ⊔ Y) | modular law gives val(X ⊓ Y) ≤ val u(r) | none |
| 9.2(a), `join_inclusion_of_convexOn` | Diag, b = 2, p = −1, q = 1, r = 0; abs at b = 0 | (2, 1) ⊓ (2, −1) = (2, −1) ≤ (2, 0), strict; abs: left 1, right 0 | holds; affinity control fails as printed | none |
| 9.2(a) route | w(a) = u(b − r + a) ⊔ u(a) | F at (b − r, 0, b − r, 0) + (a, a, a, a) is val w(a); base §6.2(b) with γ = h(a) | val∘w affine; 9.1 applies; left side above the claimed meet | none |
| 9.2(b), `meet_inclusion_of_concaveOn` | Diag, same points | (0, −2) ≤ (−1, −2) ⊔ (1, −2) = (1, −2), strict | holds | none |
| 10.1(a) | κ = ∅; clause on Φ at X, o^ι | [v ∣ 1] a renumbered identity, value Σγ_j; val ΦX − #ι·c = val X − 0 | holds | none |
| 10.1(b), (e) | J₀, Δ_ℓ at (1 1) | both minors 1, pair = max(β, r); d(U(x, β), U(zero, β)) = 2β − 2β = 0 | holds | none |
| 10.1 Check Δ_ℓ | a ≠ 0 | minors a and 1 with labels 0, −e: max(−ord_ℓ a, −e) | as printed | none |
| 10.2 | (A3)–(A5); the opposite π | π¹o = U(zero, −1), value −1 ≤ 0; box value −s·#ι; opposite choice gives value 1, not below o | holds | none |
| 10.3(a)–(c) | Δ_ℓ, κ = ρ = 1, p = (zero, −1), q = (zero, −3) | left 2; rows (1 1 0), (1 0 1) with labels 0, −1, −3: minors −1, 1, 1, sums −1, −3, −4, value −1; (−1 + 4) − (0 + 1) = 2 | holds | none |
| 10.3 Check J₀ | general v | −n(#ρ − rank v) + n·#ρ = n·rank v | holds | none |
| 10.3 Check Δ_ℓ and images | general v, d | both sides max over (R′, S) of Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S) | holds | none |
| 10.4(a), `hasOrderAtLeast_iff_mem_homSet` | Δ_2, a = 12, e = 2, 3, 3/2 | max(−2, −e) = −e iff e ≤ 2; I_(3/2) = I_2 = 4ℤ | holds both directions | none |
| 10.4(b), `exists_ideal_hasOrderAtLeast` | Δ_2: e = e′ = 1/2; e = −1, e′ = 1/2; J₀; zero ring | 2ℤ·2ℤ = 4ℤ ⊂ I_1 = 2ℤ; O·I_(1/2) ⊆ I_(−1/2) = O; I_e = 0 for e > 0; no f over the zero ring | holds | none |
| 11.1, `frame_inclusions_of_mem_segment` | J₀ in one frame; route (b) | min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r); val of the meet of four = Σβ_i − val(c·U[a_0] + ∏), concave | holds | none |
| 11.2(a) | path-free labels, β ≥ 0, −n ≤ β < 0, β < −n | max(min(β, 0), −n) = max(β, −n) − max(β, 0): 0, β, −n | holds | none |
| 11.2(c), (d) | J₀, a = (0, 0), a′ = (0, −1), c = (0, −2), n = 2 | windows o, B_1, B_2; B_1 not below B_2 off the segment; on it the two 11.1 steps give both bounds | holds; control as printed | none |
| 12.1(a), `exists_isWindowLimit` | (zero, −1/2), n = 1; β = −1/4 | win_1 has value −1/2, Λ_1 = B_1 value −1; −t/4 for t ≤ 4, −1 after | holds | none |
| 12.1(c) | (zero, β) at 0 | o for β ≥ 0, balls for β < 0: right continuous, not left | holds | none |
| 12.2, `IsWindowLimit.cone_inclusions` | s = 0, s′ = 1; a = (0, 1), b = (0, −1); s = s′ = 0 | trivial; o or balls according to s ≥ s′, between balls and o; excluded case: o not below B_1 | holds; hypothesis s + s′ > 0 in the signature | none |
| 12.3, `IsWindowLimit.isRayOf` | route | D_q win(y, γ) = win(y, γ + s) by the supplier's §2.1(f) with k = 0, m = s + n + l; tα + s ≤ tβ for t ≥ s/(β − α) | holds | none |
| 13.1(b) | (zero, β) | U(zero, tβ) ≥ o for β ≥ 0; ≤ B_n for t ≥ n/(−β) | ⊤ and ⊥ | C01 on its Check |
| 13.2(a), `value_eq_mul_and_tendsto_pairVol` | J₀; n = 0 | 1 + lim(max(tβ, −1) − max(tβ, 0)) = 1 or 0; S_0 = o of value 0 | holds | none |
| 13.2(b), `one_le_add_of_neg` | J₀; direct at depth 1 | [β ≥ 0] + [β ≤ 0] ≥ 1; 0 = val o ≤ val Λ_1(a) + val Λ_1(−a) + 1 | holds | none |
| 13.2(c), (d) | J₀, β ≥ 0, −n ≤ β < 0, β ≤ −n; β = 0 | 0 ≤ 0, −β ≤ n, n = n; 1 ≤ max(1, 0) and 1 > max(0, 0) without the shift | holds | none |
| 13.3(c), `tendsto_vol_sub_vol_of_isWindowLimit` | J₀, κ = ρ = 1, v = (1), q = (zero, γ), γ ≥ −1, p = (zero, −1) and (zero, 1) | p = (zero, −1): left max(−1, γ) − γ = 0, right γ − 0 − γ = 0; p = (zero, 1): both max(γ, 0) − γ | holds | none |
| 13.3 Check | D = B_2, n = 1 | counts on o ⊓ U(zero, −t) are 0 for t ≥ 2, cond(B_1; (1), B_2) = 1 | hypothesis needed, as printed | none |
| 13.4(a), (b), `cond_eq_mul_dim_of_isHomogeneous` | J₀, v = (1 1); Δ_ℓ, v = (ℓ); κ = ∅; ρ = ∅ | N(n) = n·rank v_T, dim 1 not 2; max(−1, −n) + n = n − 1 ≠ n; 0 = n·(−#ρ + #ρ); 0 = 0 | holds; (H) control as printed | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) and (c) (k − val on the order dual, k = 0) |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes | yes | (b): F convex with F(t·w) ≤ t·γ for all real t gives F(b + w) = F(b) + γ |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) and (c) (k − val on the order dual, k = 0) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a): symmetries fix zero and commute with dilations |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, their order, the three actions and (a) their commutation |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | yes | yes | (C1)–(C3); (b) no convex log volume over the zero ring |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders, (a) and (b) as used in 10.4 and 13.2(d) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | (a), (b): strict, complete, monotone U and the value formula |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ with (a) and (b); its companion statement has the clauses of the structure of 10.1 one for one |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity of the operations and of val; completeness |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔ and ⊓, (b) the empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation, (c) d a metric |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b): lax maps keep boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometries commuting with the operations, (c) the monoid |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | yes | yes | (A1)–(A5) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a), (b), (c) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | yes | yes | symmetries: exact, fix o, commute with π^s |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a): symmetries fix zero and commute with dilations |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, their order, the three actions and (a) their commutation |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c), (d): boxes, powers, direct sums |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometries commuting with the operations, (c) the monoid |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond and the chain rule (c) |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔ and ⊓, (b) the empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c), (d): boxes, powers, direct sums |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders, (a) and (b) as used in 10.4 and 13.2(d) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes | yes | (O), with local coefficients A_𝔭 |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | (a), (b): strict, complete, monotone U and the value formula |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ with (a) and (b); its companion statement has the clauses of the structure of 10.1 one for one |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P6), hom a submodule, (a) |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a), (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometries commuting with the operations, (c) the monoid |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P6), hom a submodule, (a) |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | (d), (e): points of the two operations |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c), (d): boxes, powers, direct sums |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation, (c) d a metric |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a)–(d), (f), (g) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, their order, the three actions and (a) their commutation |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | yes | yes | monotone nets over a nonempty directed preorder between the balls and B_0 |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity of the operations and of val; completeness |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation, (c) d a metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c), for a metric with the sorting inequality |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance has the sorting inequality of exponent 1 |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity of the operations and of val; completeness |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c), for a metric with the sorting inequality |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance has the sorting inequality of exponent 1 |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a)–(d), (f), (g) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | yes | yes | depth shifts, (a) continuity, (b), (c) |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c), for a metric with the sorting inequality |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance has the sorting inequality of exponent 1 |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a)–(d), (f), (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a), (b), (c): least and greatest rays, the order, val A_n = n·(rank A − #ι), least ray above and greatest ray below |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | yes | yes | symmetries act on rays by exact maps |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, their order, the three actions and (a) their commutation |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometries commuting with the operations, (c) the monoid |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a), (b), (c): least and greatest rays, the order, val A_n = n·(rank A − #ι), least ray above and greatest ray below |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders, (a) and (b) as used in 10.4 and 13.2(d) |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation, (c) d a metric |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b), under ⊥ with val ⊥ = 0; applied to dim on rays of arity one |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a), (b), (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a)–(d), (f), (g) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond and the chain rule (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a), (b), (c): least and greatest rays, the order, val A_n = n·(rank A − #ι), least ray above and greatest ray below |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity of the operations and of val; completeness |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | yes | yes | (b) |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b): lax maps keep boxes |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a), (b), (c) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §3.3 | yes | yes | limit rays |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a), (b), (c): least and greatest rays, the order, val A_n = n·(rank A − #ι), least ray above and greatest ray below |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | yes | yes | cond(A_m; t, B_m)/m → dim tA |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | yes | yes | (c): c·(g·x_ξ) = g·x_(cξ), with x_0 = zero of (a), gives c·zero = zero |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, their order, the three actions and (a) their commutation |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | yes | yes | (H), for surjective v and c > 0 |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (b): the image tA = tA + ⊥ |

**Ownership.** No roadmap on main or in an open roadmap pull request states realisations of a convex log volume, windows of labels, step lattices or the inclusions of Layer 9 (searched by object in READMEs and companion files); the fully qualified names of the 51 declarations occur in no other companion file I could read. LatticeSystemsAtAPlaceAndIntegralStructures (its scope, line 660 of its README at 0b91d7a) and the base (its Downstream consumers) both hand the lattice system of a convex log volume and the steps to this roadmap, so the owner is single. The steps of rays of GaussianModelsFromPlanarPricesPartII are defined for realisations of tag functionals, another carrier, as the README says. The board packages other than the four suppliers named above were not searched.

**Mathlib at the pin.** All of `ConvexOn`, `ConcaveOn`, `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub`, `neg_convexOn_iff` (`Analysis/Convex/Function.lean`), `segment`, `OrderDual`, `NNReal` (`Basic/NNReal/Defs.lean` at this pin), `Filter.atTop`, `Filter.Tendsto.eventually_ge_atTop`, `Filter.Tendsto.const_mul_atTop`, `le_of_tendsto_of_tendsto`, `le_of_tendsto_of_tendsto'`, `tendsto_nhds_unique`, `tendsto_pi_nhds`, `Matrix.fromCols`, `Matrix.fromRows`, `AffineMap`, `Multiplicative`, `Ideal` are declared in the files the contract names. The pinned Tau Ceti has no `IsPositiveValuation`, calculus, lattice system at a place or log volume (searched by object), as the contract says.

**Sources.** The 3 declarations of Convexity.lean, 17 of Realization.lean and 24 of Steps.lean that the source lines name are declared in those files at commit 6b1a33c, and each "this roadmap's" clause I tested is right: the source's 9.2 is for val∘u linear, its smul_mem_hom is one direction for e ∈ ℕ, its val_lattice_sup_ball is for integers, its stepLattice_add_mem_uIcc is for a + b, its step lattices are a chosen limit and not a greatest lower bound, and its three statements of 13.4 are for a homogeneous convex log volume with tail bounds. The arrangement is not the source's: Layer 10 joins the first part of Realization.lean with its last declaration, Layer 11 joins its middle part with the first declarations of Steps.lean, and the order 9, 10 → 11 → 12 → 13 is forced by the needs lines of 11.1, 12.1 and 13.1.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean command is allowed in this pass; I relied on reading the file and on the elaborated types supplied with the job.
- The two source files named among the consumers (Model/OfLogVolume.lean and Adelic/Lattices/StepLattice.lean) are not among the texts held; the head of Steps.lean says both read it, which supports the Downstream consumers paragraph and nothing more.
- The suppliers LogVolumesOfLabelledMatricesAndTheirModels and LatticeSystemsAtAPlaceAndIntegralStructures are under repair on the board (one finding each, on a Check of 2.2 and on §6.5, neither cited here); a later head may renumber, and the citations were checked at the heads named above only.
- Whether a convex log volume with path-dependent values exists: the README says that every explicit example ignores paths, so every Check has steps ⊤ or ⊥ only, and no statement of Layers 12 and 13 is tested here on a step of dimension strictly between 0 and 1.

## Source issues

- none

## For the human reviewers

- **Scope.** All headlines and central notions rest on LSABC26 alone (GitHub lsernau/abc-lean, commit 6b1a33c, 2026, machine-written, unrefereed); the manifest and the README list no other source. Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude, of which LSABC26 calls itself a rewriting.
- **Licence.** `IsPositiveValuation.join_inclusion_of_convexOn` and `meet_inclusion_of_concaveOn` have the binder letters, the `Fin 4 → E` encoding and the conclusion of sup_inf_sup_le_of_convexOn and inf_le_inf_sup_inf_of_concaveOn in src/New/Model/Gaussian/LogVolume/Convexity.lean of lsernau/abc-lean; the manifest records Apache-2.0.
- **Examples.** No statement of Layers 12 and 13 is exercised on a step other than ⊤ and ⊥ (README, Scope and ownership, last bullet).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a170729c8bbc6c6a5f47d3010d06b1490ffb419", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
