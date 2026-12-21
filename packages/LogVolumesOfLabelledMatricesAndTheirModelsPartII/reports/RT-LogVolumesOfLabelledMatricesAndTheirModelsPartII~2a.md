<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40800#issuecomment-7904088997 -->
Red team round 2 pass a (claude) of cec2bdd

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of labelled matrices). All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026, unrefereed; three files read). It is a rewriting of the Alpöge et al. release; 816 locally held files of that release name none of these notions, so decision 1 is not applied. No refereed source is cited. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 1 source (three files of LSABC26: Convexity.lean and Steps.lean in full, Realization.lean at its docstrings); none shared beyond formulas and two headings of three or four words (N02); largest share LSABC26, 44 of 44 locators; contents compared with the layout of LSABC26 (three files, with seven headed parts in two of them): independent. Pairs by number: Layer 9 ↔ Convexity.lean; Layer 10 ↔ the first part and the last declaration of Realization.lean; Layer 11 ↔ its part on one frame with the first five declarations of Steps.lean; Layer 12 ↔ the rest of the first part of Steps.lean; Layer 13 ↔ its last three parts. The order 9, 10 → 11 → 12 → 13 is forced by the needs lines of 11.1, 12.1 and 13.1.

**Research link:** Layers 9–13 are the stage "steps of a convex log volume" of the Gaussian model in LSABC26 (Sernau with Claude, 2026, proofs credited to Alpöge et al.), a Lean development towards abc-type statements. Rests on the source files read and the README's consumers; no published result is named.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests only on LSABC26, an unrefereed machine-written Lean repository that no maintainers' decision names. This is the second round. The one finding of round 1 is repaired, and the repair introduced no error: the restated predicate of lattice systems at a place is the supplier's, body for body, and the new statement of 10.2 is true on the fields of the structure. The full pass was run again at the suppliers' current heads: all 15 sections and 53 declarations were read and recomputed, and no stated result, Check, route or docstring was found false. Accepted; two small corrections and two format notes, none blocking.

Source independence: 18 passages compared with 1 source (three files of LSABC26: Convexity.lean and Steps.lean in full, Realization.lean at its docstrings); none shared beyond formulas and two headings of three or four words (N02); largest share LSABC26, 44 of 44 locators; contents compared with the layout of LSABC26 (three files, with seven headed parts in two of them): independent. Pairs by number: Layer 9 ↔ Convexity.lean; Layer 10 ↔ the first part and the last declaration of Realization.lean; Layer 11 ↔ its part on one frame with the first five declarations of Steps.lean; Layer 12 ↔ the rest of the first part of Steps.lean; Layer 13 ↔ its last three parts. The order 9, 10 → 11 → 12 → 13 is forced by the needs lines of 11.1, 12.1 and 13.1.

Research link: Layers 9–13 are the stage "steps of a convex log volume" of the Gaussian model in LSABC26 (Sernau with Claude, 2026, proofs credited to Alpöge et al.), a Lean development towards abc-type statements. Rests on the source files read and the README's consumers; no published result is named.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of labelled matrices). All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026, unrefereed; three files read). It is a rewriting of the Alpöge et al. release; 816 locally held files of that release name none of these notions, so decision 1 is not applied. No refereed source is cited. No cited author matches the pull request's author.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| Pass a, F01 (P2): "it has no companion definitions" was false and 10.2 was statable | repaired | Conventions, Formal statements (line 46), now reads "LatticeSystemsAtAPlaceAndIntegralStructures has companion definitions of lattice systems at a place (§1.1), of families of balls, of windows (§2.1), of depth shifts and rays (§3.1) and of limit rays (§3.3) … Its predicate of lattice systems at a place is restated with identical body (`CalculusData.IsLatticeSystemAtPlace`), and 10.2 is stated with it for every realisation". The contract (line 572) and the module docstring say the same. I compared the restated structure with the supplier's companion file at its current head (fac1e11): its parent and its six fields agree token for token. `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace` is stated (lines 494–498 of the Lean file) and named at 10.2 (line 155). No sentence saying that the supplier lacks definitions remains. |
| Pass a C01 = pass b C04: the Check of 13.1 on (d) | repaired | "*(d) is weaker than 12.2.*" (line 402); the example agrees with the supplier's Check of 4.1 (depthwise join of value −1, join of rays of value 0). |
| Pass a C02 = pass b C02: six definitions given to the wrong owner | repaired | line 48: "those that LogVolumesOfLabelledMatricesAndTheirModels restates from EntropyProfilesAndGaussianModels (`Alphabet`, … `Alphabet.pathSum`)"; the six bodies equal those of the companion file of EntropyProfilesAndGaussianModels at its open head. |
| Pass a C03: three phrases of the source | repaired | Layer 9 is "Inclusions from convexity of values in a metric lattice", 11.1 "Inclusions along a segment in one frame", and the Summary says "stands for the event … and its dimension for the probability". See N02 for one heading of the same kind that remains. |
| Pass b C01: locators of the standing data | repaired | line 28 gives the Conventions, §1.3, §3.1 and §3.4 of the base; each holds what is said at the base's head 89bcffc. |
| Pass b C03: three missing needs | repaired | 10.1 lists DimensionModulesAndDefinableSubspaces 3.2 (line 138), 12.1 lists LogVolumesOfLabelledMatricesAndTheirModels 4.1 (line 318), and the Dependencies of Layer 10 name LatticeSystemsAtAPlaceAndIntegralStructures 1.2 as used by the Checks (line 227). |
| Pass a N01: the section sign in needs lines | not changed, with a reason that holds | every id on a needs line and in a Dependencies paragraph carries its roadmap's full name, so no id can be read as this roadmap's; the dependency check below counts 197 edges and no problem. |
| Pass a N02, pass b N01, N02 | repaired | the routes name the roadmap at each "§"; in 10.2 the letter φ is an integer only; no line of the Lean file exceeds 100 characters. |

**New errors from the repair: none found.** The new theorem was checked field by field (table of the mathematics pass, rows on 10.2). The new sentence "to which they are equal once unfolded" is N01.

## C01 — The source line of 10.1 gives convexOn_val_mapSup for clause (c) without saying that independent frames are this roadmap's

A reader who opens the source for 10.1(c) finds a narrower statement and cannot tell which part is supported. In Realization.lean, convexOn_val_mapSup (LSABC26 line 190 of that file's text) fixes one renaming g for all coordinates and takes the points of the two boxes from four points through maps κ → Fin 4 and ρ → Fin 4; clause (c) has a family (g_i), (h_j) of renamings and independent points. The clause itself is sound: its route derives it from (C3), which is stated for families of renamings. The base roadmap says the difference at its §8.2 ("which the source states for one g and for points chosen among four"). Would add the same words to the closing clause of the source line of 10.1, next to "realisations as triples, the distance formula and (e) are this roadmap's".

## C02 — 13.1 and 13.2 use frames, and 9.1 a model of 9.2, that their needs lines and Dependencies do not name

13.1(d) and 13.2(b) are stated with frame_g, and the route of 13.2(b) uses frame_g(0, 0) = (zero, 0) to read step(frame_g(0)) as step(0); these are LogVolumesOfLabelledMatricesAndTheirModels §4.2(a), which the needs lines of 13.1 (line 397) and 13.2 (line 424) do not list (they reach it only through 12.2). The Check "Equality in a diagonal model" of 9.1 uses the model of the Checks of 9.2, a later section, and the Dependencies of Layer 9 do not say so, as those of Layer 11 do for the same model. Would add `LogVolumesOfLabelledMatricesAndTheirModels 4.2` to the two needs lines and to the Dependencies of Layer 13, and a sentence "The Checks of 9.1 also use the diagonal model of 9.2" to those of Layer 9.

## N01 — "Equal once unfolded" (Conventions, line 46; the contract, line 572; the docstring of `windowOf`) needs one identity of casts besides unfolding: the supplier's window applies π at −(s : ℤ), which here is Φ at −((−s : ℤ) : ℝ), equal to Φ at (s : ℝ) by a rewriting and not by definition. "Equal after unfolding and −((−s : ℤ) : ℝ) = s" would tell an implementer what the bridge costs.

## N02 — The title of Layer 11 opens with "Lattices of one frame", the heading of the second part of Realization.lean in the source ("The lattices of one frame", LSABC26 line 176 of that file's text), and 13.2 "Dimensions of steps" is the heading of a part of Steps.lean (line 236). Both are short noun phrases that the mathematics nearly forces; they are of the kind reworded after round 1, so they are listed for the same treatment if the author wishes.

## Verified sound

**Counts.** 53 declarations read (40 definitions, structures and the instance; 13 theorems); 15 targets read (9.1–13.4) with their 40 lettered clauses; 44 source locators verified in three files; 39 Checks recomputed; 83 supplier citations checked in 5 roadmaps at their current heads; 22 Mathlib names checked at the pin.

**Where the suppliers were read.** None of the five is on main. LogVolumesOfLabelledMatricesAndTheirModels at its package head 89bcffc, LatticeSystemsAtAPlaceAndIntegralStructures at fac1e11, DimensionModulesAndDefinableSubspacesPartII at e672151 and DimensionModulesAndDefinableSubspaces at 158184a (board packages; three of the four heads are later than those read in round 1). ContinuousRankLatticesAndFiltrationsPartIII, EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals at their open heads. Every cited section exists at these heads under the cited number.

**Dependency check** (the command of the brief):

    depcheck: 56 roadmaps, 197 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. **Sections check:**

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The roadmaps later in the merge order that the README names (GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModelsPartII) stand under "Neighbours, with no statement taken from them"; I opened both at their heads and they define what the README says (steps St(γ, c, b) of rays at §1.1, steps (F x)_a in the Conventions).

**Supplier additions.** None (`additions.json` is `{"additions": []}`); no gap token and no "must provide" in the README.

**Changes of the pull request.** Six files, all in `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/` (README.md, Suggested.lean, additions.json, metadata.toml and two reports).

**Policy.** No `set_option`, no `lemma`, no sorried data, no `#eval`, no pull-request number or process word in the README or the docstrings, no machine path, no HTML comment; every section has a source line or says which part is this roadmap's; 696 lines, none over 100 characters; seven Mathlib module imports, no Tau Ceti import.

**Restated definitions.** I compared, block by block and mechanically (docstrings removed), every restated declaration with its owner's companion file at the heads above: `Alphabet`, `Alphabet.Space`, `IsRenamingOn`, `zeroPath`, `pathDilation`, `pathSum` (EntropyProfilesAndGaussianModels and the base); `pathTransport`, `copyPath`, `Splitting`, `coeffPath`, `IsCoeffPath`, `pathScale`, `IsUnitPair`, `rotatePath`, `symmetries`, `PathLabel` and its order, `frameLabel`, `ConvexLogVolumeFunction` (the base); `IsLabelIncreasing`, `LogVolumeFunction`, `CalculusData.IsExactMap` (DimensionModulesAndDefinableSubspacesPartII); `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsBox` (DimensionModulesAndDefinableSubspaces); `IsPositiveValuation` (ContinuousRankLatticesAndFiltrationsPartIII); `CalculusData.IsLatticeSystemAtPlace` (LatticeSystemsAtAPlaceAndIntegralStructures). All identical. The base's companion file has no pair value, order or (H), as the README says; the nine clauses of `Realisation` are those of its `ConvexLogVolumeFunction.exists_realisation`, one for one.

### Declarations of Suggested.lean

No Lean was run (none is allowed in this pass). I read every signature and the elaborated types supplied with the job; no declaration lost a binder, and every theorem carries its hypotheses in its own signature.

| declarations | context | compared with | values and result |
|---|---|---|---|
| 31 restated definitions | none, or `{A}` | owners' files (above) | identical bodies |
| `Alphabet.zeroLabel` | none | Conventions | path `pathTransport refl (coeffPath 0)`: level ⊥ for t ≤ 0 (all coordinates compared), ⊤ for t > 0 (none); equals `zeroPath`; shift β |
| `pairVol`, `HasOrderAtLeast`, `IsHomogeneous` | `{O} [CommRing O] {A} {τ}` | base §§6.3, 6.4 | rows (1 1), (a 1), (1); labels (p, (zero, r)), ((zero, 0), (zero, −e)); (H) for surjective v, c > 0, with `pathScale c` = t ↦ x(t/c), which sends x_ξ to x_(cξ) |
| `Realisation` | same | base `exists_realisation` | clauses agree one for one |
| `depthBall`, `windowOf`, `IsRayOf`, `IsLimitRayOf` | `{f}` | supplier `window`, `IsDepthRay`, `IsLimitRayOf` | same bodies at π(−s) = Φ(s, 1) and B n; one cast identity (N01) |
| `labelWindow`, `IsWindowLimit` | `{f}` | 11.2, 12.1 | (o ⊓ U p) ⊔ B_n; at t = 0 the label is frame_g(0, 0) = (zero, 0), window o |
| 13 theorems | as written in each | README sections | the mathematics table |

**Padding probe, by reading.** None of the 13 theorems restates a definition, mirrors a Check or treats a boundary case. The nearest to a one-step statement, `isLatticeSystemAtPlace`, needs for (A5) the value formula at the empty arity, (V1) in both directions and (C1). **Headlines.** The four headline bullets of the Summary are stated: 9.2(a), (b); 10.2, 10.4(a), (b); 11.1; 12.1(a), 12.2, 12.3, 13.2(a), (b); 13.3(c), 13.4(b). 13.1(d) is named in the module docstring as not formalised, with a true reason: the supplier states the module of rays in existence form only.

### The mathematics pass

J₀ is the largest label sum of a basis of columns over a field; Δ_ℓ the largest label sum minus ord_ℓ of the minor over ℤ. "Diag" is L = ℝ², u(a) = (a, −a), val the sum.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.1 | Diag, p = −1, q = 1, r = 0; L = ℝ, u = abs | (0, 1) ⊓ (1, 0) = (0, 0) = u(0); abs: 1 ⊓ 1 = 1 ≠ 0 | holds; concavity control fails as printed | none |
| 9.1 route | r = θp + θ′q | val X + val Y ≤ θ·val u(p) + θ′·val u(q) + G(p, q) ≤ val u(r) + val(X ⊔ Y) | val(X ⊓ Y) ≤ val u(r), then equality by strict monotonicity | none |
| 9.2(a), `join_inclusion_of_convexOn` | Diag, b = 2, p = −1, q = 1, r = 0; abs at b = 0; affine h = h₀ + k | (2, 1) ⊓ (2, −1) = (2, −1) ≤ (2, 0); abs: left 1, right 0; val − k keeps the modular law (both sides lose 2k) and the convexity | holds; affinity control fails as printed | none |
| 9.2(a) route | w(a) = u(b − r + a) ⊔ u(a) | F at (b − r, 0, b − r, 0) + (a, a, a, a) = val w(a); base §6.2(b) with γ = h(a) gives val w(a) = val w(0) + h(a); w(p) ⊔ w(r) ≥ u(b) ⊔ u(p) | 9.1 applies to w | none |
| 9.2(b), `meet_inclusion_of_concaveOn` | Diag, same points | (0, −2) ≤ (−1, −2) ⊔ (1, −2) = (1, −2) | holds, strict | none |
| 10.1(a) | κ = ∅; Φ at X against o^ι | relImage of the empty matrix is Y (0 ∈ hom, strictness); f([v ∣ 1], q) = f(1_ρ, q) = Σγ_j; val ΦX − #ι·c = val X − 0 | holds | none |
| 10.1(b), (e) | β ≤ γ on one path; J₀, Δ_ℓ at (1 1) | 2γ − β − γ = γ − β; both minors 1, pair = max(β, r); d = 2β − 2β = 0 | holds | none |
| 10.1 Check on Φ | Φ(1, 1)o; opposite sign | val U(zero, 1) = 1 = 0 + 1; with β − c the value is −1 ≠ 1 | direction pinned | none |
| 10.2, `isLatticeSystemAtPlace` | (A3) at s = 0 and at (1, −1); (A4); (A5) at s = 2, #ι = 3, at ι = ∅ and at s = 0 | π⁰ = Φ(ofAdd(−0), 1) = Φ(1) = id; π¹π⁻¹ = Φ(1); π¹o = U(zero, −1) ≤ U(zero, 0) by `map_U` at c = −1 and the order of labels; box value 3·(−2) = −6 = −(2·3); 0 = −(s·0); 0 = −(0·#ι) | holds as typed | none |
| 10.2, wrong π | π^s = Φ(s, 1) | π¹o = U(zero, 1), value 1 > 0 = val o, so not below o by (P5) | excluded by (A4) | none |
| 10.2 Check, values | U(zero, β), −1 ≤ β ≤ 0; supplier §1.2 | value β between −1 and 0; a discrete valuation ring gives values in (1/d)ℤ | as printed | none |
| 10.3(b) | module picture | len X/(X ∩ E ∩ v⁻¹D) − len X/(X ∩ E) = len (X ∩ E)/(X ∩ E ∩ v⁻¹D) | agrees with the supplier's §2.2(c) at p = 1 | none |
| 10.3(a)–(c) | Δ_ℓ, κ = ρ = 1, p = (zero, −1), q = (zero, −3) | left −1 + 3 = 2; rows (1 1 0), (1 0 1), labels 0, −1, −3: minors −1, 1, 1 with sums −1, −3, −4, value −1; (−1 + 4) − (0 + 1) = 2 | holds | none |
| 10.3 Checks | J₀ general v; Δ_ℓ and images | −n(#ρ − rank v) + n·#ρ = n·rank v; both sides max over (R′, S) of Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S) (a maximal minor of [v ∣ diag] is ± det v_(R′,S)·∏_(j∉R′) ℓ^(d_j)) | hold | none |
| 10.4(a), `hasOrderAtLeast_iff_mem_homSet` | Δ_2, a = 12, e = 2, 3, 3/2; a = 0; a unit | max(−2, −e) = −e iff e ≤ 2; (0 1) gives −e; unit gives 0 > −e for e > 0 | holds both directions | none |
| 10.4(b), `exists_ideal_hasOrderAtLeast` | Δ_2: e = e′ = 1/2; e = −5, e′ = 6; J₀; zero ring | 2ℤ·2ℤ = 4ℤ ⊂ I_1 = 2ℤ; ℤ·64ℤ ⊆ I_1 = 2ℤ; I_e = 0 for e > 0; no f | holds for all real e, e′ | none |
| 11.1, `frame_inclusions_of_mem_segment` | J₀ in one frame; route (b); b = r | min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r); val of the meet of four = Σβ_i − val(c·U[a_0] + ∏), concave; at b = r both sides U[r] | holds | none |
| 11.2(a) | β ≥ 0; −n ≤ β < 0; β < −n | max(min(β, 0), −n) = max(β, −n) − max(β, 0): 0, β, −n | holds | none |
| 11.2(c), (d) | J₀, a = (0, 0), a′ = (0, −1), c = (0, −2), n = 2; s ≤ t | windows o, B_1, B_2, and B_2 not above B_1; win(0) ⊓ win(t·p) ≤ win(s·p) | holds; control as printed | none |
| 12.1(a), `exists_isWindowLimit` | (zero, −1/2), n = 1; β = −1/4; a = 0 | win_1 of value −1/2, Λ_1 = B_1 of value −1; −t/4 for t ≤ 4, then −1; all windows o | holds | none |
| 12.1(b), (c) | c = 2, t = 3; c = 0; (zero, β) at 0 | 3·(2·p) = 6·p; at c = 0 the windows are o, and Λ(0) = o ≠ Λ(zero, −1); o for β ≥ 0, balls for β < 0 | holds for c > 0; right continuous only | none |
| 12.2, `IsWindowLimit.cone_inclusions` | s = 0, s′ = 1; a = (0, 1), b = (0, −1); s = s′ = 0 | Sc = Sb; o or balls as s ≥ s′ or not; excluded case o not below B_1 | holds; 0 < s + s′ is in the signature | none |
| 12.3, `IsWindowLimit.isRayOf` | module picture of the supplier's §2.1(f) at k = 0, m = s + n + l | o ∩ (π^(−s)(o ∩ U) + π^(n+l)o) + π^n o = (o ∩ π^(−s)U) + π^n o; tα + s ≤ tβ for t ≥ s/(β − α) | holds | none |
| 13.1(b), (d) | (zero, β); the supplier's two lines | U(zero, tβ) ≥ o for β ≥ 0, ≤ B_n for t ≥ n/(−β); depthwise join of value −1 against 0 | ⊤ and ⊥; (d) weaker than 12.2 | none |
| 13.2(a), `value_eq_mul_and_tendsto_pairVol` | J₀; n = 0 | 1 + lim(max(tβ, −1) − max(tβ, 0)) = 1 or 0; S_0 = o of value 0 = 0·val S_1 | holds | none |
| 13.2(b), `one_le_add_of_neg` | J₀; directly at depth 1 | [β ≥ 0] + [β ≤ 0] ≥ 1; o ≤ Λ_1(a) ⊔ Λ_1(−a) and the meet ≥ B_1 give 0 ≤ val Λ_1(a) + val Λ_1(−a) + 1 | holds | none |
| 13.2(c), (d) | J₀, β ≥ 0, −n ≤ β < 0, β ≤ −n; β = 0 | 0 ≤ 0, −β ≤ n, n = n; 1 ≤ max(1, 0), and 1 > max(0, 0) without the shift | holds | none |
| 13.3(c), `tendsto_vol_sub_vol_of_isWindowLimit` | J₀, v = (0), p = (zero, 1), q = (zero, γ); Δ_ℓ, v = (ℓ), p = (zero, 0), q = (zero, −n); κ = ∅ | (t + γ) − t − γ = 0 = cond(o; (0), U(q)); max(−1, −n) − 0 + n = n − 1 = cond(o; (ℓ), B_n); Σγ − 0 − Σγ = 0 | holds | none |
| 13.3 Check | D = B_2, n = 1 | counts 0 for t ≥ 2, cond(B_1; (1), B_2) = 1 | hypothesis needed, as printed | none |
| 13.4(a), (b), `cond_eq_mul_dim_of_isHomogeneous` | J₀, v = (1 1); Δ_ℓ, v = (ℓ); n = 0; κ = ∅ | N(n) = n·rank v_T, dim 1 not 2; n − 1 ≠ n with limit ray o (window of B_1 at depth k ≥ 1 is B_0), cond 1 against 2·0; 0 = 0; 0 = n·(−#ρ + #ρ) | holds; (H) control as printed | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) comparable elements of equal value are equal; (c) k − val on the order dual |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes | yes | (b): convex F with F(t·w) ≤ t·γ for all real t has F(b + w) = F(b) + γ, on any real vector space |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) comparable elements of equal value are equal; (c) k − val on the order dual |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a): symmetries commute with dilations and fix zero; (b): they map coefficient paths to coefficient paths |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | yes | yes | (C1)–(C3); (b) none over the zero ring; Checks J₀ and Δ_ℓ |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders; (a) pair_f ≥ max, shift rule; (b) f((1), (zero, −e)) = −e, orders for e ≤ 0, monotone in e, units |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | (a), (b): strict, complete, monotone U, the value formula; its companion statement has the clauses of 10.1 |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ on ℝ × S by exact maps with (a) and (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) the two operations uniformly continuous, val 1-Lipschitz; completeness |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔ = 1A + B, ⊓ = A ∩ 1⁻¹B, modular; (b) one subspace of the empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (a) uniqueness, (c) boxes, powers, direct sums, (d) box over ι ⊔ κ |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a) tA + B ≤ B′ iff t ∈ hom(A, B′) and B ≤ B′; (b) 0A + B = B |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation on each arity; (c) d its rank distance, a metric |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b): lax maps commute with boxes and powers |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps; (a) lax, (b) isometries commuting with the operations, (c) a monoid |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1), and (c) equal values for the same columns, kernel and number of rows |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | yes | yes | (A1)–(A5); companion predicate with (A5) on every box |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) values, π^s B_φ = B_(s+φ), boxes; (b) every matrix maps B_φ(ι) into B_φ(κ); (c) absorption when B_φ(κ) ≤ T |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | yes | yes | symmetry: exact, fixes o, commutes with every π^s; no inverse is asked, so the monoid S maps to it |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a): symmetries commute with dilations and fix zero; (b): they map coefficient paths to coefficient paths |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (a) uniqueness, (c) boxes, powers, direct sums, (d) box over ι ⊔ κ |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps; (a) lax, (b) isometries commuting with the operations, (c) a monoid |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond in a strict calculus; (c) the chain rule, checked on p = 1 |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔ = 1A + B, ⊓ = A ∩ 1⁻¹B, modular; (b) one subspace of the empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (a) uniqueness, (c) boxes, powers, direct sums, (d) box over ι ⊔ κ |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders; (a) pair_f ≥ max, shift rule; (b) f((1), (zero, −e)) = −e, orders for e ≤ 0, monotone in e, units |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes | yes | (O): for a ∈ 𝔭^e, e ∈ ℕ, the image in A_𝔭 has order ≥ e for Δ_𝔭 |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | (a), (b): strict, complete, monotone U, the value formula; its companion statement has the clauses of 10.1 |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ on ℝ × S by exact maps with (a) and (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P6), hom a submodule, (a) B ≤ tA + B |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a) tA + B ≤ B′ iff t ∈ hom(A, B′) and B ≤ B′; (b) 0A + B = B |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps; (a) lax, (b) isometries commuting with the operations, (c) a monoid |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P6), hom a submodule, (a) B ≤ tA + B |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | (d), (e): points of the two operations |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (a) uniqueness, (c) boxes, powers, direct sums, (d) box over ι ⊔ κ |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation on each arity; (c) d its rank distance, a metric |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) for s + n ≤ m, (g) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 12.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | yes | yes | monotone families over a nonempty directed preorder between the balls and B_0 converge to the bound |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) the two operations uniformly continuous, val 1-Lipschitz; completeness |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation on each arity; (c) d its rank distance, a metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c): continuity of ⊔, ⊓ and the closed order, for a metric with the sorting inequality |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance satisfies the sorting inequality of exponent 1 |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a): every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β); convexity in the labels |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) the two operations uniformly continuous, val 1-Lipschitz; completeness |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c): continuity of ⊔, ⊓ and the closed order, for a metric with the sorting inequality |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance satisfies the sorting inequality of exponent 1 |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) for s + n ≤ m, (g) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | yes | yes | depth shifts, (a) continuity, (b) balls and o are rays, (c) val A_n = n·val A_1 |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c): continuity of ⊔, ⊓ and the closed order, for a metric with the sorting inequality |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e): the rank distance satisfies the sorting inequality of exponent 1 |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) for s + n ≤ m, (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a) ⊥, ⊤; (b) depthwise order, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) least ray above, greatest below, image as limit ray |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | yes | yes | a symmetry acts on Rays(P) by an exact map; monoid homomorphism |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps; (a) lax, (b) isometries commuting with the operations, (c) a monoid |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a) ⊥, ⊤; (b) depthwise order, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) least ray above, greatest below, image as limit ray |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values and orders; (a) pair_f ≥ max, shift rule; (b) f((1), (zero, −e)) = −e, orders for e ≤ 0, monotone in e, units |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) val a positive valuation on each arity; (c) d its rank distance, a metric |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b): val(a ⊔ b) ≤ val a + val b, with ⊥ and val ⊥ = 0 (dim on rays of arity one) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) values, π^s B_φ = B_(s+φ), boxes; (b) every matrix maps B_φ(ι) into B_φ(κ); (c) absorption when B_φ(κ) ≤ T |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) for s + n ≤ m, (g) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond in a strict calculus; (c) the chain rule, checked on p = 1 |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a) ⊥, ⊤; (b) depthwise order, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) least ray above, greatest below, image as limit ray |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) the two operations uniformly continuous, val 1-Lipschitz; completeness |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | yes | yes | (b): boxes depend continuously on their sides |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b): lax maps commute with boxes and powers |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) values, π^s B_φ = B_(s+φ), boxes; (b) every matrix maps B_φ(ι) into B_φ(κ); (c) absorption when B_φ(κ) ≤ T |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §3.3 | yes | yes | limit rays; (a) existence when every depth shift enlarges, or shrinks, the sequence |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | (a) ⊥, ⊤; (b) depthwise order, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) least ray above, greatest below, image as limit ray |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | yes | yes | cond(A_m; t, B_m(κ))/m → dim tA for a ray A |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | yes | yes | (c): c·(g·x_ξ) = g·x_(cξ), (cc′)·x = c·(c′·x), 0·x = zero; x_0 = zero by (a) |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, the order, the actions of S, of c ≥ 0 and raising; (a) they are monoid actions and commute |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | yes | yes | (H) for surjective v and c > 0; Checks: J₀ homogeneous, Δ_ℓ not |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (b): tA = tA + ⊥, where a least subspace exists (Rays(P) has one) |

**Ownership.** Searched by object in the roadmaps on main and at the heads of the open roadmap pull requests (realisations of a convex log volume, windows of labels, step lattices of labels, the inclusions of Layer 9, and the names `IsWindowLimit`, `ConvexLogVolumeFunction.Realisation`, `join_inclusion_of_convexOn`): no other owner, and no fully qualified name of the file is declared elsewhere. LatticeSystemsAtAPlaceAndIntegralStructures (its Scope and its Downstream consumers) and the base (its Downstream consumers) both hand the lattice system of a convex log volume and the steps of its labels to this roadmap. Pair values, orders and (H) remain the base's notions (§§6.3, 6.4); they are written out here only as definitions that make the headlines statable, the base having them in its README alone. Board packages other than the four suppliers were not searched.

**Mathlib at the pin.** `ConvexOn`, `ConcaveOn`, `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub`, `neg_convexOn_iff` (`Analysis/Convex/Function.lean`), `segment`, `OrderDual`, `NNReal` (`Basic/NNReal/Defs.lean` at this pin), `Filter.atTop`, `Filter.Tendsto.eventually_ge_atTop`, `Filter.Tendsto.const_mul_atTop`, `le_of_tendsto_of_tendsto`, `le_of_tendsto_of_tendsto'`, `tendsto_nhds_unique`, `tendsto_pi_nhds`, `Matrix.fromCols`, `Matrix.fromRows`, `AffineMap`, `Multiplicative`, `Ideal` are declared in the files the contract names. The pinned Tau Ceti has no `IsPositiveValuation` and no `IsLatticeSystemAtPlace`.

**Sources.** The 3 declarations of Convexity.lean, 17 of Realization.lean and 24 of Steps.lean that the source lines name are declared in those files at commit 6b1a33c. The clauses "this roadmap's" that I tested are right: the source's statement for 9.2 has val∘u linear; smul_mem_hom is one direction for e ∈ ℕ; val_lattice_sup_ball is for integers; stepLattice_add_mem_uIcc is for a + b; the step lattices there are a chosen limit; pairLogVolume_sub_le has no dilation; the three statements for 13.4 are for a log volume with tail bounds. The exception is C01. Wording: I set the Summary, the statements and routes of 9.1, 9.2, 11.2(c), (d), 12.1(c), 12.2, 12.3, 13.2(b)–(d), 13.3 and 13.4(b), and five docstrings of the Lean file beside the docstrings and proof comments of the source; the routes take the same steps as the source's proofs, in the README's own sentences, and nothing longer than a formula with its connecting words is shared.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean command is allowed in this pass; I relied on reading the file and on the elaborated types supplied with the job.
- The suppliers are board packages or open pull requests still under review; their section numbers were checked at the heads named above only, and a later repair may renumber.
- Whether a convex log volume with values that depend on the paths exists: the README says that every explicit example ignores paths, so no statement of Layers 12 and 13 is exercised here on a step of dimension strictly between 0 and 1.
- The two source files named among the consumers (Model/OfLogVolume.lean and Adelic/Lattices/StepLattice.lean) were located, not read; the head of Steps.lean says both read it.

## Source issues

- none

## For the human reviewers

- **Scope.** All headlines and central notions rest on LSABC26 alone (GitHub lsernau/abc-lean, commit 6b1a33c, 2026, machine-written, unrefereed; `sources.toml`). Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude, of which LSABC26's README calls itself a rewriting.
- **Licence.** `IsPositiveValuation.join_inclusion_of_convexOn` and `meet_inclusion_of_concaveOn` share binder letters, the `Fin 4 → E` encoding and the conclusion with two theorems of src/New/Model/Gaussian/LogVolume/Convexity.lean of lsernau/abc-lean; the manifest records Apache-2.0.
- **Examples.** No statement of Layers 12 and 13 is exercised on a step other than ⊤ and ⊥ (README, Scope and ownership, last bullet).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cec2bdd16657e0a717c56f7da7da15a483082539", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
