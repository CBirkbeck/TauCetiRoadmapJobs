# Review of SelfSimilarFragmentations (pull request #6545 at 34332f6)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every Check, formula and headline statement that could be recomputed was recomputed (the exponent `Φ`, its agreement with the sample rates, the triplet identity, the lifetime moments, the extinction constants, the clock conventions against the Lamperti supplier) and all agree between the README, `Suggested.lean` and the suppliers on main; the locators into the three readable sources are exact. There are one small correction and three format notes, none blocking. One thing is left for a human: 21 of the 28 source locators point into Bertoin's 2006 book, which could not be read legally, so those locators and the comparison of wording and arrangement with that book were not tested.

## C01 — The reference entry for [SS] promises equations (8)–(9), but no section cites them, although §5.1 states exactly those two formulas

A reader of §5.1 is given only the book [B] for the exponent `Φ` and the jump measure `J`, and the book is the one source of this roadmap that is not openly readable. The same two formulas are in the open article: [SS] p. 337 gives the killing rate `k = c + ∫(1 − Σ s_j) ν(ds)`, the Lévy measure `e^{−x} Σ_j ν(−log s_j ∈ dx)` as (8), which is the measure `J` of §5.1, and `Φ(q) = c(q+1) + ∫(1 − Σ s_n^{q+1}) ν(ds)` as (9). The reference list (line 937) names "equations (8)–(10)", while the body cites only (10) (§5.3) and Corollary 2 (§§5.2, 6.2).

Adding "[SS] (8)–(9), p. 337" to the route line of §5.1 (line 588) would make the reference entry true and give the target an open locator.

## N01 — Mathematics is written with TeX delimiters throughout the README

About 900 inline `$…$` spans and the `$$` displays (from line 5 on) render as raw TeX on the project site. House style is Unicode, with code spans or indented code blocks for formulas; `$\alpha\in\mathbb R$` becomes `α ∈ ℝ`, and a display becomes an indented block.

## N02 — `Suggested.lean` imports two other roadmaps' modules

Lines 16–17 import `TauCetiRoadmap.ExchangeablePartitions.Suggested` and `TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested`; the project's rule is that a roadmap's Lean file imports only Mathlib and `TauCeti.*` modules. The statements do need `Part`, `Mass`, `IsDislocation`, `splitLaw`, `lamperti` and the like from those files, and both suppliers on main import roadmap modules the same way, so this is recorded for whoever settles that convention rather than asked of this file alone.

## N03 — Twenty-three declarations of `Suggested.lean` are not named in the README

For example `clock_line`, `timeChange_mass`, `timeChange_measurable`, `frozen_spec`, `phi`, `tagJumps`, `sample`, `firstSplit`, `residual`, `project`. Their statements are all in the prose (§§1.1, 2.4, 3.1, 4.1, 5.1), so a name in parentheses at each would let a reader match prose to signature, as is done for the other fifty-two.

## Verified sound

Adversarial table (values computed on each side).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 path description, Check | pair split at u vs u+1 | observed rows at u: `u` vs `⊤`; `min(S,u)`: `u` vs `u` | Check true, separates the wrong model | none |
| 1.1 `atTime`, `asPart` | diagonal, `S_ij = 0`, `⊤` | `t < ⊤` reflexive; `S_ij=0` gives apart at 0; `Setoid` `⊤` = one block, `⊥` = equality | conventions agree with README | none |
| 1.2 `simultaneous`, `pre_split_bound` | row law ρ; `S_ij = 0`; top of support t* | mass `ρ((t,∞])` càdlàg; `ρ((t*,∞]) = 0` ⇒ no sample above t*; bound `ρ([S_ij,∞]) > 0`; vacuous at 0 | true | none |
| 1.2 `restart`, `Branches` | mass x block, α; split pair; x = 0 | new time `x^{−α}·v`, i.e. speed `x^α`; split pair: `0 = (S−t)^+`; zero block is a singleton, factor unused | matches index convention | none |
| 1.3 `size_bias`, Check | (1/2,1/4,1/4); (1/2,1/4,0,…) | P(mass 1/4) = 1/4+1/4 = 1/2; P(mass 0) = 1 − 3/4 = 1/4 | Check true | none |
| 1.3 `pool`, `IsRanked` | `s_i = 0`, α < 0 | factor `s_i = 0` kills the entry whatever `0^α` is; time `s_i^α u` | agrees with [R] Def. and README display | none |
| 2.1 rates, Check | state {{0,2},{1,3}} | two exits at `a_2(⊥)` each; four singletons needs two blocks at once: rate 0 | Check true | none |
| 2.2 Poisson construction, Check | `κ = δ_⊥`, n ≥ 2 | visible marks `n·λ_n = n`; splitting marks only at label 0: rate 1 | Check true; `DrivenBy` excludes a never-separating wrong path | none |
| 2.3 `rates_of_homogeneous`, `homogeneous_of_rates` | `κ = 0` | constant path, all limits 0, `IsDislocation 0` holds; uniqueness uses `κ{⊤} = 0` in `IsDislocation` | true | none |
| 2.4 `first_split_law`, `sampled_genealogy` | `κ = δ_⊥`; n = 1 | `λ_n = 1 > 0`, star with probability 1; n = 1: `{{0}}` once | Check true; `κ ≠ 0`, `2 ≤ n` in scope | none |
| 3.1 `IsLine`, Check | stop `B_0(s)` at s, rest at s+1; stop only label 0 | first: `j ∈ B_i(L_i) ⇒ L_j = L_i` in both cases; second: `j ∈ B_0(s)`, `L_j ≠ s` | Check true, negative control fails as stated | none |
| 3.1 `frozen`, `L ∧ u`, `L + u` | `L_i = ∞`, `S_ij = ∞` | `⊤ − ⊤ = 0`: singleton; `L∧u`: `L_j < u < S_ij` forces `L_i = L_j` | true | none |
| 3.2 `extended_branching` | constant line t; `L ≡ ∞` | reduces to `Branches`; `L ≡ ∞`: both sides all-zero residual | consistent with 1.2 | none |
| 4.1 clocks, Check | mass 1/2 for 3 units, β = ±1 | `3·(1/2)^{−1} = 6`; `3·(1/2) = 3/2`; index α+1 halves the speed: factor 2 | Check true, sign of β pinned | none |
| 4.1 `timeChange_add` | β = 0; substitution `t = A(r)` | `C_0`: live set has mass > 0, `A(S) = S`; `∫ m^{−δ}·m^{−β} dr` | true on regular paths | none |
| 4.2 `timeChange_frag` | block x, copy mass M | `∫_0^u (xM(x^α r))^{−β} dr = x^{−(α+β)} ∫_0^{x^α u} M^{−β}` | index α+β | none |
| 4.3 classification | `(c,ν) = (0,0)`; inverse | constant law at every α; `C_α C_{−α} = id` on regular paths gives uniqueness | true; Check true | none |
| 4.3 `sampled_all_indices` | α > 0, small blocks | `A_i(S_ij) ≤ S_ij·b^{−α} < ∞` by the pre-split bound b | pairs still separate, order along a row kept | none |
| 5.1 `exponent_spec` | n ≥ 2; n = 1; q > 0 | `Φ(n−1) = cn + ∫(1 − Σ s_i^n) = λ_n`; `λ_1 = 0 ≠ k`; `Σ s^{q+1} ≤ s_0^q < 1` off e | true | none |
| 5.1 `tag_triplet` | pinned `laplaceExponent` | `k + cq + ∫ Σ s_i(1 − s_i^q) ν = c(q+1) + ∫(1 − Σ s_i^{q+1}) ν` | equals Φ | none |
| 5.1 Checks | shattering rate 1; erosion rate 1 | `k = 1, J = 0`; `Φ(q) = 1+q`, `λ_2 = Φ(1) = 2` | Checks true | none |
| 5.2 `tag_lamperti` | supplier `clock`, `exponential` at power −α | driver `z = −ξ`: weight `e^{−αz} = e^{αξ}`, as [SS] Cor. 2 | sign correct | none |
| 5.3 `tag_moments`, Check | binary equal splits, α = −1; m = 0; erosion | `Φ(q) = 1 − 2^{−q}`: 2, `2/(1/2·3/4) = 16/3`; empty product 1; erosion `m!/(m+1)! = 1/(m+1)` (uniform) | Check true | none |
| 6.1 `no_dust_iff` | k > 0; k = 0, α ≥ 0; k = 0, α < 0 | `ζ ≤ δe^{max(α,0)} < t` with positive probability; `ζ = ∞`; `ζ ≤ t/2 + e^{αξ_{t/2}} ζ'` | both directions hold | none |
| 6.1 `dust_regular`, `dust_expected` | t = 0; fixed t | `S_01 > 0` gives `T > 0`; `E D(t) = P(m_0(t) = 0)` by size bias | true | none |
| 6.2 `extinction_moments`, `extinction_tail` | −α ≤ 2; −α > 2; series | Jensen exponent `(−α/2)Φ(1)`; `Y_0^{−α} ≤ Y_0^2`; `∫ m s^{m−1} e^{−bs} = m!/b^m`; `Σ 2^{−m} = 2` | constants correct | none |
| 6.2 Checks | erosion c = 1, α = −1; shattering | new time `1 − e^{−u}`, `D(t) = min(t,1)`, `T = 1 ≤ m!`, b = 1; shattering: `T ~ Exp(1)`, `m! ≤ m!·2^m` | Checks true, bound holds | none |

Supplier citations of the sections (all new).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.1, 2.2 | ExchangeablePartitions §1.1 | yes | yes | restrictions, cylinders, matrix σ-algebra |
| 1.2, 1.3, 5.1 | ExchangeablePartitions §§2.1–2.3 | yes | yes | ranking, paintbox, frequency recovery, joint law |
| 2.2, 2.3 | ExchangeablePartitions §4.1 | yes | yes | extension from nontrivial cylinder rates |
| 2.3, 4.3, 5.1 | ExchangeablePartitions §4.3 | yes | yes | `Admissible`, `dislocation`, rate formula for n ≥ 2 |
| 2.4, 4.3 | ExchangeablePartitions §5.2 | yes | yes | `λ_n > 0`, `splitLaw`, cylinder identity |
| 2.4, 4.3 | MarkovBranchingTrees §§2.1–2.2, 3.1 | yes | yes | `IsFamily` existence and uniqueness, `Clusters`, `labelled` |
| 2.1, 2.2 | ContinuousTimeMarkovChains §2.2 | yes | yes | unique Q-matrix of a right-continuous finite semigroup |
| 1.2, 1.3, 5.1 | SkorokhodSpace §1.4 | yes | yes | separable `E`; evaluations, dense-set determination |
| 5.1 | SkorokhodSpace §4.4 | yes | yes | unique càdlàg Lévy law with given time-one law |
| 5.1 | InfinitelyDivisibleLawsAndTriangularArrays §3.2 | yes | yes | existence and uniqueness of the triplet |
| 5.1 | LevyProcesses §§3.1–3.2 | yes | yes | four-condition monotonicity criterion; Laplace exponent |
| 4.1, 4.2, 5.2 | PositiveSelfSimilarMarkovProcesses §1.1, §§2.1–2.3 | yes | yes | lifetime, inversion, substitution, composition, all real powers |
| 5.1, 5.2 | PositiveSelfSimilarMarkovProcesses §§4.1, 4.3 | yes | yes | kill law, geometric path; forward theorem only for positive power, as the README says |

Dependency check output: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`.

Overlap check: read ExchangeablePartitions, PositiveSelfSimilarMarkovProcesses, GrowthFragmentations (and GrowthFragmentationSpinesAndIntrinsicArea, MarkovBranchingTrees); nothing shared. ExchangeablePartitions leaves Poissonian dynamics and self-similar time changes outside its scope; no open pull request states a partition-valued fragmentation process.

Downstream use: classification at each index (README summary, §4.3), 5 clauses: path space → §1.1; index-α branching → §1.2; admissible pair → ExchangeablePartitions §4.3; homogeneous rates → §2.1; change of index → §§4.1–4.2. Stated in Lean, elaborates.
Downstream use: law of the tagged fragment and its lifetime (summary, §§5.1–5.3), 5 clauses: tagged mass → §1.2; driver → §5.1 with Tau Ceti `LevyTriplet`, `IsLevyProcess`; killing and Lamperti map → PositiveSelfSimilarMarkovProcesses §§4.1, 2.1–2.3; lifetime → §5.2; moments → §5.3. Stated in Lean, elaborates.
Downstream use: extinction bound at negative index (summary, §6.2), 4 clauses: last separation → §6.1; characteristics → §4.3; exponent `Φ(1)` → §5.1; nonzero pair and α < 0 → hypotheses of the statement. Stated in Lean, elaborates.

- Source locators checked against the text: 7 of 28 ([SS] Corollary 2 p. 337, (10) p. 338, used three times; [H] Proposition 12(i) pp. 268–269, Proposition 14(i) p. 272, (30) p. 269; [R] Proposition 6 pp. 9–11); all agree.
- Library declarations opened at the pin (Tau Ceti f98bd9c): 19, among them `LevyTriplet`, `HasLevyTriplet`, `laplaceExponent`, `IsPoissonRandomMeasure` and its `restrict`, `Measure.poissonLaw`, `nnvolume`, `Cadlag.ofFun`, the two moment-determinacy theorems, `IsLevyProcessInLaw.map_path_eq`, `ExchangeableLaw.existsUnique_mixingLaw`, `exists_isProjectiveLimit_of_countable`; Mathlib `strong_law_ae`, `Measure.infinitePi`. All exist in the files the README names.
- Cross-roadmap citations resolved: 22 section citations in 7 roadmaps on main, all found.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (34 theorems). One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 34. `#check` of all 75 declarations: every binder present, nothing changed.
- Headline theorems (classification, extended branching, change of index, sampled genealogy at every index, tagged fragment, lifetime moments, dust criterion, extinction bound) are all stated; none is declared not statable.
- Pull request text read against the head: 17 sections, 34 theorems, seven suppliers on the base, only this folder changed; all as stated.

Source independence: 8 passages compared with 3 sources ([SS], [H], [R]), none shared; largest share [B], 21 of 28 locators; the text and contents of [B] could not be read, and the README's own page locators into it are not monotone across layers (Layer 1 pp. 135–145, Layer 2 pp. 117–125, Layer 5 pp. 135–138).
Research link: Layers 2–5 are the classification and tagged-fragment theory of Bertoin (2001–2002, book 2006) and Berestycki (2002); Layer 6 gives the extinction results of Haas (2003). The README's downstream section points to genealogical trees of fragmentations at negative index; rests on the README and on [SS], [H], [R] as read.

## Not verifiable

- [B] Theorem 3.2 p. 135, Proposition 3.6 p. 144, Definition 3.3 p. 145 (§1.2): the book has no legal open copy; the publisher's page is not open.
- [B] Definition 3.2, Lemmas 3.4–3.5, (3.3), pp. 119–123 (§2.1); Lemma 3.3 pp. 117–118 and Proposition 3.3 pp. 124–125 (§2.2); Propositions 3.2–3.3 (§2.3): same.
- [B] Definition 3.4 p. 147 (§3.1); Lemmas 3.13–3.14 pp. 146–148 (§3.2): same.
- [B] §3.3.2 and Theorem 3.3 pp. 149–150 (§§4.1–4.3): same.
- [B] Theorem 3.2 and Lemmas 3.8–3.10 pp. 135–138 (§§5.1, 6.2); Corollary 3.1 p. 151 (§5.2): same. The formulas of §5.1 and the statement of §5.2 were confirmed in [SS] instead.
- [B] §1.3.2 p. 41 and Corollary 3.2 pp. 151–152 (§6.1): same; the criterion itself was rederived.

Automatic checks set aside as false positives: the words "so far" in §3.2 ("the history revealed so far") describe the mathematics, not the state of the text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [B] (Bertoin, *Random Fragmentation and Coagulation Processes*, 2006) carries 21 of the README's 28 source locators and could not be read: its locators, and the wording and arrangement comparisons against it, were not checked.
