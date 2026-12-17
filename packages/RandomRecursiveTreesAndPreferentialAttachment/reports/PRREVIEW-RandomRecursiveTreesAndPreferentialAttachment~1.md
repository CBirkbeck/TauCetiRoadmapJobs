# Review of RandomRecursiveTreesAndPreferentialAttachment (pull request #6678 at 3b449c5)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated formula, constant and convention was recomputed (weights and normalisation, the restaurant projection, the insertion coupling, the negative binomial counts, the limiting degree law, the depth generating function, the speed equation), the finite combinatorial claims were enumerated exactly through six edges, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and two format notes, none blocking, and one question on a page range. Two points are left to the human reviewers: the general-parameter theorems rest on the README's own routes rather than on a source that states them, and the linked prior Lean repository was not opened.

## C01 — The *Needs* line of §5.3 omits two BranchingRandomWalks sections that its route uses

An implementer reading only the *Needs* line of §5.3 (line 653) would not know that the lower bound depends on the extinction layer and on the generation minimum. The route says "Its offspring mean is infinite, every generation is present" and uses "attained minima `M_k`"; these are `mean` and `Extinct` of BranchingRandomWalks §1.4 and `minimum` of BranchingRandomWalks §2.3, and the supplier contracts further down (lines 729–730) already say so. The line lists only BranchingRandomWalks §1.1, §§2.1–2.2 and §5.3. Adding §1.4 and §2.3 to that line makes the two places agree.

## N01 — The README writes its mathematics in TeX delimiters

Inline `$…$` and display `$$…$$` are used throughout (several hundred formulas, from line 4 on, with `\frac`, `\operatorname`, `\begin{cases}`). The house style is Unicode with ASCII in code spans and indented code blocks for displays. Nothing mathematical changes.

## N02 — `Suggested.lean` imports two other roadmaps' modules

Lines 10–11 import `TauCetiRoadmap.ExchangeablePartitions.Suggested` and `TauCetiRoadmap.BranchingRandomWalks.Suggested`; the stated rule is Mathlib and `TauCeti.*` modules only. The module docstring says why (the carriers `Part`, `FollowsSeating`, `Mass`, `Address`, `Environment`, `speedSet` live there), both suppliers are on main, and the file elaborates only once those two modules are built. No change is asked for; it is recorded because the file cannot be elaborated in isolation.

## Questions for the author

- [KP] is cited as "pp. 118–120" of Probability Surveys 13 (2016), 89–155 (README line 144). In arXiv v5 of the paper, Proposition 3 is on p. 27 and Remark 11 and the proof on pp. 28–29; with the journal starting at p. 89 that would suggest pp. 115–117 if the pagination runs parallel. Were the pages read from the published file? The journal copy linked in the references timed out when fetched, so the printed pages could not be read; the proposition and remark numbers agree with arXiv v5.

## Verified sound

Adversarial table (values computed by hand unless marked "enum": exact enumeration of all histories with rational arithmetic, n ≤ 6).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `tree_spec` | n = 0; prefix (0,1) | n=0: degree 0, depth 0, dist 0. (0,1): degrees 1,2,1 = children + [i≠0]; depths 0,1,2 | holds | none |
| 1.2 weights, `FollowsGrowth` | n ≥ 1 total; n = 0; (1/2,0), (1/2,1/2), (1/2,−1/4) at n=1 | total θ+nβ+nα = n+θ; root weight θ+α·d₀ ≥ θ+α > 0; attach-to-0: 1/2, 2/3, 1/3; n=0 ratio 0/0 at θ=0 | Checks true; forced step needed | none |
| 1.2 `affine_degree` | δ > −1, root and nonroot | root (d₀+δ)/(2+δ), nonroot (d+1+δ)/(2+δ), n+θ = (2n+(n+1)δ)/(2+δ); denominator > n−1 ≥ 0 | identity holds for every history | none |
| 1.2 `uniform_stem` | n = 0,1,2,3 | ∏ₖ₌₁ⁿ⁻¹ 1/(k+1) = 1/n!; n=0 gives 1 | holds | none |
| 2.1 `branch_weight`, `branches_law` | m=2 at (1/2,0); n=3 one block, five parameter pairs (enum) | mβ+(m−1)α = m−α; join 3/4 (wrong model 1); one-block mass 3/8, 1/3, 4/7, 5/54, 1/5 = (1−α)(2−α)/((1+θ)(2+θ)) | agrees with supplier `seating` and EPPF | none |
| 2.1 [KP] parameters | A=β/α, B=θ/α against KP a=1/(1+A), θ=B/(1+A) | a = α, θ_KP = θ; B > −1 ⇔ θ > −α; Prop 3 assumes both positive, Remark 11 extends to B > −1 | README sentence true | none |
| 2.2 `insertChild`, `cycles_spec` | prefix (0,1,1); all prefixes n ≤ 6 (enum) | (0,1,1) ↦ 0→2→1→0; postcomposition gives 0→1→2→0; n!, n! distinct permutations; cycles = branches for all 873 prefixes | bijection and block identity hold | none |
| 2.3 `shares`, `branch_limits` | first mass; junk value of real `tsum` | Beta(1−α, θ+α): Beta(1,1) at (0,1), Beta(1/2,1/2) at (1/2,0); `shares` finitely supported, both limits sum to 1 a.s. so sums are genuine | holds; index test matches supplier `discovery` | none |
| 3.1 `race` | rates 1,2; singleton index set | density rᵢe^{−rᵢt}∏rⱼe^{−rⱼ(t+yⱼ)} = (rᵢ/R)·Re^{−Rt}·∏rⱼe^{−rⱼyⱼ}; mass 1/3; singleton: Exp(r)⊗δ₀ | holds | none |
| 3.2 `events_law` | t=0; b=α=1, t=log 2; k=0 | p=1 gives δ₀; masses 2^{−(k+1)}; P(N=0)=e^{−bt}=pʳ; library law counts failures, shape r, success p | convention matches pin | none |
| 3.2 `epoch_limit`, `events_tail` | mean, variance, k=0 | ΣE Xᵢ = log k/α + O(1), Σ1/rᵢ² < ∞; E Z_k = ∏eᵘ/(1+u), log factor ∈ [0,u²/2]; k=0 term is 0 < 1 ≤ z | holds; Doob bound valid (submartingale) | none |
| 3.3 `birthField`, `chronology` | seed, root's second child, first child of [1] | times 0, S_{∅,1}, S_{[1],1}; ranks 0,1 for ∅,[1]; slot at epoch 0 in every row gives [1],[1,1],… all at time 0 | conventions consistent with supplier `Present` (slot k ↔ letter k+1) | none |
| 3.4 `embedding` | n=1 wait at (0,1), (1/2,0) | total rate n+θ: 2 and 1; τₙ = S_{n−1} under rates 1+θ+k, so τₙ − log n converges; [C] 13.2 uses unit rate per corner, here 1/2 | holds | none |
| 3.5 `personal_clocks`, `yule` | n=1; i=n; (0,1) | d₀(1)=1+N(0)=1, d₁(1)=0; rates 1 then 2,3,…; P(N=k)=e^{−t}(1−e^{−t})ᵏ = NB(1,e^{−t}) | holds | none |
| 4.1 `frequency_spec` | α=0, α=1/2, k=0,1 | p₀=1/(2−α); ratio (β+αk)/(2+αk); 2^{−k−1}; 2/3, 1/6 = 4/((k+1)(k+2)(k+3)) = 2·B(k+1,3); w₀p₀ = 1−p₀ | matches pin Yule–Simon mass at k+1 and [C] Thm 13.6 | none |
| 4.1 `empirical_degrees` | prefix (0,1) | leaf fraction 1/3 with root, 1/2 without; mean increment balances to pₖ(1+wₖ)=wₖ₋₁pₖ₋₁ | holds | none |
| 4.2 `reinforced_degrees` | (1/2,0); bound for i ≥ 1 | seed rates 1/2 and 1/2; dᵢ(n)=k ⇒ k ≤ Wᵢe^{α(τₙ−τᵢ)}; P(Wᵢ ≥ εiᵅ) ≤ A_q ε^{−q} i^{−αq}, summable for q > 1/α | route sound | none |
| 4.3 `constant_degrees` | θ=2; θ=1; rate function at η=0 | max(2, 1.4427)=2; 1/log 2; E z^{dᵢ(n)}=∏(1+(z−1)/(j+θ)); r−I = 1−c·log 2 > 0 | holds; root included | none |
| 5.1 `depth_pgf` | n=0, n=1; z=2, −1/3, five parameter pairs, n ≤ 4 (enum) | n=0: z; n=1: z(θ+α+βz)/(1+θ); P(H₂=2)=1/3 at (1/2,1/2); enumeration equals product exactly | holds | none |
| 5.1 `depth_clt` | mean, variance, parameter range | Σβ/(j+1+θ) = β·log n + O(1); β/(1+θ) < 1 since 1+θ > β | holds | none |
| 5.2 `birth_transform` | α=0; s=α; s ≤ 0; b=β, s=1 | Σ(b/(b+s))ᵏ = b/s; term ~ k^{−s/α} diverges for s ≤ α; ∞; m(1)=β/(1−α)=1 | matches supplier `m` (weight e^{−tx}) | none |
| 5.2 `speed_equation` | c=β; critical point; α=0, α=1/2 | f(β)=−1, f′=log(c/β)>0; g′=0 at s=c+α, g=1/c; c=e; c=1/(2γ)≈1.79556 with γe^{1+γ}=1 | holds; equals supplier `speedSet` supremum | none |
| 5.3 `height_limit` | depth-k moment; s=c+α | (1+(θ+α)/(s−α))(β/(s−α))^{k−1}; β/c = e^{−s/c}; supplier speed theorem allows infinite mean | holds; agrees with [C] Thms 10.6, 13.7 | none |
| C01 (5.3 *Needs*) | supplier sections opened | `mean`, `Extinct` in BranchingRandomWalks §1.4; `minimum` in §2.3; both used by the supplier's speed theorem | omission confirmed | add two sections |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExchangeablePartitions §1.1 | yes | yes | `Part`, `restrictPart`, `blocks`, `sizes` |
| 2.1 | ExchangeablePartitions §3.1 | yes | yes | `seating`, `FollowsSeating`, range 0 ≤ α < 1, θ > −α |
| 2.3 | ExchangeablePartitions §§2.1–2.3 | yes | yes | `rankMass`, `empirical`, `HasFrequencies`, recovery for invariant laws |
| 2.3 | ExchangeablePartitions §3.1, §3.3 | yes | yes | uniqueness, exchangeability, `discovery`, `gem`, `poissonDirichlet`, zero dust |
| 3.3 | BranchingRandomWalks §1.1 | yes | yes | `Address`, `Family`, `Environment`, `Present`, `position` |
| 5.2 | BranchingRandomWalks §2.1, §5.1 | yes | yes | `intensity`, `m`, `speedSet` |
| 5.3 | BranchingRandomWalks §1.1, §§2.1–2.2, §5.3 | yes | yes | `fieldLaw`, `lintegral_population_exp`, `speed`; §1.4 and §2.3 also used (C01) |

- Source locators checked against the text: 24 in [C] (Definitions 10.1, 13.1; §10.1.1; Theorems 10.1, 10.4, 10.6, 13.4, 13.6, 13.7; Propositions 10.3, 10.5, 11.1, 11.5, 11.12, 13.2, 13.3; Remark 10.1; §12.2.2), 2 in [KP] (arXiv v5 lines 1727, 1766), 1 in [H] (p. 259, (8.2.2), line 13354).
- Library declarations opened at the pin: 21 (the 15 names of "From Tau Ceti", `renewalCount`, `negativeBinomialMeasure`, `yuleSimonMeasure`, Mathlib `expMeasure`, `Real.tendsto_harmonic_sub_log`, `TendstoInDistribution`); all exist, and the conventions of the negative binomial law, the Yule–Simon law and the renewal count were read.
- Cross-roadmap citations resolved: 7 rows above, all on main.
- Dependency check: `depcheck: 37 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RandomRecursiveTreesAndPreferentialAttachment/Suggested.lean`, 27 `sorry` warnings, no error. One-tactic probe (`rfl`, `simp`, `infer_instance`, `norm_num`) closed none of the 27 theorems. `#check @name` for all 62 declarations compared with the README: every theorem carries its hypotheses explicitly; nothing changed.
- Duplication by object at the pin: Tau Ceti has the law of the minimum of independent exponentials (`map_min_expMeasure`), not the joint winner–time–residual identity of §3.1; no recursive-tree, pure-birth or restaurant declarations found.
- Downstream use: restaurant projection and branch limits (Summary, second paragraph), 5 clauses: growth law → §1.2; partition of branches → §2.1; seating rule → ExchangeablePartitions §3.1; GEM/PD laws → ExchangeablePartitions §3.3; ℓ¹ limits → §2.3. Stated in Lean (`branches_law`, `branch_limits`).
- Downstream use: independence of genealogy and holding times, 4 clauses: clock field → §3.3 with BranchingRandomWalks §1.1; ranks → §3.3; product law → §3.4; race → §3.1. Stated (`embedding`). Height limit, 4 clauses: depth → §1.1; constant → §5.2; speed → BranchingRandomWalks §5.3; transfer → §3.4. Stated (`height_limit`).

Overlap check: read ExchangeablePartitions, BranchingRandomWalks, GrowthFragmentationSpinesAndIntrinsicArea (main), CriticalBranchingRandomWalks, SelfSimilarFragmentations, BranchingRandomWalkStoppingLines, GrowthFragmentations, RandomGraphConnectivity (open), and PolyaUrnsAndExchangeableSequences, ContinuousTimeMarkovChains, StablePopulationTheory (named in the scope); nothing shared. The cycle-partition law of ExchangeablePartitions §3.2 is cited as that roadmap's; the coupled permutations of §2.2 are new here.

Source independence: 27 locators and 5 further passages (routes of §3.1, §3.2, §4.3, §5.1, §3.4) compared with 3 sources, none shared; largest share [C], 14 of 18 citation sites; contents compared with [C] Chapters X–XIII: independent ([C] is arranged by model, the layers by object across one two-parameter family). [D] could not be read.

Research link: Layers 2, 4 and 5 generalise to linear weights the theorems that [C] attributes to Devroye–Lu (maximal degree), Pittel (height) and Móri (persistent leader), and the restaurant correspondence of Kuba–Panholzer (2016), Proposition 3; rests on the README's citations and on [C] and [KP] as read.

## Not verifiable

- [D] Drmota, §§1.3.1–1.3.2, pp. 13–14, and §6.1.1, pp. 239–240: the book resolves only to a paywalled page; both are comparison citations.
- [KP] printed pages 118–120: the journal copy timed out; proposition and remark numbers checked in arXiv v5.
- Ownership against the linked repository of prior Lean work was not checked (not a roadmap; not opened).

## Source issues

- none

## For the human reviewers

- Scope: the theorems of §§4.1–4.3 and §5.3 at general `(α, θ)` are not cited to a source stating them; the README gives its own routes. [C] (arXiv lecture notes, v1) states the cases `(0,1)` and `(1/2,0)`.
- Licence: README "Prior Lean work" (lines 683–699) links the pull request author's repository `random-trees-lean` at `3fe0ebb`; it was not opened, so `Suggested.lean` was not compared with it and its licence was not read.
- Not tested: [D] (2 of 18 citation sites) was not read; wording and arrangement were not compared with it.
