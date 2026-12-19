<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39189#issuecomment-7860292101 -->
Red team round 1 pass a (claude) of 04c41f3

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (a Lean development without prose; 4 of its files read), none shared; largest share AAC26, 30 of 30 section locators; contents compared with AAC26's folders (MapDegreeDefects feeds 1.1, 1.2, Layer 2, 6.1, 6.2 and the statements of Layers 5–8; FiltrationHeights feeds 1.2–1.5 and Layers 3, 4, 7): independent.

**Research link:** Layers 5–7 are three of the estimates that the Lean proofs of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, impose on an Arakelov degree, and Layer 8 is its asymptotic place; rests on AAC26 MDD/ScalarColumnImage.lean as read and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the Alpöge–Anonymous–Claude proofs carry the three estimates, the asymptotic place and every central notion (read in MDD/ScalarColumnImage.lean), which meets the tests of published and personal mathematics and of importance. Field: mathematics. Sharper constants and the rich-alphabet forms are the roadmap's own, proved from them. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.1(e) proves D(disc_(δ,θ)(y)) ≥ D(y), the reverse of the statement

   An implementer who follows the route of 3.1(e) (README line 420, "1.2(d) with χ = deg, which vanishes at ⊤ and ⊥") obtains the wrong inequality. 1.2(d) gives a θ with ∫ χ(disc_(δ,θ)(y)_a) da ≤ ∫ χ(y_a) da. For χ = deg this reads ∫ deg(disc) ≤ ∫ deg(y), that is −D(disc) ≤ −D(y), so D(disc_(δ,θ)(y)) ≥ D(y). The statement (e), line 411, asks for D(disc_(δ,θ)(y)) ≤ D(y).

   The statement itself is true: 1.2(d) has no sign condition on χ, so it applies to χ = −deg, which also vanishes at ⊤ and ⊥, and gives −∫ deg(disc) ≤ −∫ deg(y). This is also the form the README attributes to the source in 1.2 (χ ≥ 0 on the values of y, and −deg ≥ 0 by (D2)). Instance: y = 1_U with deg U < 0 and δ = 2; the discretisation has ∫ deg = 2·deg U for θ ∈ (0, 1] and 0 for θ ∈ {0} ∪ (1, 2), so the θ that χ = deg selects is in (0, 1], with D(disc) = −2·deg U > D(y) = −deg U, while χ = −deg selects θ = 0 with D(disc) = 0 ≤ D(y).

   Smallest repair: in the route of 3.1(e) write "1.2(d) with χ = −deg".

**Summary.** One finding (P2): the route of 3.1(e) applies 1.2(d) to χ = deg, which gives the reverse of the inequality claimed; with χ = −deg it gives the claim. Everything else I recomputed holds: the statements and routes of Layers 1–7, their Checks and witnesses, the four theorems of `Suggested.lean`, and every supplier citation of the `*Needs:*` lines. Four small corrections and one format note, none blocking. Layer 8 has outlined routes, as the README says, and I could check it only at the level of its two Checks and its statement against the source.

## C01 — `Alphabet.mixed` in `Suggested.lean` is used by no statement

`Alphabet.mixed` (the mixed alphabet, `Suggested.lean` line 555) occurs only in its own definition; none of the four theorems and none of the definitions they need mentions it (the theorems of Layer 7 take `A.IsRich` and `A.HasConstantInvariantFiltrations` as hypotheses on an arbitrary alphabet). It is a definition that no headline needs. Delete it from `Suggested.lean`; the README keeps the sentence that the mixed alphabet is rich.

## C02 — Under two "From …" headings, "Sections this roadmap adds for it" lists this roadmap's own numbers among the supplier's

In `## Exact supplier contracts`, every bullet under `### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations` opens with that roadmap's section numbers ("2.1: the staircase identity"), but the last bullet (line 1076, "Sections this roadmap adds for it: 1.1, the grid lemma, and 1.2, grid filtrations") means this roadmap's 1.1 and 1.2, while ContinuousRankLatticesAndFiltrations has sections 1.1 (real-valued lattices) and 1.2 (the rank distance) of its own. The same holds at line 1085 for 1.3–1.5 under ContinuousRankLatticesAndFiltrationsPartII. A reader, or a tool that reads ids under a supplier heading, takes them for the supplier's. Writing "this roadmap's 1.1 and 1.2" (or moving the two bullets to the paragraph "Placed here, with their natural home elsewhere", which already says the same) removes the ambiguity.

## C03 — 7.1(b) takes "a size-preserving involution" from EntropyProfilesAndGaussianModels §2.4(b), which gives a permutation

In the *Conjugation* step of 7.1(b) (line 767), the cited §2.4(b) extends a size-preserving injection on a finite set I to a size-preserving permutation that fixes every coordinate outside I ∪ ι(I); it does not say that the extension is an involution. The route never uses σ² = 1: it uses that σ carries I ∖ J outside I ∪ J ∪ S ∪ T, moves only (I ∖ J) ∪ σ(I ∖ J), and that s·g·s⁻¹ is a renaming on σ(T). Either write "permutation", or say that the extension may be taken to exchange I ∖ J with its image (the two sets are disjoint).

## C04 — The Check "The constant of (c) at lines" of 2.4 does not show that the constant is attained

The Check (line 321) bounds δ(W², [1 | 1]) below by −2·log 2 from the estimate for lines, and concludes that "the two bounds for lines meet exactly at the constant of (c)". By (D2), deg((−1, 1)·W) ≤ 0, so δ(W², [1 | 1]) = −deg((−1, 1)·W) ≥ 0, and the right side of (c) at x = q is at least log abs(q) + 4·log 2, while its left side is at most log abs(q) + 2·log 2. The Check is true as an inequality between the two bounds it quotes, but a reader takes the last sentence as sharpness of λ(card ι + card ι′), which it does not show (there is 2·log 2 to spare). Would the author either drop the last sentence or say "the bounds of ArakelovDegreesOnArithmeticGaussianGeometries §2.3 alone already give (c) at lines"?

## N01 — Four roadmaps named under Downstream consumers exist nowhere yet

HeightsOfFilteredBinaryFormsPartII, PrimePowerFiltrationSystemsPartII, RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry are neither on main, nor open, nor on the board. The text says "planned", which is right; the sentence "They assemble the three estimates, with seven estimates of their own, into ten estimates at a common constant" (line 964) reads as a fact about them and would read better as what the source does with the three estimates.

## Questions for the author

- 6.1 defines sci_ℓ(y, z) = ∫ ι_ℓ(c) dc for all L² filtrations y, z, and (d) is stated for all of them. For filtrations on a grid ι_ℓ is a step function (6.1(a)). For general y, z I could not decide whether c ↦ ι_ℓ(c), an infimum over finite sets of a relative size, is measurable. The Lean definition `boxDefect` uses the lower integral and is defined either way. Is the integral of the README meant as the lower integral off the grid case?

## Verified sound

**Counts.** 87 named declarations of `Suggested.lean` read, and its one instance (68 restated supplier definitions, 15 definitions of this roadmap, 4 theorems); 30 README sections read with their routes; 81 Check bullets read, the 78 of Layers 1–7 and 8.1 recomputed, together with the witnesses of the Conventions; 13 Mathlib and 1 Tau Ceti declarations opened at the pins; 62 rows of supplier citations checked (table below), covering every `*Needs:*` line; 4 source files opened.

**Dependency check.** Output of the direction check for this roadmap: `depcheck: 47 roadmaps, 163 edges, 0 problem(s)`. No UPWARD or CYCLE line. All ten supplier roadmaps are on main (CATZeroSpaces, ArakelovGeometryAndAbelianHeights) or earlier in the merge order.

**Supplier additions.** `additions.json` records the five planned statements as sections 1.1–1.5 of this roadmap, with no unit file. That is right: their natural homes, ContinuousRankLatticesAndFiltrations and its Part II, are still pull requests, so the statements are made here, each with the sentence naming the roadmap and layer it belongs with (lines 94, 122, 146, 169, 194). No `gap:` token and no "must provide" line anywhere. Nothing outside the folder changes.

**Ownership.** I searched the open roadmaps and those on main for filtration heights, box defects, changes of integral structure, grids of filtrations and coordinate subgroups: no other roadmap states them. ContinuousRankLatticesAndFiltrations §8.2 proves exact superadditivity on finite-step filtrations; 1.1 and 6.2 carry an error and are not that statement (the README says so, line 1012).

**Lean.** The file has no `variable`, `include`, `set_option`, `lemma`, `#check`, `#eval`, sorry'd definition or `True` placeholder; every theorem carries all its binders in its own signature, so no hypothesis can be lost. The 68 restated supplier definitions agree, body for body, with the companion files of the suppliers (compared mechanically against ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels and its Part II, ArithmeticGaussianGeometriesPartII, and the companion file of ArakelovDegreesOnArithmeticGaussianGeometries as submitted to the board). The four own definitions "written from the statements" match them: `firstMoment` is the layer-cake form of m(y) (ContinuousRankLatticesAndFiltrations §§4.3, 8.1(b)); `centredNorm` is d(y°, const_0) with y°_a = y_(a + m(y)); `filtrationLattice` is the infimum of the closed upper bounds of {scale_(−β)(r(s β))}, equal to n(s) when the least closed upper bound exists (LatticeSystemsWithRealScalingAndPlaces §11.2); `placePairing` is the limit of (d(o, γ t)² − d(n, γ t)²)/(2t) along γ(t) = n(t·y°), the formula of §§12.1 and 12.3 there, with (t·y°)_a = y_(a/t + m(y)).

**Headline theorems.** Five in the README: the grid lemma, the Gaussian step estimate, the box-sum inequality, the invariance estimate (all stated in Lean) and the asymptotic place (named in the module docstring as not statable, for want of a carrier for places and of the word functional; I agree: its statement needs the place (T, r, B, Λ) and rational degree defects along an ultrafilter). No stand-in is stated. Padding: only C01.

### Declarations of this roadmap and the instances computed

| declaration / target | context | instances tried | values on each side | result |
| --- | --- | --- | --- | --- |
| `sum_sub_le_sum_gridConvolution` (1.1) | modular lattice, sublattice P ∋ ⊥, χ(⊥) = 0, no section variables | chain [0, 1], χ = id, r = q = 1, Y = (1, .5, .2), Z = (1, .4, 0); K², χ = −val², two lines; r = 0; q = 0 base of the route | 1.1 = 1.1 (convolution .5, .4, .2, 0); −1/2 − 2 ≤ −1 and −1/2 > −1 without error; −2^q(q+1)e ≤ 0; c₁ = S₁ ⊔ S′₁, c₂ = S₁ ⊓ S′₁ | true; induction step rechecked incl. the end terms c₁ = c^odd₁ and c_(2^(q+1)) = c^even_(2^q), which the route leaves implicit |
| 1.2 (a)–(e), `IsOnGrid` | continuous rank lattice | 1_S on (1, 1); const_0 on (1, 0); const_(1/2) on no (1, R); 1_(ℓ₁) ∗ 1_(ℓ₂) by (b); (d) for y = 1_S, δ = 2 | ⊤/S/⊥ pattern; K² at 1 and 0 at 2, so const_1; ∫χ(disc) = 2χ(S) on θ ∈ (0, 1], 0 else, mean χ(S); (e) 1/2 ≤ 1 | true |
| 1.3 (a)–(c) | total rank 1 | w = const_0; w = const_1 (two lines), halves const_0, const_1; w = 1_S, halves const_0 and 1_S | (c): 0 ≤ 1/4 − 1/4 + 3; d(y°, z°)² = 1 from the joint measure of two lines | true |
| 1.4 (a)–(c) | set 𝓕, metric X, Λ, ε > 0 | Ψ = −Λy²/2 on ℝ; Ψ ≡ 0 with Λ = 0 | identity −Λ(y+z)²/8; 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2); (c): t² ≤ 2(a/Λ)t + 16ε/Λ | true |
| 1.5 (a), (b) | Hadamard space | coordinate subspaces of ℝ³, m = 2, 3; two lines at angle θ < π/2 | 2 = 1 + 1; 3 = 1 + 1 + 1; abs(p)² > 2·abs(p)²·sin²(θ/2) | true; the three-set inequality checked in a Hilbert space with the projection inequality |
| 2.1 δ, δ_ℚ and laws | Layer 2 setting | (q); (1/2); column (q, 1)ᵀ; cocycle at s = (1 0); p = diag(2, 1); rational cocycle with common denominators | log abs(q); −log 2; −deg L_q; log abs(q) + 0 = −deg L_q + δ(L_q, s); log 2; rank terms cancel by rank–nullity | true |
| 2.2, 2.3 | | (c) at t = (1/2), N = 1/2; 2.3(b) at t = (1/q), s = (q); constants | −log 2 ≤ 0; −log q − 2λ(2) ≤ −log q, wrong variant fails for q > 16; κ·log(1+ι) + ι·log 2 + (κ+ι)·log 2 ≤ 2λ(ι+κ) | true |
| 2.4 (a)–(c) | | S′ = 0; lines S = S′ = W; degree and defect bookkeeping of (a); G and E maps of (b), (c) | gdef([0 1], (−1, 1)W) = 0 forced; G(K₀) = K; cost(G) ≤ λ | true (C04 on the wording of one Check) |
| 2.5 | | S = S′; S = W ⊕ 0, S′ = (1, ℓ)W | log 6 + 2·log 2 = log 24 ≈ 3.178 < 4; deg + log ℓ − 2·log 24 ≤ 0 | true |
| 2.6 | | e = 0; e = 1, p = (0, 1), (q, 1); p₂ = 0; 2p | division matrix entries p₁^i p₂^(e−1−i); both sides move by rank S·log 2 | true |
| 2.7 (a)–(c) | | n = 0; z = const_0, R = 0; z = 1_U, R = 1; constants | Σ_(k<n) λ(2k+3) ≤ n·λ(2n+1); (8R+2) ≤ (2R)⁴ for R ≥ 1; 6R·λ(4R+1) ≤ 120R²·log 2R | true |
| `filtrationHeight` 3.1 | fsg y | const_c; 1_U; trunc_(1/2)(1_U); 0·y | 0; −deg U ∈ [0, h(rank U)]; −deg(U)/2 | (a)–(d), (f) true; (e) true, its route is R01 |
| 3.2, `changedFiltrationHeight` 3.3, 3.4 | one prime; ν | n = shift_c(o); trivial ν; t = 1, 0; S ⊆ S′; signs of b and h against the two-lines values ±1/4 of the supplier | h(W, n) = c; deg_ν = deg; b_y(ev y) = ‖y°‖² > 0, so −D_ν is bounded above by 3.4(c) | true |
| 4.1, 4.2 | | Λ = W^κ; t = 0; Λ = 0, t = (q), P ∣ q | −κ·log N − 3λ ≤ 0; 1 − 0 ≤ v_P(q) | true |
| 5.1 | | tent of width η, δ = 1, θ = 0; indicator of [−1/2, 1/2], θ = 1/2 | 1 ≤ η/2 + 1; 2 = 1 + 1 | true |
| `filtrationHeight_trunc_disc_le` 5.2, `gaussianStepConstant` | all binders explicit | x = zero; A = 0; numerics | T = const_(max(c, −A)), c = θ − δ⌈θ/δ⌉; ∫₀^∞ h(P(Z ≥ u)) du = 0.90320, κ = 1.80639; 2h(P(Z ≥ 1)) = 0.87487 ≥ log 2; 2 log 2 + 4·3^(1/2) = 8.3145; (3 + 4·3^(1/2))π = 31.190; sup of 2s·log(1/s) + s on (0, 1] is 1.213 ≤ 2 | true |
| `boxDefect` 6.1, 6.2, `filtrationHeight_supConv_add_le` 6.3, 6.4 | all binders explicit | const_0; nested pairs; exact realisation; χ ≡ 1 off 0; R = δ; constant | cell formula attained at a = c − (i−j)δ; codimension count of (b) in vector spaces; 4(3 + log₂ρ) ≤ 24·log(2ρ) for ρ ≥ 1; 24·log 24 = 76.273 | true |
| `Alphabet.IsRich`, `Alphabet.HasConstantInvariantFiltrations`, `Alphabet.fixingRenamings`, 7.1–7.3 | Layer 7 | binary alphabet, Fix({0}); I ∩ J = ∅; trivial action; B = 1; the conjugation and limit steps of 7.1(b) | H_S ⊆ Fix(I); s ∈ Fix(J), s commutes with H_S, s g s⁻¹ ∈ H_(σ(T)); d(gq, q) ≤ 4·d(q_S, q); Ψ_s ≤ (Ba)²/(2Λ) | true (C03 on one word) |
| `neg_changedFiltrationHeight_le` 7.4 | all binders explicit; B = 0 vacuous in Lean (no map into `Fin 0`) | a ≤ 1; R = 0; trivial ν; main case arithmetic | B·R ≤ C·B^(3/2)·R·log 2 for C ≥ 2; AM–GM 8β^(3/2)(aϱε/2)^(1/2) = 2(βaϱ·8β²ε)^(1/2); 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 18·24·log 24 + 33 = 1405.92; 18·96 + 33 = 1761 | true |
| 8.1, 8.2 | ultrafilter, lam² ≤ c₀·log u | base word, φ ≤ 0 and φ > 0; κ empty; (r2), (r3), (s2)–(s4) by hand from 2.1(b), 2.4 | r_φ((1), (o)) = max(0, φ), the supplier's model value; 0; growth m_J³ ≤ c·s_J makes λ(m_J) = o(s_J) | Checks true; routes outlined (below) |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | geometry, places, fsg filtrations (derived notions) |
| Conventions | EntropyProfilesAndGaussianModels §1.1 | open head | yes | alphabets, mixed alphabet, every size at infinitely many coordinates |
| Conventions | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1 and Conventions | board submission | yes | defects, (D1)–(D8), step family and its stability under 𝒢 |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §13.1 | open head | yes | local height |
| Conventions | ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 3.3, 4.3, 5.1, 7.1, 7.2(d), 10.3 | open head | yes | filtrations, operations incl. truncation and discretisation formulas, moments, d, ∗, centring |
| Conventions | ContinuousRankLatticesAndFiltrationsPartII §§7.2, 8.2(d) | open head | yes | cone pairing; action of rank-preserving automorphisms |
| Conventions | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | action on the mixed alphabet |
| Conventions | ArakelovGeometryAndAbelianHeights §1.3 | main | yes | named only to tell the two notions apart |
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | open head | yes | staircase identity; reindexing u_k = S_(k−1), w_k = S′_(n+1−k) checked |
| 1.2 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2 | open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | open head | yes | (c): CN point for finite-step x, y at every z |
| 1.5 | CATZeroSpaces §§1.1, 3.3 | main | yes | CN characterisation; nearest-point projection |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | open head | yes | C ⊇ proj_A(B), A closed convex nonempty |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, 2.2, and §2.3 in a Check | board submission | yes | |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | open head | yes | (a): product formula and determinant law |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 10.2 | open head | yes | |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2, and §2.3 in a Check | board submission | yes | |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2, 1.4, 2.2, and §2.3 in a Check | board submission | yes | cocycle 1.1(b), split maps 1.2(a) |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | open head | yes | (c) direct sums |
| 2.4 | ArithmeticGaussianGeometries §2.1 | board design | yes | (R4), monotone |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, and §2.3 in a Check | board submission | yes | |
| 2.6 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check | board submission | yes | |
| 2.7 | ContinuousRankLatticesAndFiltrations §§3.2, 8.1 | open head | yes | 8.1(b): M(1_⊤, x) = m(x) |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 and Conventions | board submission | yes | |
| 3.1 | EntropyProfilesAndGaussianModelsPartII §5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2 | open heads | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 8.1 | open head | yes | ID_deg is defined in the opening of Layer 8 |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | open head | yes | systems read over A |
| 3.2 | ArithmeticGaussianGeometries §2.1 | board design | yes | (a), (d), (R2), (R4) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1, 13.2, 13.3 | open head | yes | 13.3(a), (b) with the finiteness hypotheses the route supplies |
| 3.3 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3), (A7), (A12) |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | board submission | yes | |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2, 13.5 | open head | yes | 13.5 asks ind n = 0 and finite-step y, both present |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | board submission | yes | |
| 3.4 | ArithmeticGaussianGeometriesPartII §§5.1, 5.2 | open head | yes | 5.2(a) |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | open head | yes | (a), (b), (c) |
| 4.2 | ArithmeticGaussianGeometriesPartII §§4.1, 5.3 | open head | yes | (N1), (N4), (N5), 4.1(a) |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 | board submission | yes | |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | |
| 5.2 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5, 10.3 | open head | yes | 10.3: rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | open head | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.2, 1.4, 2.1 | board submission | yes | |
| 6.1 | ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §5.1 | board design; open head | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1 | open head | yes | 3.3(a); (C1): C(ι) a sublattice closed under +, hence modular |
| 6.1 | ContinuousRankLatticesAndFiltrations §§7.2, 9.1, 10.1 | open head | yes | |
| 6.2 | ArithmeticGaussianGeometries §2.1 | board design | yes | |
| 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | board submission | yes | |
| 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5 | open head | yes | 12.2(a): a closed system with a realisation is a place with B = X |
| 7.1 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2, 2.4 | open head | yes | 2.4(b) gives a permutation (C03) |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §§2.1, 2.3 | open head | yes | 2.1(b) for directed families; 2.3(b) with the bound d(q, x) ≤ r |
| 7.2, 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2; ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | open heads; board submission | yes | |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 | open head | yes | L² filtrations are the L² points of a shift lattice, a Hadamard space |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | d² = M + M − 2M |
| 7.4 | LatticeSystemsWithRealScalingAndPlaces §8.2 | open head | yes | |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | open head | yes | twelve axioms; the model example gives max(0, φ) |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3; ContinuousRankLatticesAndFiltrations §§11.4, 11.5; ContinuousRankLatticesAndFiltrationsPartII §§6.2, 6.3; LatticeSystemsWithRealScalingAndPlaces §§8.2, 11.4, 12.2, 12.4, 13.5; RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 | open heads; board design for the last | sections exist with the cited subjects | how they combine is the outlined route; see Not verifiable |

**Pinned declarations opened.** `IsModularLattice` (`Mathlib/Order/ModularLattice.lean`), `MeasureTheory.exists_le_setAverage` (`Mathlib/MeasureTheory/Integral/Average.lean`), `Real.le_sqrt_of_sq_le` (`Mathlib/Analysis/Real/Sqrt.lean`), `MonotoneOn.sum_le_integral` and `AntitoneOn.sum_le_integral` (`Mathlib/Analysis/SumIntegralComparisons.lean`), `Real.binEntropy`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`), `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`), `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`), `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), and `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`, value 3·v²). All exist where the README says. No pinned declaration states a target of this roadmap.

**Source locators opened (AAC26).** MDD/ScalarColumnImage.lean: λ and den (AAC26 lines 17–20), the grid predicate (22–23), ht (24), the box defect (29–31), changes of integral structure (37–40), D, δ and δ_ℚ (61–65), S₀(z, R), t_R(x) and the quantity a (67–72), deg_ν and D_ν (73–74), pl (75–76), the three estimates as statements with constant C, the factor 5 and the mixed alphabet (80–92), admissibility and the data and six properties of the asymptotic place (163–193). All agree with 2.1, 2.7(c), 3.1, 3.3, 5.2, 6.1, 6.3, 7.4, 8.1 and 8.2 as the README attributes them, including which generalisations are "this roadmap's". LDP/PrimeWeightedDegrees/ArithmeticBox2.lean: the invariance estimate with C ≥ 18·C₀ + 33 and with 18·96 + 33 (its lines 179–197). The file of PP defining the coordinate subgroup: the elements g with g(ω) ~ ω for the coordinate partition of I at every ω (its line 110), which is Fix(I) of 7.1. The file of PP with the projection identity proj_(X_I)(p) = proj_(X_(I∩I′))(p) for p ∈ X_(I′) (its lines 85–88), which is 7.1(b).

## Not verifiable

- **Layer 8.** The routes of 8.1 and 8.2 are outlines, as the Conventions say. I checked the two Checks of 8.1, the laws (s2)–(s4), (r1)–(r3) and (r8) from Layer 2, that every cited section exists, and the statement of 8.2 against the source's structure field by field. I did not verify (r5)–(r7), nor that the limits of (v) and (vi) are the pairings of the place.
- **Three suppliers have no text in the content repository.** ArakelovDegreesOnArithmeticGaussianGeometries is neither on main nor in an open pull request in the index I was given; I read it as submitted to the board. ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII exist only as accepted designs on the board; §2.1 of the first and §§4.2, 5.3 of the second are there with the content used. All three are earlier in the merge order. If their section numbers change when they are packaged, the citations here must follow.
- **Most source files.** Of the roughly 40 files of AAC26 named in the README, four were available to me. The locators of Layers 1, 2 and 4 and of 3.2, 3.4, 6.2, 6.4, 7.2, 7.3 and 8.1 were not opened; the mathematics of those sections was recomputed from the README alone.
- **Elaboration.** I ran no Lean. I read the elaborated signatures the worker produced and compared the four theorems with the README by hand.
- **SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4** (Boundaries, a comparison only): the sections exist at its open head with the subjects named; I did not check the comparison beyond that.

## Source issues

- none

Source independence: 12 passages compared with 1 source (a Lean development without prose; 4 of its files read), none shared; largest share AAC26, 30 of 30 section locators; contents compared with AAC26's folders (MapDegreeDefects feeds 1.1, 1.2, Layer 2, 6.1, 6.2 and the statements of Layers 5–8; FiltrationHeights feeds 1.2–1.5 and Layers 3, 4, 7): independent.

Research link: Layers 5–7 are three of the estimates that the Lean proofs of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, impose on an Arakelov degree, and Layer 8 is its asymptotic place; rests on AAC26 MDD/ScalarColumnImage.lean as read and the README's Downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the Alpöge–Anonymous–Claude proofs carry the three estimates, the asymptotic place and every central notion (read in MDD/ScalarColumnImage.lean), which meets the tests of published and personal mathematics and of importance. Field: mathematics. Sharper constants and the rich-alphabet forms are the roadmap's own, proved from them. No cited author is the pull request's author.

## For the human reviewers

- Scope: the constants κ, 24·log 24 and the factor 3, and the statements on every rich or every coordinate alphabet, are the roadmap's own sharpenings of statements AAC26 carries with 31.19, 96, 5 and the mixed alphabet (README lines 57, 629, 717, 867); no refereed source states either form.
- Licence: `IsOnGrid` and `boxDefect` in `Suggested.lean` have the same bodies, up to notation and under other names, as two definitions of AAC26 (MDD/ScalarColumnImage.lean, AAC26 lines 22–23 and 29–31); the manifest records the source as Apache-2.0, and I did not read its licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04c41f30005553ac60a79ef11708ad4b1d2808c4", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
