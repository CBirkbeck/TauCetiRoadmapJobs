<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39189#issuecomment-7861287964 -->
Red team round 2 pass a (claude) of 57b9d5b

Verdict: accepted

**Source independence:** 14 passages compared with 1 source (AAC26, a Lean development without prose; 12 of its files read), none shared; largest share AAC26, 31 of 31 section locators; contents compared with AAC26's folders (MapDegreeDefects feeds 1.1, 1.2, Layer 2 and 6.1–6.2; FiltrationHeights feeds 1.2–1.5 and Layers 3, 4 and 7; LocalDegreesAtPrimes feeds 1.6, the constants of 5.2 and 6.3, 7.4 and Layer 8): independent.

**Research link:** Layers 5–7 are three of the estimates that the Lean proofs of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, impose on an Arakelov degree, and Layer 8 is its asymptotic place; rests on AAC26 (MDD/ScalarColumnImage.lean and LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean as read) and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the Alpöge–Anonymous–Claude proofs carry the three estimates, the asymptotic place and every central notion (read in twelve files of AAC26), which meets the tests of published and personal mathematics and of importance. Field: mathematics. Sharper constants and the rich-alphabet forms are the roadmap's own, proved from them. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second pass. Every finding, small correction and format note of the first round is repaired at this head, and the repairs introduced no false statement. I recomputed the statements, routes, Checks and witnesses of Layers 1–7 and of 8.1, the new section 1.6 line by line, and the four theorems of `Suggested.lean` against the README; I resolved every cross-roadmap citation again at the suppliers' current texts and opened twelve files of the source. No finding. Three small corrections and one format note, none blocking: accepted.

Source independence: 14 passages compared with 1 source (AAC26, a Lean development without prose; 12 of its files read), none shared; largest share AAC26, 31 of 31 section locators; contents compared with AAC26's folders (MapDegreeDefects feeds 1.1, 1.2, Layer 2 and 6.1–6.2; FiltrationHeights feeds 1.2–1.5 and Layers 3, 4 and 7; LocalDegreesAtPrimes feeds 1.6, the constants of 5.2 and 6.3, 7.4 and Layer 8): independent.

Research link: Layers 5–7 are three of the estimates that the Lean proofs of Alpöge, Anonymous and Claude (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, impose on an Arakelov degree, and Layer 8 is its asymptotic place; rests on AAC26 (MDD/ScalarColumnImage.lean and LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean as read) and the README's Downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the Alpöge–Anonymous–Claude proofs carry the three estimates, the asymptotic place and every central notion (read in twelve files of AAC26), which meets the tests of published and personal mathematics and of importance. Field: mathematics. Sharper constants and the rich-alphabet forms are the roadmap's own, proved from them. No cited author is the pull request's author.

## The first round's remarks at this head

| first-round remark | state | witness at this head |
| --- | --- | --- |
| pass a F01 and pass b F02 (P2): the route of 3.1(e) applied 1.2(d) to χ = deg and gave the reverse inequality | repaired | README line 456: "1.2(d) with χ = −deg, which vanishes at ⊤ and ⊥, gives ∫ −deg(disc_(δ,θ)(y)_a) da ≤ ∫ −deg(y_a) da for some θ, which is the claim". New Check, line 466, recomputed: for y = 1_U, δ = 2, θ = 0 the discretisation is y_0 = ⊤ on (−2, 0] and y_2 = ⊥ on (0, 2], so const_0 and D = 0; θ = 1 gives U on (−1, 1], D = −2·deg U > −deg U. |
| pass b F01 (P2): 8.2 took the limit cls from sections that do not state it | repaired | New section 1.6 (lines 196–230) defines (cls y)_a = ⨅_(b<a) [((y_J)_(lam_J·b))_J] and proves (a)–(d); the route of 8.2 (line 974) and its *Needs:* (line 981) cite 1.6; no citation of ContinuousRankLatticesAndFiltrationsPartII §§6.2, 6.3 remains (lines 1035, 1117–1123). Recomputed below. |
| pass a C01: `Alphabet.mixed` used by no statement | repaired | The declaration is gone from `Suggested.lean` (the word "mixed" now occurs only in the docstring of `Alphabet.IsGaussianGeometry`). |
| pass a C02: bare ids of this roadmap under two supplier headings | repaired, differently | Lines 1115 and 1123 name the statements by title ("Two statements of Layer 1 above belong with it … the grid lemma, with its Layer 8 …"), with no id of this roadmap. |
| pass a C03: "involution" in 7.1(b) | repaired | Line 804: "a size-preserving permutation σ … fixes every coordinate outside (I ∖ J) ∪ σ(I ∖ J) … it maps σ(I ∖ J) back onto I ∖ J". See C03 below for the wording of the citation. |
| pass a C04: the Check of 2.4 on the constant of (c) | repaired | Line 357: "δ(W², [1 | 1]) = −deg((−1, 1)·W) ≥ 0 by (D2), so the right side is at least log abs(q) + 4·log 2 … with 2·log 2 to spare". |
| pass a N01: "They assemble" | repaired | Line 1001: "They are planned to assemble the three estimates". |
| pass b C01: the Check "A jump" of 4.2 | repaired | Line 605: "t̄⁻¹ red_P(0) is the whole one-coordinate space of N_P, of rank 1". |
| pass b C02: quantifiers of the order on words | repaired | Line 925: "there is one family (g_J) … for 𝒰-almost all J and, for every η > 0, the entries of g_J are at most exp(η·s_J) for 𝒰-almost all J"; this is the order of AAC26 LDP/WordMatrices/WordDiag.lean (AAC26 lines 36–39 of that file). |
| pass b C03: 8.2 *Needs:* without 2.1–2.4 | repaired | Line 981 lists 2.1, 2.3, 2.4; the route bullet *The lattice* (line 972) shows the computation, recomputed below. |
| pass b N01: four long lines | repaired | No line of `Suggested.lean` exceeds 100 characters. |

## C01 — The supplier contracts do not list the five Mathlib declarations that the route of 1.6 uses

`## Exact supplier contracts`, `### From Mathlib` (lines 1057–1064) was not extended when 1.6 was added, so the list that a reader takes as the complete account of what the roadmap uses from Mathlib omits the compactness and portmanteau inputs of its newest section (named on the *Needs:* line of 1.6, line 221). All five exist at the pin: `isCompact_setOfPred_finiteMeasure_le_of_compactSpace` and `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen` in `Mathlib/MeasureTheory/Measure/Prokhorov.lean`, `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto` in `Mathlib/MeasureTheory/Measure/Portmanteau.lean`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto` in `Mathlib/MeasureTheory/Measure/FiniteMeasure.lean` and `IsCompact.ultrafilter_le_nhds` in `Mathlib/Topology/Compactness/Compact.lean`. Add one bullet with these files and names, "used in 1.6".

The second of them asks for a normal space and an inner regular limit measure and turns an eventual bound ρ_J(s) ≤ c on an open set s into μ(s) ≤ c; on the compact square Q both hypotheses hold, and the route's inequality ν((a′, ∞) × (b′, ∞)) ≤ lim_𝒰 ν_J([a′, ∞) × [b′, ∞)) follows from it through ν_J(open quadrant) ≤ ν_J(closed quadrant). Saying so in the bullet would save an implementer the search.

## C02 — Three *Needs:* lines omit sections that their statements use

The statement of 3.2 (lines 475–476) uses the image defect ldef_r and the join defect jdef_r of an arbitrary saturated realisation, and its Check (line 492) cites ArakelovDegreesOnArithmeticGaussianGeometries §1.2(b); but the *Needs:* line of 3.2 (line 486) and the Layer 3 Dependencies name no section of that roadmap. The two defects are defined there for every saturated realisation: ldef_r in the opening of its Layer 1 and jdef_r in its §1.2(b) (read at its current text). The Conventions introduce only ldef_ℓ and jdef_ℓ, by §1.4, which is the case r = r_ℓ.

In 8.1 the *Quantities* (line 924) use S₀(z, R) and t_R(x) of 2.7(c), D of 3.1, sci_ℓ of 6.1 and the lower bound of 6.3, while its *Needs:* line (line 940) lists 2.1–2.4 only. The Check "Exact supermodularity" of 6.2 (line 732) cites ContinuousRankLatticesAndFiltrations §8.2, which the *Needs:* line of 6.2 does not carry.

None of these changes the build order: every section named is earlier and the suppliers are already suppliers. Add "ArakelovDegreesOnArithmeticGaussianGeometries §§1.1 and 1.2" to 3.2, "2.7, 3.1, 6.1, 6.3" to 8.1, and "ContinuousRankLatticesAndFiltrations §8.2 in a Check" to 6.2, with the same words in the three Dependencies paragraphs.

## C03 — 7.1(b) applies EntropyProfilesAndGaussianModels §2.4(b) to an injection defined on I ∖ J only

The *Conjugation* step (line 804) cites §2.4(b) "for a size-preserving injection of I ∖ J into the complement of the finite set I ∪ J ∪ S ∪ T". As that section stands, (b) starts from a size-preserving injection ι of the whole set of coordinates and extends its restriction to a finite set to a permutation fixing everything outside I ∪ ι(I). An implementer therefore has to produce a global injection first. On a rich alphabet this is immediate, and it makes the citation unnecessary: choose for each coordinate of I ∖ J a distinct coordinate of the same size outside I ∪ J ∪ S ∪ T (richness gives infinitely many) and let σ exchange the two, fixing the rest; this σ is itself a size-preserving permutation of all coordinates, and its renaming is given by §2.4(a). Either say this in one clause, or cite (b) for the injection ι = σ.

## N01 — Two citations in the route of 3.2 are written as shorthand

"with relabellings by 13.3(c) there" (line 481) and "the bracket of §13.1 there" (line 484) leave the roadmap's name to the reader; written in full (LatticeSystemsWithRealScalingAndPlaces §13.3(c), §13.1) they cannot be mistaken for sections of this roadmap. The *Needs:* line of 3.2 already names both sections correctly.

## Verified sound

**Counts.** 86 named declarations of `Suggested.lean` read, and its one instance (4 theorems, 9 definitions of this roadmap, 73 definitions restated from the suppliers or written from their statements); 31 README sections read with their routes; 86 Check bullets read, those of Layers 1–7 and 8.1 recomputed with the witnesses of the Conventions; 18 Mathlib and 1 Tau Ceti declarations opened at the pins; 74 pairs (supplier roadmap, section) resolved at the suppliers' current texts, each opened and read at its statement; 12 source files opened.

**Dependency check.** Output of the direction check for this roadmap:

    depcheck: 48 roadmaps, 170 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The ten supplier roadmaps are on main (CATZeroSpaces, ArakelovGeometryAndAbelianHeights) or earlier in the merge order.

**Supplier additions.** `additions.json` records six statements as sections 1.1–1.6 of this roadmap, with no unit file. That is right: their homes, ContinuousRankLatticesAndFiltrations and its Part II, are still pull requests, so each is stated here in a section of its own with the sentence naming the roadmap and layer it belongs with (lines 94, 122, 146, 169, 194, 230). The layers named exist with those subjects (Layer 8 "Integrated degrees", Layers 3 and 7 of the base; Layers 2, 5, 6 "Products, rescaling and ultralimits" and 7 of Part II). No `gap:` token and no "must provide" line. Nothing outside the folder changes.

**Ownership.** Searched the roadmaps on main and the open ones for the limit of 1.6, filtration heights, box defects, changes of integral structure and coordinate subgroups: no other owner. ContinuousRankLatticesAndFiltrations leaves "ultralimits of filtrations" to its Part II, and Part II lists the comparison with the ultraproduct lattice under what neither roadmap states; 1.6 is therefore rightly stated here. I found no other open pull request that changes this roadmap or adds the same sections.

**Lean.** No `variable`, `include`, `set_option`, `lemma`, `#check`, `#eval`, sorry'd definition or `True` placeholder; every declaration carries its binders in its own signature. I ran no Lean. The file has no section variables, so the type of each declaration is the one written; I compared the four theorems and the nine own definitions with the README binder by binder, and the definitions written from the suppliers' statements (`firstMoment`, `centredNorm`, `filtrationLattice`, `placePairing`, `filtrationTrunc`, `filtrationDisc`) with the sections they name: all agree.

**Headline theorems.** Five in the README: the grid lemma 1.1, the Gaussian step estimate 5.2(a), (b), the box-sum inequality 6.3, the invariance estimate 7.4 (all four stated in Lean at the README's generality) and the asymptotic place 8.2, named in the module docstring as not statable (no carrier for places, and the word functional needs the rational degree defects along an ultrafilter); nothing is stated in its place. No padding found.

### The adversarial pass: declarations and targets, with the values computed

| statement | context | instances tried | values on each side | result |
| --- | --- | --- | --- | --- |
| `sum_sub_le_sum_gridConvolution` (1.1) | modular lattice, sublattice P ∋ ⊥, χ(⊥) = 0; all binders explicit | r = 0, q = 0; chain [0, 1], χ = id, r = q = 1, Y = (1, .5, .2), Z = (1, .4, 0); K², χ = −val², two lines; induction step | −e ≤ 0 with e ≥ 0 from a = b = ⊥; 1.1 = .5 + .4 + .2 + 0; −1/2 > −1 without error and −5/2 ≤ −1 with it; c^odd_1 = c_1, c^even_(2^q) = c_(2^(q+1)), error 2·2^(q−1)·q·e + (2^q − 1)·e ≤ 2^q·(q + 1)·e | true; Lean = README = AAC26 MDD/InfLeOfRightLeInfLeOfLeftLe.lean (its last theorem, AAC26 lines 242–247 of that file) |
| 1.1 route, staircase | u_k = S_(k−1), w_k = S′_(n+1−k), m = n + 1 | join and meet forms of c_n; parities | join: k + k′ = 2i, extra terms S_0 ⊓ S′_(2i+1) ≤ S_0 ⊓ S′_(2i); meet: indices sum to 2i + 2, odd k in c^odd_(i+1), even in c^even_i | true |
| 1.2 (a)–(e), `IsOnGrid` | continuous rank lattice | 1_S on (1, 1); const_(1/2); δ⌈−R/δ⌉ = −rδ; two lines by (b); integer steps on (1/N, R) | ⌈1/2⌉ = 1 gives ⊥ ≠ ⊤; (1_(ℓ₁) ∗ 1_(ℓ₂))_1 = K², value 0 at 2; ⌈⌈aN⌉/N⌉ = ⌈a⌉ | true |
| 1.3 (a)–(c) | total rank 1 | halves of w: jumps move s ↦ δ⌊s/δ⌋ and s ↦ δ⌊(s + δ/2)/δ⌋; w = 1_S, r = 1 | (u₁)_a = w_(2δ⌈a/δ⌉), (u₂)_a = w_((2⌈a/δ⌉−1)δ); u₁ = const_0, u₂ = 1_S; (m + δ)² ≤ m² + 3Rδ for m, δ ≤ R | true; definitions agree with AAC26 FH/MaxLeRange.lean (lines 23–24) |
| 1.4 (a)–(c) | nonempty 𝓕, metric X, Λ, ε > 0 | Ψ = −Λy²/2; Ψ ≡ 0 with Λ = 0; (c) | −Λ(y + z)²/8 on both sides; 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2); t² ≤ 2(a/Λ)t + 16ε/Λ gives t ≤ 2a/Λ + 4(ε/Λ)^(1/2) | true; AAC26 FH/MetricSpaceMemElimFixData.lean lines 17–45 |
| 1.5 (a), (b) | Hadamard space | coordinate subspaces of ℝ³, m = 2, 3; two lines at angle θ | 2 = 1 + 1; 3 = 1 + 1 + 1; abs(p)² > 2·abs(p)²·sin²(θ/2) for θ < π/2 | true |
| 1.6 (a) levels | ultraproduct of continuous rank lattices, lam_J > 0 on a member, radius c | a ≤ −c; a > c; y_J = const_0, const_(lam_J), 1_(S_J) with lam_J → ∞, const_(−1/(J+1)), const_J | b < a ≤ −c gives lam_J·b < −c·lam_J, class ⊤; c < b < a gives class ⊥; limits const_0, const_1 (class ⊤ iff b ≤ 1), const_0, const_0 (naive value at 0 is ⊥ after ⊤), and ⊤ at every level for const_J | true; both negative controls fail as stated |
| 1.6 (a) joint ranks, identification | meets in 𝔏, not coordinatewise for infinite families | (⨅A_(a′)) ⊓ (⨅B_(b′)) = ⨅(A_(a′) ⊓ B_(b′)); quadrants | ν(open quadrant at (a′, b′)) ≤ lim_𝒰 val((y_J)_(lam_J a′) ⊓ (z_J)_(lam_J b′)) ≤ ν(closed quadrant); both ends decrease to ν([a, ∞) × [b, ∞)) | true |
| 1.6 (b)–(d) | | const_(lam_J) with 1_(S_J); y = z = const_(lam_J); ξ = 2, ξ = 0 | val(S_J)/lam_J → 0 = ⟨const_1, const_0⟩; m/lam_J = val_J(⊤) → val(⊤); const_(2 lam_J) ↦ const_2 = const_1 ∗ const_1; (y_J)_β ⊓ (z_J)_γ ≤ (y_J ∗ z_J)_(β+γ) from the term b = β − (c − c′); ν({s + t > c′}) ≤ lim ≤ ν({s + t ≥ c′}); cls(ξ·y)_a = (cls y)_(a/ξ) | true |
| 2.1 δ, δ_ℚ, laws | Layer 2 setting | (q); (1/2); (q, 1)ᵀ; cocycle at s = (1 0); p = diag(2, 1); degree terms of the cocycle | log abs(q); −log 2; −deg L_q; log abs(q) + 0 = −deg L_q + δ(L_q, s); log 2; both sides reduce to deg S − deg(stS) − deg(S ∩ ker t) − deg(tS ∩ ker s) | true |
| 2.2, 2.3 | | (c) at (1/2); constants of 2.3(a); 2.3(b) at t = (1/q) | −log 2 ≤ 0; κ·log(1 + ι) + (κ + 2ι)·log 2 ≤ 2λ(ι + κ), also at κ = 0 and at ι = 0; −log q − 2λ(2) ≤ −log q | true |
| 2.4 (a)–(c) | | lines S = S′ = W; G and E of (b), (c); general N | gdef([0 | 1], K_c) = 0 forced; G(K₀) = K and δ(K, [0 | 1]) = −δ(K₀, G); cost(G) ≤ ι·log(2 + ι′) + ι′·log 2 ≤ λ(ι + ι′); difference in (c) = rank([0 | 1]K_1)·log abs(x) + δ(K_1, E) | true |
| 2.5 | | S = S′; W ⊕ 0 and (1, ℓ)·W | cost(g) = card ι·log 6; log 6 + 2·log 2 = log 24 = 3.178 < 4; LHS ≤ 2·log 2 − 2·log 24 < 0 | true; AAC26 MDD/DegBound2.lean has 4·card ι (lines 113–115) |
| 2.6 | | e = 1; e = 2 division matrix; 2p | s = (0 1); rows (0, p₂, p₁) and (0, 0, p₂) scaled give s·m_p = p₂²·1 with entries ≤ abs(p₂); both sides move by rank S·log 2 | true |
| 2.7 (a)–(c) | | n = 0; R = 0; z = 1_U; constants | 2λ(2ι + ι′) + λ(ι + ι′) ≤ 3λ(2ι + ι′); Σ_(k<n) λ(2k + 3) ≤ n·λ(2n + 1); m(z) = Σ_(−R<i≤R) rank z_i − R; 8R + 2 ≤ (2R)⁴; 6R·λ(4R + 1) ≤ 120·R²·log 2R | true; the source has 160 (AAC26 MDD/Row.lean line 139) |
| `filtrationHeight` 3.1 | fsg y | const_c; 1_U; trunc_(1/2)(1_U); disc_(2,θ)(1_U) | 0; −deg U; −deg(U)/2; 0 at θ = 0 and −2·deg U at θ = 1, average −deg U | true, (e) included |
| 3.2, `changedFiltrationHeight` 3.3, 3.4 | one prime; ν | n = shift_c(o); trivial ν; signs | h(W, n) = c; D_ν = −∫ deg_ν needs ind n_ℓ = 0; 3.4(a): Σ_(supp) + Σ_s ≤ gdef by disjointness; b_y(o) = 0 and abs(b_y(n)) ≤ ‖y°‖·d(n, o) from (d(o, γ_t)² − d(n, γ_t)²)/(2t) with d(o, γ_t) = t‖y°‖ | true; `placePairing` has this formula and limit |
| 4.1, 4.2 | | Λ = W^κ; t = 0; Λ = 0, t = (q), P ∣ q | −κ·log N − 3λ ≤ 0; (ι + κ)·log 2 ≤ λ(ι + 2κ); 1 − 0 ≤ v_P(q) | true |
| 5.1 | | tent of width η; indicator of [−1/2, 1/2], θ = 1/2; the cell around m | 1 ≤ η/2 + 1; 2 = 1 + 1; δ(f(a) + f(a + δ)) ≤ ∫ + δ·f(m) | true |
| `filtrationHeight_trunc_disc_le` 5.2, `gaussianStepConstant`, `filtrationTrunc`, `filtrationDisc`, `IsFinitelyStepGenerated` | all binders explicit | x = zero; τ = 0; σ = 0; x′ = x in the chain law | T = const_(max(c, −τ)), c = θ − δ⌈θ/δ⌉ ∈ (−δ, 0]; const_0 at τ = 0; p = q = σ, r = 0 gives rank((F x)_a) = P(σZ ≥ a); 2h(P(Z ≥ 1)) = 0.875 ≥ log 2; sup of s^(1/2)(1 − log s) = 2e^(−1/2) = 1.213 ≤ 2; 2·log 2 + 4·3^(1/2) = 8.31; (3 + 4·3^(1/2))π = 31.19 | true; the source's constant is (3 + 4·E[Z⁴]^(1/2))·π (AAC26 LDP/PrimeWeightedDegrees/HpSumLeSum2.lean lines 25–26) |
| `boxDefect` 6.1, 6.2, `filtrationHeight_supConv_add_le` 6.3, 6.4 | all binders explicit, δ ≤ R in Lean | const_0; cells outside (−2rδ, 2rδ]; χ̃ on valued pairs; q least with 2r ≤ 2^q | term a = −rδ gives rel(o, o) = 0; χ̃(a) + χ̃(b) − e ≤ χ̃(a ⊔ b) + χ̃(a ⊓ b) is the hypothesis on first components; 4(3 + log₂ ρ) ≤ 24·log(2ρ) for ρ ≥ 1 (12 ≤ 16.6 at ρ = 1); 24·log 24 = 76.27 < 96; D_ν form drops Σ_(ℓ∉supp) log ℓ·sci_ℓ ≥ 0 | true; the source has 96 (same file, lines 56–57) |
| `Alphabet.IsRich`, `Alphabet.HasConstantInvariantFiltrations`, `Alphabet.fixingRenamings`, 7.1–7.3 | Layer 7 | conjugation step with σ not an involution; B = 1; assembly | σ⁻¹(I ∖ J) = σ(I ∖ J), so σ(T) ∩ (I ∖ J) = ∅; d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q); Ψ_s ≤ (B·a)²/(2Λ); ⋂_i I_(s̄∖{i}) = ∅; d(y°, const_γ)² = ‖y°‖² + γ² | true |
| `neg_changedFiltrationHeight_le` 7.4, `centredNorm`, `firstMoment` | all binders explicit; B = 0 vacuous (no map into `Fin 0`) | R = 0; a ≤ 1; main case | y = const_0, both sides 0 (pairing of const_0 is 0 in Lean: least closed upper bound o, quotient → 0); B·R ≤ C·B^(3/2)·R·log 2 for C ≥ 2; B·a·t ≤ β·a·ϱ + 8β^(3/2)(a·ϱ·ε/2)^(1/2) ≤ 2β·a·ϱ + 8β²·ε; 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 3β + 13.5·β²R ≤ 33·β²R·log 3 | true |
| 8.1, 8.2 | ultrafilter on ℕ, lam_J² ≤ c₀·log u_J | base word, φ ≤ 0 and φ > 0; κ empty; local rank of (1, S_J, (1)); c₀ | max(0, φ); 0; δ(W ⊕ S_J, [1 | E]) = δ(S_J, (−E, 1)ᵀ) within 2λ(3) of rank(S_J)·log E, so r_1 = lim rank S_J; lam_J³ ≤ c₀·s_J; c₀ > 0 forced | Checks and the shown computation true; the rest of the routes is outlined |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3), (A5), (A7), (A12), (A13); fsg filtrations |
| Conventions | EntropyProfilesAndGaussianModels §1.1 | open head | yes | alphabets; the mixed alphabet has every size at infinitely many coordinates |
| Conventions | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1 and Conventions | open head | yes | gdef, jdef; (D1)–(D8); *Stability under 𝒢* on every coordinate alphabet |
| Conventions | LatticeSystemsWithRealScalingAndPlaces §§11.2, 12.2, 12.3, 13.1, 13.3, 13.5 | open head | yes | 13.3(a), (b) and 13.5 are outlined there, as the Conventions say |
| Conventions | ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 3.3, 4.3, 5.1, 7.1, 7.2, 10.3 | open head | yes | shift_c(x)_a = x_(a−c); disc at θ + δ⌈(a − θ)/δ⌉ |
| Conventions | ContinuousRankLatticesAndFiltrationsPartII §§7.2, 8.2 | open head | yes | 8.2(d): actions by rank-preserving automorphisms |
| Conventions | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | |
| Conventions | ArakelovGeometryAndAbelianHeights §1.3 | main | yes | named to tell the two notions apart |
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | open head | yes | ⨆(u_i ⊓ w_i) = ⨅(u_(i+1) ⊔ w_i) |
| 1.2 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2 | open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | open head | yes | (c): CN point for finite-step x, y |
| 1.5 | CATZeroSpaces §§1.1, 3.3 | main | yes | |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | open head | yes | C ⊇ proj_A(B), A closed convex nonempty |
| 1.6 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3 | open head | yes | 1.1(ii) strictness; 1.3(b) val of codirected meets; 1.3(d) completeness |
| 1.6 | ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 3.3 | open head | yes | conditions (1)–(6); (t·x)_a = x_(a/t), 0·x = const_0 |
| 1.6 | ContinuousRankLatticesAndFiltrations §§4.2, 4.3, 4.4 | open head | yes | ν(Q(a, b)) = val(x_a ⊓ y_b), unique; mass val(⊤); images under scaling |
| 1.6 | ContinuousRankLatticesAndFiltrations §§5.1, 7.1 | open head | yes | d² = M + M − 2M; μ_(x∗y) is the image of ν under s + t |
| 1.6 | ContinuousRankLatticesAndFiltrations §11.4 | open head | yes | every ultrafilter, total ranks bounded on a member, val = lim_𝒰 val_i |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, 2.2, and §2.3 in a Check | open head | yes | 2.3 at v = (q, 1): −log abs(q) − 2·log 2 ≤ deg ≤ −log abs(q) + 2·log 2 |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | open head | yes | (a): product formula and determinant law |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 10.2 | open head | yes | |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2, and §2.3 in a Check | open head | yes | |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2, 1.4, 2.2, and §2.3 in a Check | open head | yes | cocycle 1.1(b); split maps 1.2(a) |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | open head | yes | (c) direct sums |
| 2.4 | ArithmeticGaussianGeometries §2.1 | board design | yes | (R1)–(R4), monotone |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, and §2.3 in a Check | open head | yes | jdef(S, S′) = gdef([1 | 1], S ⊕ S′) |
| 2.6 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check | open head | yes | |
| 2.7 | ContinuousRankLatticesAndFiltrations §§3.2, 8.1 | open head | yes | 8.1(b): M(1_⊤, x) = m(x) |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 and Conventions | open head | yes | |
| 3.1 | EntropyProfilesAndGaussianModelsPartII §5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2 | open heads | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 8.1 | open head | yes | ID_deg is defined in the opening of Layer 8 |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | open head | yes | (a): a system read over the base ring |
| 3.2 | ArithmeticGaussianGeometries §2.1 | board design | yes | |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1, 13.2, 13.3 | open head | yes | 13.3(a), (b) with the finiteness the route supplies; see C02 for ldef_r, jdef_r |
| 3.3 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2, 13.5 | open head | yes | 13.5 asks finite-step y and ind n = 0; both present |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | |
| 3.4 | ArithmeticGaussianGeometriesPartII §§5.1, 5.2 | open head | yes | 5.2(a) |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | open head | yes | (a), (b), (c) |
| 4.2 | ArithmeticGaussianGeometriesPartII §§4.1, 5.3 | open head | yes | (N1), (N4), (N5) |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 | open head | yes | |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | |
| 5.2 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5, 10.3 | open head | yes | 10.3: rank((F x)_b) = P(‖x‖Z ≥ b) under the closure conditions |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | open head | yes | (a) |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.2, 1.4, 2.1 | open head | yes | |
| 6.1 | ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §5.1 | board design; open head | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1 | open head | yes | 3.3(a); (C1) |
| 6.1 | ContinuousRankLatticesAndFiltrations §§7.2, 9.1, 10.1 | open head | yes | |
| 6.2 | ArithmeticGaussianGeometries §2.1 | board design | yes | |
| 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | |
| 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5 | open head | yes | 12.2(a): a closed system with a realisation is a place with B = X |
| 7.1 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2, 2.4 | open head | yes | 2.4(b) starts from an injection of all coordinates (C03) |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §§2.1, 2.3 | open head | yes | 2.1(b) holds for directed families, as its text says; 2.3(b) with d(q, x) ≤ r |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2; ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | open heads | yes | |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 | open head | yes | the L² filtrations are the L² points of a shift lattice, a Hadamard space |
| 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2; ContinuousRankLatticesAndFiltrations §5.1 | open heads | yes | |
| 7.4 | LatticeSystemsWithRealScalingAndPlaces §8.2 | open head | yes | isometries of X fixing o |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | open head | yes | |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check | open head | yes | |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | open head | yes | (3): U(sh_ϑ(x)) = scale_(−ϑ)(U(x)) |
| 8.2 | ContinuousRankLatticesAndFiltrations §§11.4, 11.5 | open head | yes | 11.5(b): Sub_N(ι) is the ultraproduct of the lattices of 11.4 |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §§8.2, 11.4, 12.2, 12.4, 13.5 | open head | sections exist with the cited subjects | how they combine is the outlined route |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 | board design | sections exist with the cited subjects | as above |

**Pinned declarations opened.** Thirteen of Mathlib and one of Tau Ceti that the README cites outside 1.6 (`IsModularLattice`; `MeasureTheory.exists_le_setAverage`; `Real.le_sqrt_of_sq_le`; `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`; `Real.binEntropy` and its four lemmas; `ProbabilityTheory.gaussianReal`; `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`; `tsum_eq_iSup_sum`; `TauCeti.Probability.integral_sub_pow_four_gaussianReal`, value 3·v²), and the five of 1.6 named in C01, with their hypotheses. No pinned declaration states a target of this roadmap.

**Source locators opened (AAC26).** MDD/InfLeOfRightLeInfLeOfLeftLe.lean (1.1); FH/MaxLeRange.lean (1.3, 7.2: the two halves, the bound ‖disc°‖ ≤ ‖·°‖ + δ, the function −D_ν − (Λ/2)‖·°‖²); FH/MetricSpaceMemElimFixData.lean (1.4 in full generality; 1.5(a) and the m-set bound for coordinate partitions of the mixed alphabet, as the README says); LDP/WordMatrices/SignIdentityWittVectorCondition.lean (1.6: the limit of lam_J⁻¹·y_J, pairings, first moments, convolution, distances); MDD/DegBound2.lean (2.5 with 4·card ι); MDD/Row.lean (2.7(c) with 160·R²); FH/StepBound.lean (1.2(a), and (d) with χ ≥ 0 on the values of y, as the README says); LDP/PrimeWeightedDegrees/HpSumLeSum2.lean (the constants (3 + 4·3^(1/2))·π and 96); FH/GaussianReal.lean (the fourth moment); LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean (existence of the data of 8.2 under lam_J → ∞ and lam_J² ≤ c·log u_J along an ultrafilter below the cofinite filter, with scale lam_J·log u_J); LDP/WordMatrices/WordDiag.lean (words, their order, shifts and the functional r_φ of 8.1); MDD/ScalarColumnImage.lean (the data and six properties of 8.2). Each agrees with what the README attributes to it.

## Not verifiable

- **Layer 8 beyond its Checks.** The routes of 8.1 and 8.2 are outlines, as the Conventions say. I checked the two Checks of 8.1, the boundedness step, the computation of the local rank in 8.2, that every cited section exists with the subject named, and the statement of 8.2 against the source field by field. I did not verify (r5)–(r7), nor that the limits of (v) and (vi) are the pairings of the place.
- **Two suppliers exist as designs on the board only.** ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3 were read in their accepted designs; both are earlier in the merge order. If their section numbers change when they are packaged, the citations here must follow.
- **The other source files.** Of the roughly 40 files of AAC26 the README names, twelve were read; the locators of 2.1–2.4, 2.6, 3.1–3.4, Layer 4, 6.1, 6.2, 6.4, 7.1, 7.3 and 7.4 into the remaining files were not opened this round, and their mathematics was recomputed from the README.
- **Elaboration.** I ran no Lean.
- **SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4** (Boundaries with neighbours, a comparison only): the sections exist at its open head with the subjects named; the comparison itself was not checked.

## Source issues

- none

## For the human reviewers

- Scope: the constants κ, 24·log 24 and the factor 3 with 18·C₀ + 33, and the statements on every rich or every coordinate alphabet, are the roadmap's own sharpenings of statements AAC26 carries with (3 + 4·3^(1/2))·π, 96, 5 and the mixed alphabet (README lines 57, 666, 754, 904).
- Licence: `IsOnGrid` and `boxDefect` of `Suggested.lean` have, under other names, the bodies of two definitions of AAC26 (MDD/ScalarColumnImage.lean, AAC26 lines 22–23 and 29–31); the manifest records the source as Apache-2.0, and I did not read its licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "57b9d5bc98d932d21c599c575d61ea039c70f373", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
