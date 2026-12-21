<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40800#issuecomment-7904191795 -->
Red team round 2 pass b (claude) of cec2bdd

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation), mathematics. All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, GitHub repository lsernau/abc-lean, commit 6b1a33c (2026, unrefereed; three files read). It rewrites the Alpöge et al. release; that release's 816 cached files show none of these notions by name, so decision 1 is not applied. No refereed source found; no cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 locator lines with their statements, and 9 further passages: the Summary, the two headline bullets on convex values and on counts, the routes of 9.1, 9.2(a) and 13.4(b), the right-continuity clause of 12.1(c), the statement of 13.3 and the docstring of the Lean theorem for 9.2(a), against Convexity.lean, Realization.lean and Steps.lean of LSABC26); none shared beyond formulas and runs of at most eight words in statements the mathematics fixes (LSABC26 Convexity.lean lines 61–64 and 68, Steps.lean lines 286 and 337); largest share LSABC26, 15 of 15 locator lines; contents compared with the headed parts of LSABC26's three files: independent.

**Research link:** steps, their dimensions and the homogeneous counts feed the Gaussian model, and orders with local coefficients feed the lattices at primes of the adelic model, in LSABC26 (Sernau with Claude, proofs credited to Alpöge et al., 2026, unrefereed), a Lean development towards abc-type statements. Rests on the README's consumers and the source's docstrings.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline and central notion is carried only by an unrefereed GitHub Lean repository, a rewriting of the release that the maintainers' decision names. No finding; three format notes, none blocking. Every first-round remark is repaired at this head, and the repairs introduced no error. All 45 lettered statements and 13 Lean theorems were recomputed on boundary instances, and all 83 supplier citations of the needs lines were opened at the suppliers' heads.

Source independence: 24 passages compared with 1 source (the 15 locator lines with their statements, and 9 further passages: the Summary, the two headline bullets on convex values and on counts, the routes of 9.1, 9.2(a) and 13.4(b), the right-continuity clause of 12.1(c), the statement of 13.3 and the docstring of the Lean theorem for 9.2(a), against Convexity.lean, Realization.lean and Steps.lean of LSABC26); none shared beyond formulas and runs of at most eight words in statements the mathematics fixes (LSABC26 Convexity.lean lines 61–64 and 68, Steps.lean lines 286 and 337); largest share LSABC26, 15 of 15 locator lines; contents compared with the headed parts of LSABC26's three files: independent.

Research link: steps, their dimensions and the homogeneous counts feed the Gaussian model, and orders with local coefficients feed the lattices at primes of the adelic model, in LSABC26 (Sernau with Claude, proofs credited to Alpöge et al., 2026, unrefereed), a Lean development towards abc-type statements. Rests on the README's consumers and the source's docstrings.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation), mathematics. All four headlines and the central notions (realisation, window, step lattice, step) are carried only by LSABC26, GitHub repository lsernau/abc-lean, commit 6b1a33c (2026, unrefereed; three files read). It rewrites the Alpöge et al. release; that release's 816 cached files show none of these notions by name, so decision 1 is not applied. No refereed source found; no cited author matches the pull request's author.

## First-round findings at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): "the supplier has no companion definitions" was false, and 10.2 was unstated for that reason | repaired | Conventions, Formal statements (README line 46): "LatticeSystemsAtAPlaceAndIntegralStructures has companion definitions of lattice systems at a place (§1.1), of families of balls, of windows (§2.1), of depth shifts and rays (§3.1) and of limit rays (§3.3) … Its predicate of lattice systems at a place is restated with identical body … and 10.2 is stated with it for every realisation". I compared `CalculusData.IsLatticeSystemAtPlace` with the supplier's declaration at head fac1e11: identical after whitespace. The new theorem `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace` is true on each field (table below). |
| pass a, C01 = pass b, C04: the Check of 13.1 read as if (d) were stronger than 12.2 | repaired | 13.1, Checks (line 402): "*(d) is weaker than 12.2.* … the depthwise inclusions of 12.2 give (d), and (d) does not give them back where the two differ." Recomputed: 𝒪·(1, 0) + ϖ𝒪² and 𝒪·(1, ϖ) + ϖ𝒪² are the same lattice, of colength 1 in 𝒪², value −1; the ray join is the ray of F², member 𝒪², value 0. Agrees with the supplier's §4.1, Checks. |
| pass a, C02 = pass b, C02: six restated definitions attributed to the base instead of EntropyProfilesAndGaussianModels | repaired | Line 48: "those that LogVolumesOfLabelledMatricesAndTheirModels restates from EntropyProfilesAndGaussianModels (`Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum`)". The six bodies equal those of EntropyProfilesAndGaussianModels at its open head; its §§1.1, 2.1, 4.2 and 4.7 exist under the cited subjects. |
| pass a, C03: three phrases were the source's own | repaired | Layer 9 is "Inclusions from convexity of values in a metric lattice"; the headline is "*Inclusions from convex values.*"; 11.1 is "Inclusions along a segment in one frame"; the Summary says "stands for the event". The source has "Convex dimensions force inclusions" (LSABC26 Convexity.lean line 61), "Lattices along a segment" (Realization.lean line 198) and "plays the event" (Steps.lean line 200). |
| pass b, C01: the alphabet and its splitting located in §§3.1–3.4 of the base | repaired | Standing data (line 28): "The coordinate alphabet, the renaming group 𝒢 and the zero path zero (its Conventions, from EntropyProfilesAndGaussianModels), the splitting of the alphabet (its §1.3), coefficient paths and their dilations (its §3.1) and the monoid S of symmetries (its §3.4)". Each is where the line says, in the base at head 89bcffc. |
| pass b, C03: three sections used a supplier section their needs line lacked | repaired | 10.1 lists DimensionModulesAndDefinableSubspaces 3.2; 12.1 lists LogVolumesOfLabelledMatricesAndTheirModels 4.1 and its route (b) cites §4.1(a); the Dependencies of Layer 10 end "and LatticeSystemsAtAPlaceAndIntegralStructures 1.2 (the lattice system of a discrete valuation ring, in the Checks of 10.2)". |
| pass a, N01: bare `Name 3.1` in needs lines | settled as disputed; I agree | Every id on a needs line and in a Dependencies paragraph is preceded by its own roadmap's name (83 citations, none in list form), and both checks below pass. |
| pass a, N02: "§x there" in routes | repaired | The only "there" left stand in the Words and Neighbours entries, with the roadmap's name in the same clause. |
| pass b, N01: φ as depth and as symmetry in 10.2 | repaired | Route of 10.2(a) (line 160): "The clause of 10.1 on Φ at the symmetry 1: Φ(c, 1)U(x, β) = U(x, β + c)." |
| pass b, N02: lines over 100 characters | repaired | No line of `Suggested.lean` exceeds 100 characters. |

No repair introduced an error: the new theorem, the rewritten Check, the three added needs and the relocated conventions were each recomputed or opened.

## N01 — "Step lattice" also names another object on main, which the Words list does not mention.

RiemannHypothesisForDirichletLFunctions/ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties uses "step lattice" for a lattice on a unitary Shimura variety (its §§8.11 and 8.19, as RiemannHypothesisForDirichletLFunctions/GluedTargetAndDivisionInequality cites them). The Words entry on steps would be the place for one clause saying it is another object.

## N02 — Two routes put a section of this roadmap right after a supplier's, with no sign of its own.

The route of 10.2(b) reads "LatticeSystemsAtAPlaceAndIntegralStructures §1.3(a), and 10.1(b)" (line 160) and that of 12.2 "(LogVolumesOfLabelledMatricesAndTheirModels §4.2(a) and 12.1(b))" (line 335). A reader may take 10.1(b) and 12.1(b) for the supplier's. Naming them "10.1(b) of this roadmap", or putting them first, would remove the doubt. The needs lines are not affected.

## N03 — "Equal once unfolded" needs one cast identity as well.

The supplier's window uses π at the integer −s, so at π^s = Φ(−s, 1) it is Φ(−((−s : ℤ) : ℝ), 1), while `ConvexLogVolumeFunction.Realisation.windowOf` has Φ((s : ℝ), 1). The two agree by −((−s : ℤ) : ℝ) = s, not by unfolding alone. "Equal after unfolding and the cast of −s" in Conventions (line 46), in the contracts (line 572) and in the three docstrings would say it exactly.

## The adversarial pass

### Suggested.lean: 53 declarations

Context: one namespace; `ConvexLogVolumeFunction` and `Realisation` sections have `variable {O : Type v} [CommRing O] {A : Alphabet.{u}} {τ : A.Splitting}` and `{f : ConvexLogVolumeFunction O τ}`. Every type mentions the binders it needs; the elaborated types supplied with the file show none lost, and I compared each with its README statement.

| declaration | section | instances tried and values | result |
|---|---|---|---|
| `Alphabet`, `Alphabet.Space`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation`, `Alphabet.pathSum` | Conventions | body against EntropyProfilesAndGaussianModels and the base: identical | restated, agree |
| `Alphabet.pathTransport`, `Alphabet.copyPath`, `Alphabet.Splitting`, `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `Alphabet.Splitting.symmetries`, `Alphabet.PathLabel`, its `PartialOrder` instance, `Alphabet.frameLabel`, `ConvexLogVolumeFunction` | Conventions | body against the base at 89bcffc: identical | restated, agree |
| `IsLabelIncreasing`, `LogVolumeFunction`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsBox`, `CalculusData.IsExactMap` | Conventions | body against DimensionModulesAndDefinableSubspaces, its Part II and the base: identical | restated, agree |
| `CalculusData.IsLatticeSystemAtPlace` | 10.2 | body against the supplier at fac1e11: identical | restated, agrees |
| `IsPositiveValuation` | Layer 9 | body against ContinuousRankLatticesAndFiltrationsPartIII at 941929c: identical | restated, agrees |
| `Alphabet.zeroLabel` | Conventions | path of `zeroLabel β` is the transport by the identity of x_0, the same for every β; shift β; so `zeroLabel β ≤ zeroLabel γ` iff β ≤ γ | (zero, β), as base §4.2(a) says |
| `ConvexLogVolumeFunction.pairVol` | base §6.3 | J₀: row (1 1), labels (p, (zero, r)): max(β, r) | the pair value |
| `ConvexLogVolumeFunction.HasOrderAtLeast` | base §6.3 | Δ_2, a = 12: e = 2 gives max(−2, −2) = −2 = −e, true; e = 3 gives −2 ≠ −3, false | the README's notion |
| `ConvexLogVolumeFunction.IsHomogeneous` | base §6.4 | Δ_ℓ, v = (ℓ 1), shifts (0, −1), c = 2: −1 against 2·(−1) = −2, fails; J₀ passes | (H), for c > 0 |
| `ConvexLogVolumeFunction.Realisation` | 10.1 | twelve fields against the clauses of the base's existence statement of the realisation: identical, clause for clause | agrees |
| `IsPositiveValuation.join_inclusion_of_convexOn` | 9.2(a) | diagonal model u(a) = (a, −a), p = −1, q = 1, r = 0, b = 2: (2, 1) ⊓ (2, −1) = (2, −1) ≤ (2, 0); u = abs on ℝ, b = 0: 1 ≤ 0 false, excluded since val∘u is not affine | true; hypothesis needed |
| `IsPositiveValuation.meet_inclusion_of_concaveOn` | 9.2(b) | same model: (0, −2) ≤ (−1, −2) ⊔ (1, −2) = (1, −2) | true |
| `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace` | 10.2 | π⁰ = Φ(ofAdd(−0), 1) = Φ(1) = id; π^(s+s′) from (−s, 1)·(−s′, 1); (A4): π¹o = U(zero, −1) ≤ U(zero, 0); (A5): box of #ι copies of U(zero, −s) has value −s·#ι by the value formula at the empty arity, where the box hypothesis is vacuous and an object exists by (P0); s = 2, #ι = 3: −6; ι = ∅: 0 | true; with Φ(s, 1) instead, π¹o has value 1 and (A4) fails |
| `…Realisation.depthBall` | 10.2(b) | n = 0: U(zero, 0) = o; value −n | B_n(1) |
| `…Realisation.windowOf` | 11.2 | path-free X = U(zero, γ): U(zero, max(min(γ + s, 0), −n)) | win_(s,n); see N03 |
| `…Realisation.IsRayOf` | 12.3 | balls: win_(s,n)(B_(s+n+l)) = B_(min(max(0, n + l), n)) = B_n; o: o | the supplier's rays |
| `…Realisation.IsLimitRayOf` | 13.4 | Δ_ℓ, v = (ℓ): X_m = B_1 for m ≥ 1; windows (o ⊓ U(zero, s − 1)) ⊔ B_n = o for s ≥ 1; Y = o | the supplier's limit rays |
| `…Realisation.labelWindow` | 11.2 | (zero, −1/2), n = 1: U(zero, −1/2), value −1/2 | win_n(p) |
| `…Realisation.IsWindowLimit` | 12.1 | (zero, β): limit o for β ≥ 0, B_n for β < 0; d is a metric, so the limit is unique | fixes Λ(frame_g(a)) |
| `…Realisation.hasOrderAtLeast_iff_mem_homSet` | 10.4(a) | Δ_2, a = 12, e = 2 and 3: both sides true, both false; e ≤ 0: both true for every a; a unit, e > 0: both false | iff holds both ways |
| `ConvexLogVolumeFunction.exists_ideal_hasOrderAtLeast` | 10.4(b) | Δ_2: I_(1/2)·I_(1/2) = 4ℤ ⊆ I_1 = 2ℤ; e = −5, e′ = 3: O·I_3 ⊆ I_(−2) = O | true for all real e, e′ |
| `…Realisation.frame_inclusions_of_mem_segment` | 11.1 | J₀: min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r) for β_r between β_p and β_q | true |
| `…Realisation.exists_isWindowLimit` | 12.1(a) | (zero, −1/4), n = 1: windows U(zero, max(−t/4, −1)), limit and greatest lower bound B_1 | true |
| `…IsWindowLimit.cone_inclusions` | 12.2 | a = (0, 1), b = (0, −1): Λ(s·a + s′·b) is o for s ≥ s′, balls otherwise, between balls and o; s = s′ = 0 with a = b = (0, −1): o ≤ B_1 false, excluded by 0 < s + s′ | true; hypothesis needed |
| `…IsWindowLimit.isRayOf` | 12.3 | D_q win(y, γ) = win(y, γ + s) checked on (zero, γ) in the three ranges γ ≥ 0, −m ≤ γ < 0, γ < −m with m = s + n + l | true |
| `…IsWindowLimit.value_eq_mul_and_tendsto_pairVol` | 13.2(a) | J₀: val Λ_n = 0 or −n = n·val Λ_1; max(tβ, −1) − max(tβ, 0) → 0 or −1 | true; n = 0 gives 0 |
| `…IsWindowLimit.one_le_add_of_neg` | 13.2(b) | J₀: [β ≥ 0] + [β ≤ 0] ≥ 1; in general o ≤ S_1 ⊔ S′_1 and val(S_1 ⊓ S′_1) ≥ −1 give 0 ≤ val S_1 + val S′_1 + 1 | true |
| `…Realisation.tendsto_vol_sub_vol_of_isWindowLimit` | 13.3(c) | J₀, κ = ρ = 1, v = (1), q = (zero, −n): β ≥ 0: (tβ − tβ) + n = n = cond(o; 1, B_n); β < 0: (−n − 0) + n = 0 = cond(B_n; 1, B_n). The left side has no n; consistent, since A_n = A_m ⊔ B_n and B_n(ρ) ≤ D | true |
| `…Realisation.cond_eq_mul_dim_of_isHomogeneous` | 13.4(b) | J₀, v = (1 1), both shifts ≥ 0: val o − val B_n = n = n·(0 + 1); Δ_ℓ, v = (ℓ): n − 1 ≠ n·1, excluded by (H); κ = ∅: 0 = n·0 | true; hypothesis needed |

Padding: none found. No theorem follows from a definition or one library lemma; the definitions are the restated carriers and the six the statements need. Headlines: the four bullets of the README are each stated (10.4(a), (b); 9.2(a), (b) and 11.1; 12.1(a), 12.2, 12.3, 13.2(a), (b); 13.3(c), 13.4(b)), and the module docstring names the one thing not formalised, 13.1(d) in the module of rays, with its reason.

### README: 15 sections, 45 lettered statements

| statement | instances tried | values | result |
|---|---|---|---|
| 9.1 | route recomputed; abs on ℝ; diagonal u(a) = (a, −a) | val X + val Y ≤ val u(r) + val(u(p) ⊔ u(q)) ≤ val u(r) + val(X ⊔ Y); abs: 1 ≠ 0; diagonal: (0, 1) ⊓ (1, 0) = (0, 0) | holds; concavity needed |
| 9.2(a), (b) | route: F(t·(a, a, a, a)) = t·h(a) for all real t; start point (b − r, 0, b − r, 0) | val w(a) = val w(0) + h(a); w(p) ⊔ w(r) ≥ u(b) ⊔ u(p) | holds |
| 10.1(a)–(e) | κ = ∅; β ≤ γ; path-free f | Σγ_j; d = γ − β; pair((y, γ), γ) = max(γ, γ) = γ so d = 0 | hold |
| 10.2 and (a)–(c) | as in the Lean table; Φ(c, ψ) with c ≠ 0 | U(zero, c) of value c ≠ 0, not a symmetry | hold |
| 10.3(a)–(d) | Δ_ℓ, X = o, p = (zero, −1), q = (zero, −3) | left 2; right (−1 + 4) − (0 + 1) = 2, the three 2 × 2 minors giving −1, −3, −4; J₀: n·rank v | hold |
| 10.3 Check on images | index of v·ℤ^κ + diag(ℓ^(d_j))·ℤ^ρ as gcd of maximal minors | both sides max over (R′, S) of Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S) | holds |
| 10.4(a)–(c) | as in the Lean table; J₀ over a field | I_e = F for e ≤ 0, 0 for e > 0 | hold |
| 11.1(a), (b), b = r | (P6) for the meet of four | β_0 + … + β_3 − convex, concave | hold |
| 11.2(a)–(d) | (zero, β) | value max(β, −n) − max(β, 0) in the three ranges; a = (0, 0), a′ = (0, −1), c = (0, −2), n = 2: B_1 ≰ B_2 | hold; segment needed |
| 12.1(a)–(d) | (zero, β); c·p; β ↓ α | o or balls; same windows; closed order | hold; left continuity fails at 0, as the Check says |
| 12.2, 12.3 | as in the Lean table; win(zero, −1/2) | value −1/2 at n = 2 against 2·(−1/2) | hold |
| 13.1(a)–(d) | (zero, β), t ≥ n/(−β) | win_n = B_n; ⊤ or ⊥ | hold |
| 13.2(a)–(d) | J₀, β in the three ranges | (c): 0 ≤ 0; −β ≤ n; n = n; (d): [β ≥ 0] ≤ max(β + 1, 0); β = 0 without the shift: 1 ≤ 0 false | hold; shift needed |
| 13.3(a)–(c) | D = B_2, n = 1, p = (zero, −1) | limit 0, cond(B_1; 1, B_2) = 1 | hold; B_n(ρ) ≤ D needed |
| 13.4(a), (b) | Δ_ℓ, v = (ℓ) | cond(o; (ℓ), U(zero, −2)) = 1 against 2·0; N(n) = n − 1 | hold under (H); fail without |

Checks: 39 read, 36 recomputed (the three others cite a supplier's statement that I opened: no convex log volume over the zero ring, the balls and o are rays, J₀ satisfies (H)). None is false, vacuous or a restatement.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes (open pull request, head 941929c) | yes | (a) comparable with val b ≤ val a are equal; (c) dual with k − val |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes (board package, head 89bcffc) | yes | (b): convex F with F(t·w) ≤ t·γ for all real t has F(b + w) = F(b) + γ |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes (open pull request, head 941929c) | yes | (a) comparable with val b ≤ val a are equal; (c) dual with k − val |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes (board package, head 89bcffc) | yes | (a): symmetries commute with dilations and fix zero |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (board package, head 89bcffc) | yes | V, frame_g; (a) every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | yes (board package, head 89bcffc) | yes | convex log volumes, (C1)–(C3); (b) none over the zero ring; Checks J₀, Δ_ℓ |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes (board package, head 89bcffc) | yes | pair values and orders; (a) pair ≥ max, shift law; (b) value −e, orders |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes (board package, head 89bcffc) | yes | Ĉ_f strict and complete, U increasing, value formula (b) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes (board package, head 89bcffc) | yes | Φ on ℝ × S by exact maps, (a) and (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes (board package, head 251ddcf) | yes | d, completeness, (c) continuity of both operations and of val |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes (board package, head 251ddcf) | yes | strict calculi |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes (board package, head 251ddcf) | yes | (a) ⊔ = 1A + A′, ⊓ = A ∩ 1⁻¹A′; (b) one subspace in the empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes (board package, head 251ddcf) | yes | (c) boxes, powers, direct sums; (d) box over ι ⊔ κ |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | yes (board package, head 251ddcf) | yes | (a) tA + B ≤ B′ iff …; (b) 0A + B = B |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes (board package, head 251ddcf) | yes | (a) val a positive valuation in each arity; (c) d a metric, d = val(A ⊔ B) − val(A ⊓ B) |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes (board package, head 251ddcf) | yes | (b) lax maps commute with products and boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board package, head 251ddcf) | yes | exact maps; (a) lax; (b) isometries commuting with the operations; (c) monoid |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes (board package, head b492343) | yes | (V1), used both ways with a permutation matrix |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | yes (board package, head fac1e11) | yes | (A1)–(A5) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (board package, head fac1e11) | yes | (a) balls as boxes, values; (b) matrices map balls to balls; (c) absorption when B_φ(κ) ≤ T |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | yes (board package, head fac1e11) | yes | symmetries: exact, fix o, commute with π^s |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes (board package, head 89bcffc) | yes | (a): symmetries commute with dilations and fix zero |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes (board package, head 251ddcf) | yes | (c) boxes, powers, direct sums; (d) box over ι ⊔ κ |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board package, head 251ddcf) | yes | exact maps; (a) lax; (b) isometries commuting with the operations; (c) monoid |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes (board package, head fac1e11) | yes | cond; (c) chain rule cond(X; [p; u], E ⊕ D) = cond(X; p, E) + cond(X ∩ p⁻¹E; u, D) |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes (board package, head 251ddcf) | yes | (a) ⊔ = 1A + A′, ⊓ = A ∩ 1⁻¹A′; (b) one subspace in the empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes (board package, head 251ddcf) | yes | (c) boxes, powers, direct sums; (d) box over ι ⊔ κ |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes (board package, head 89bcffc) | yes | pair values and orders; (a) pair ≥ max, shift law; (b) value −e, orders |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes (board package, head 89bcffc) | yes | families with local coefficients, (O) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes (board package, head 89bcffc) | yes | Ĉ_f strict and complete, U increasing, value formula (b) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes (board package, head 89bcffc) | yes | Φ on ℝ × S by exact maps, (a) and (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes (board package, head 251ddcf) | yes | (P2), (P6), hom a submodule, (a) B ≤ tA + B |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes (board package, head 251ddcf) | yes | strict calculi |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes (board package, head 251ddcf) | yes | (a) tA + B ≤ B′ iff …; (b) 0A + B = B |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board package, head 251ddcf) | yes | exact maps; (a) lax; (b) isometries commuting with the operations; (c) monoid |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (board package, head 89bcffc) | yes | V, frame_g; (a) every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes (board package, head 251ddcf) | yes | (P2), (P6), hom a submodule, (a) B ≤ tA + B |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | yes (board package, head 251ddcf) | yes | representation by points |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes (board package, head 251ddcf) | yes | (c) boxes, powers, direct sums; (d) box over ι ⊔ κ |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes (board package, head 251ddcf) | yes | (a) val a positive valuation in each arity; (c) d a metric, d = val(A ⊔ B) − val(A ⊓ B) |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (board package, head fac1e11) | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) with s + n ≤ m, (g) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (board package, head 89bcffc) | yes | V, frame_g; (a) every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | yes (board package, head fac1e11) | yes | monotone nets over a nonempty directed preorder, between B_n and B_0, converge to the bound |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes (board package, head 251ddcf) | yes | d, completeness, (c) continuity of both operations and of val |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes (board package, head 251ddcf) | yes | (a) val a positive valuation in each arity; (c) d a metric, d = val(A ⊔ B) − val(A ⊓ B) |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open pull request, head 941929c) | yes | (b) ⊔, ⊓ continuous; (c) closed order for a metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open pull request, head 941929c) | yes | (e) sorting inequality of exponent 1 for rd |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (board package, head 89bcffc) | yes | V, frame_g; (a) every label a frame value, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes (board package, head 251ddcf) | yes | d, completeness, (c) continuity of both operations and of val |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open pull request, head 941929c) | yes | (b) ⊔, ⊓ continuous; (c) closed order for a metric |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open pull request, head 941929c) | yes | (e) sorting inequality of exponent 1 for rd |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (board package, head fac1e11) | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) with s + n ≤ m, (g) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | yes (board package, head fac1e11) | yes | depth shifts, rays; (a) continuity; (b) balls and o are rays; (c) val A_n = n·val A_1 |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open pull request, head 941929c) | yes | (b) ⊔, ⊓ continuous; (c) closed order for a metric |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open pull request, head 941929c) | yes | (e) sorting inequality of exponent 1 for rd |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (board package, head fac1e11) | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) with s + n ≤ m, (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (board package, head fac1e11) | yes | Rays(P) a dimension module; (b) order by depth, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) joins, meets, image as limit ray |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | yes (board package, head fac1e11) | yes | symmetries act on rays by exact maps |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board package, head 251ddcf) | yes | exact maps; (a) lax; (b) isometries commuting with the operations; (c) monoid |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (board package, head fac1e11) | yes | Rays(P) a dimension module; (b) order by depth, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) joins, meets, image as limit ray |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes (board package, head 89bcffc) | yes | pair values and orders; (a) pair ≥ max, shift law; (b) value −e, orders |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes (board package, head 251ddcf) | yes | (a) val a positive valuation in each arity; (c) d a metric, d = val(A ⊔ B) − val(A ⊓ B) |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes (open pull request, head 941929c) | yes | (b) val(a ⊔ b) ≤ val a + val b when val ⊥ = 0 |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (board package, head fac1e11) | yes | (a) balls as boxes, values; (b) matrices map balls to balls; (c) absorption when B_φ(κ) ≤ T |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (board package, head fac1e11) | yes | (a) two forms and bounds, (b), (c) lax, monotone, continuous, (d) values, (f) with s + n ≤ m, (g) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes (board package, head fac1e11) | yes | cond; (c) chain rule cond(X; [p; u], E ⊕ D) = cond(X; p, E) + cond(X ∩ p⁻¹E; u, D) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (board package, head fac1e11) | yes | Rays(P) a dimension module; (b) order by depth, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) joins, meets, image as limit ray |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes (board package, head 251ddcf) | yes | d, completeness, (c) continuity of both operations and of val |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | yes (board package, head 251ddcf) | yes | (b) boxes continuous in their sides |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | yes (board package, head 251ddcf) | yes | (b) lax maps commute with products and boxes |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (board package, head fac1e11) | yes | (a) balls as boxes, values; (b) matrices map balls to balls; (c) absorption when B_φ(κ) ≤ T |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §3.3 | yes (board package, head fac1e11) | yes | limit rays |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (board package, head fac1e11) | yes | Rays(P) a dimension module; (b) order by depth, val A_n = n·(rank A − #ι), A ↦ A_n lax; (c) joins, meets, image as limit ray |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | yes (board package, head fac1e11) | yes | cond(A_m; t, B_m(κ))/m → dim tA |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | yes (board package, head 89bcffc) | yes | (c): c·(g·x_ξ) = g·x_(cξ), 0·x = zero, (cc′)·x = c·(c′·x) |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes (board package, head 89bcffc) | yes | labels, order, actions of S, of c ≥ 0 and raising; (a) the actions and their commutation |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | yes (board package, head 89bcffc) | yes | (H); Checks: J₀ homogeneous, Δ_ℓ not |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes (board package, head 251ddcf) | yes | (b) image tA = tA + ⊥ |

All 83 citations were opened at the heads named. The four roadmaps that are board packages are earlier in the merge order, and ContinuousRankLatticesAndFiltrationsPartIII is an open pull request that adds a new roadmap folder, also earlier. The Checks cite further LatticeSystemsAtAPlaceAndIntegralStructures §1.2(a) (log volumes in (1/d)ℤ) and §4.1, Checks (joins of rays are not taken depth by depth), and the base's §6.1, Checks: each says what is used.

## Dependency checks

The direction check, run at this head:

    depcheck: 56 roadmaps, 197 edges, 0 problem(s)

The check of the needs of the sections:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Within the roadmap the needs form no cycle: 9.2 needs 9.1; 10.2–10.4 need 10.1; 11.1 needs 9.2 and 10.1; 11.2 needs 11.1; 12.1 needs 11.2; 12.2 and 12.3 need 12.1; 13.1 needs 12.1–12.3; 13.2 and 13.3 need 13.1; 13.4 needs 13.3. Each route was read against its needs line: every supplier section a route uses is listed. The merge order has EntropyProfilesAndGaussianModels, LogVolumesOfLabelledMatricesAndTheirModels and this roadmap in that order. GaussianModelsFromPlanarPricesPartII and EntropyProfilesAndGaussianModelsPartII, later in the order, appear only as neighbours whose words differ; nothing is taken from them.

## Verified sound

- Declarations read: 53 of 53, every line of `Suggested.lean`. 31 restated definitions compared mechanically, after stripping comments and whitespace, with the suppliers' files at their heads: all identical. 13 theorems, each with `sorry` in its body only; no sorry'd data, no `set_option`, no `lemma`, no placeholder, one module docstring, a docstring on every declaration, imports of individual Mathlib modules that exist at the pin, no Tau Ceti import.
- Targets read: 15 sections, 45 lettered statements, every line of the README; each recomputed as in the tables.
- Locators verified: the 15 locator lines name 44 declarations of LSABC26; all 44 are in the files named (the three under `GaussianLogVolume` are declared with a root prefix inside Steps.lean, lines 312, 326 and 355). The qualifications hold: 9.2 there is for linear val∘u (Convexity.lean line 58); `smul_mem_hom` is one direction for e ∈ ℕ (Realization.lean line 253); `val_lattice_sup_ball` is for integers (line 143); step(0) = ⊤ is inside `one_le_dim_step_add_dim_step` (Steps.lean lines 244–246). The two consumer files exist at the commit.
- Checks tested: 39 read, 36 recomputed, 3 confirmed in the supplier.
- Sibling citations checked: 83 on needs lines, 3 more in Checks, 3 neighbours (GaussianModelsFromPlanarPricesPartII §§1.1–1.3 do define St(γ, c, b) as a greatest lower bound with tail and two-step laws; EntropyProfilesAndGaussianModelsPartII, Conventions, has the steps (F x)_a; ReductiveGroupsPartII has periodic lattice chains).
- Mathlib at the pin: `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub` and `neg_convexOn_iff` in `Analysis/Convex/Function.lean`; `segment`; `le_of_tendsto_of_tendsto` and its primed form in `Topology/Order/OrderClosed.lean`; `Filter.Tendsto.eventually_ge_atTop`; `Filter.Tendsto.const_mul_atTop` in `Order/Filter/AtTopBot/Field.lean`; `tendsto_nhds_unique`; `tendsto_pi_nhds`; `Matrix.fromCols`, `Matrix.fromRows`; `NNReal` in `Basic/NNReal/Defs.lean`; `Multiplicative`; `AffineMap`; `OrderDual`: all at the files the contracts name.
- Ownership: the pinned Mathlib and Tau Ceti have no positive valuations on lattices, calculi of subspaces, lattice systems or log volumes (searched by object). No open roadmap pull request and no roadmap on main states convex log volumes, lattice systems at a place, windows of labels or these step lattices; the supplier's scope hands the lattice system of a convex log volume and the steps of labels to this roadmap, and so does the base's. No declaration takes a fully qualified name of a roadmap I could read: all sit in this roadmap's namespace.
- Arrangement: the three source files have seven headed parts; Layer 10 takes the first part of Realization.lean and the last theorem of its second part and adds 10.1, 10.3(c) and 10.4(b); Layer 11 joins the rest of that second part with the windows from Steps.lean; Layer 13 covers three parts and splits the last in two. The layers are not the source's parts, and the order is the one the needs listed above force.
- Policy: the pull request changes only this package's folder; `additions.json` is empty and no supplier gap is declared or implied; no pull-request number, process word or machine path in the README or the Lean file.
- The consumer line of LatticeSystemsAtAPlaceAndIntegralStructures lists the sections this roadmap uses as 1.1, 1.3, 1.4, Layer 2, 3.1, 3.3, 3.4 and Layer 4, while this README also uses its 1.2 (a Check) and 3.2 and does not cite 3.4. That line is the supplier's; nothing changes here.

## Not verifiable

- Elaboration was not run in this pass (no build is permitted here). I relied on the elaborated types supplied with the file and on reading; the repair round reports a clean elaboration with 13 `sorry` warnings.
- The proofs inside Realization.lean and Steps.lean of LSABC26 were read at their statements, docstrings and comments, and in full only for the last three theorems of Steps.lean; the routes here were checked on their own.
- Whether the Alpöge et al. release carries these notions under other names: only its 816 cached files were searched, by name.
- Ownership against open pull requests was checked for the 58 whose files were available and through the search over all open heads; the board packages other than the four suppliers were not read.

## Source issues

- none

## For the human reviewers

- Scope: all four headlines and the central notions rest only on LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, 2026, unrefereed), described as a rewriting of the Alpöge et al. release; whether decision 1 covers it is yours.
- Licence: `sources.toml` records LSABC26 as Apache-2.0 with a NOTICE and its raw files as an author's page; the repository owner authored the rewriting, the proofs are credited to others.
- Licence: the two Layer 9 theorems of `Suggested.lean` have the hypotheses and conclusion of lsernau/abc-lean, src/New/Model/Gaussian/LogVolume/Convexity.lean (lines 65–67, 88–90), under other names and with an affine map.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cec2bdd16657e0a717c56f7da7da15a483082539", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
