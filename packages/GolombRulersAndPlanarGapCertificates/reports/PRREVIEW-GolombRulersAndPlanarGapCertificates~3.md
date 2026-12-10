# Review of GolombRulersAndPlanarGapCertificates (pull request #5288 at 066ed98)

**Verdict:** needs changes

**Summary.** Changes are needed: one Lean target is false (the prefix-selection equivalence of §3.2 fails at `p = 2`, `G = 1`, `I = {3}`), the "all-planar" largest-gap minima are supported only for Singer's sets, the finite targets of Layer 4 rest on large unpublished searches that the text specifies as solver interfaces, and `Suggested.lean` does not build at the head because the branch's pins predate the Sidon modules it imports. There are eight small corrections and five format notes. The general mathematics I could recompute (the ledger identity, the Hall route, the centre, the cuts, gap division, the three exact coefficients, the three score certificates, the two-window constants) is correct. Scope and licence questions are left for the human reviewers.

## R01 (P1) — `Suggested.lean` does not build at the head: its three Tau Ceti imports do not exist at the branch's pins

An implementer who checks out this head cannot elaborate a single statement, and nothing in the file has been tested against the library the roadmap will be merged with. The branch's `lake-manifest.json` pins Tau Ceti at `358314d` (Lean `v4.35.0-rc3`); at that commit `TauCeti/Combinatorics/` has no `Additive` directory, so `TauCeti.Combinatorics.Additive.Sidon.Basic`, `.Singer` and `.SidonNumber` are bad imports and the targeted build of `TauCetiRoadmap.GolombRulersAndPlanarGapCertificates.Suggested` exits with an error. The branch's merge base with main is `c994070` (28 October 2026), 3225 commits behind; the branch's tree does not contain `TauCetiRoadmap/SidonSetsAndLinearEquations/` either, the supplier every layer cites.

Main pins Tau Ceti at `f98bd9c` (Lean `v4.37.0-rc1`), which has all five modules (`Sidon/Basic.lean`, `ErdosTuran.lean`, `SidonNumber.lean`, `Singer.lean`, `UpperBound.lean`) with the declarations the README names. The smallest change: merge main into the branch and re-elaborate the file under main's pins. I could not elaborate it at either pin in this review, so whether it survives the two toolchain steps is untested.

## R02 (P1) — `primeChainClosed_iff_prefix_selection` is false: the right-hand side does not see elements of `I` outside `[1, G]`

The equivalence is the formal statement of the prefix decomposition that the score certificate rests on, and as written `False` follows from it. In `Suggested.lean` (target 3.2.2) the left side is `I ⊆ Finset.Icc 1 G ∧ PrimeChainClosed p I`; the right side quantifies only over `r ∈ chainRoots p G`, so it constrains only the elements of `I` whose root is at most `G`. Take `p = 2`, `G = 1`, `I = {3}`: `chainRoots 2 1 = {1}`, `I.filter (primeRoot 2 · = 1) = ∅ = rootPrefixWithin 2 1 1 0`, so the right side holds with `m = 0`; the left side fails because `3 ∉ Icc 1 1`. (`I = {0}` fails the same way: `primeRoot p 0 = 0` is not a chain root.)

Move the containment out of the equivalence: assume `hI : I ⊆ Finset.Icc 1 G` and state `PrimeChainClosed p I ↔ ∀ r ∈ chainRoots p G, ∃ m ≤ chainLength p G r, …`. With that hypothesis both directions hold (each `g ∈ I` then has its root in `chainRoots p G`).

## R03 (P2) — The minima `76, 185, 245, 464` are proved for Singer's sets only, but are stated for every cyclic planar difference set

`planar_census_examples_scoped` (target 2.1.8) quantifies over all `D` with `IsCyclicPlanar q D` at `q = 32, 64, 81, 128`, and the README calls the values "all-planar census values" (Conventions, line 64; Worked example 5; Scope). A lower bound over all planar sets of an order needs every such set to be a translate of a unit dilate of Singer's set, that is, uniqueness of the cyclic plane of that order. The README cites no such theorem, and its Scope section lists "a classification of cyclic planar sets" as not treated. The pull request's description says the values were recomputed "over the full multiplier orbit of the Singer set".

I recomputed exactly that: the least largest gap over all unit dilates of one Singer set is 76, 185, 245, 464 at `q = 32, 64, 81, 128` (and 4, 10 at `q = 2, 4`). So the numbers are right for the Singer class. Either state the target and the README's examples for sets equivalent to `TauCeti.singerSet` (translates of unit dilates), or cite, for each of the four orders, a published theorem that every cyclic planar difference set of that order is equivalent to Singer's.

## R04 (P2) — Layer 4's finite targets are outputs of large unpublished searches, and §§4.3, 4.5 and 4.6 specify the searches rather than mathematics

`Suggested.lean` is the test the finished roadmap is held to, so each statement must be one the project is sure of; and a roadmap states mathematics, not computations or certificate formats. Neither holds for these targets: `relaxedCoverMaximum_eleven_and_twelve` (`RelaxMax(11) = 47`, `RelaxMax(12) = 60`), `relaxed_staircase_sixty_one_exclusion`, `singleRunCoverMaximumMarks_thirteen`, `rankedInventory_labelled_planar_gaps` and `labelledHalvingInventory_planar_gaps` (which hard-code the caps `…, 38, 46, 48, 61`), `generic_k129_cap209_exclusion`, `generic_k129_cap210_witness`, `labelled_q128_exactSum_cap211` and `labelled_q256_exactSum_cap418`. Their only support is the manuscript's repository of search records; no refereed source states them. What I could reproduce by brute force is small: `RelaxMax(0…4) = 0, 1, 3, 6, 9` (caps `1, 2, 4, 7, 10`), the 13-mark witness (78 distinct differences, `1…60` once each, 61 absent), and `J(17,28) = 270`, `J(17,29) = 283` with the labelled rows. The exclusions with 11 and 12 gaps and the inventories with `k = 129` and `k = 257` I could not check.

The text around them describes procedures: §4.5 asks for "a complete split-run traversal, with its capacity bounds and an independent prefix traversal" whose "output must state which run partitions were excluded"; §4.3 speaks of a cap that "must not be inserted into the inventory API"; §4.6 of "LP-relaxation and integer-inventory predicates" and dual certificates; the Downstream consumers are "certificate generators" and "exact-cover solvers".

The mathematics of the layer does not need any of this. Keep the general theorems: the short-run transfer of §4.2, "CoverBound `(L, j)` implies `g_(j) ≤ L`", the triangular rows (4.3.1), the weight inequality (4.6.1), the envelope and (4.4.4). State the rank theorems for an arbitrary threshold function `T` under the hypothesis that CoverBound `(T j, j)` holds for each `j`, and `L_max(13) = 60` as the deduction it is: from the witness and the hypothesis that no family with at most 12 gaps covers through 61. Keep the small reproducible values as Checks, and replace the paragraphs on traversals, certificates and solver consumers by the statements they are meant to support.

## C01 — The description says every target "still elaborates at the pin"; at this head's pin none does

The pull request's "Follow-up audit" says "Every target still elaborates at the pin with exactly 96 admissions". At the head the file fails at its import lines (R01). After merging main, say which pin and toolchain the elaboration was run against.

## C02 — The ledger identity and `P + Δ = u(u−1)/2` do not use the Sidon hypothesis

§1.3 says "For a Sidon `A`, prove `r_A(d) ∈ {0,1}` …, hence `P_A(u) + Δ_A(u) = u(u−1)/2`". The identity is `∑ (u−d)(r + 1 − r)` and holds for every finite `A`; so does `k² − N = BOUND − EDGE − LAG − INTERIOR`. For `A = {0,1,2}`, `N = 3`, `u = 2`: counts `(1,2,2,1)`, `P = 2`, `Δ = −1`, `V = 1`, `BOUND = 5`, `EDGE + INTERIOR = 1`, `LAG = −2`, and `5 − 1 + 2 = 6 = 9 − 3`. Sidonness is needed only for `LAG ≥ 0`.

Drop `hA` from `usedLagWeight_add_shortLagDeficit` and `hSidon` from `window_ledger_identity`, and reword the sentence so that the Sidon hypothesis enters at the nonnegativity of `LAG`; the non-Sidon instance above would make a good Check.

## C03 — `ShortArcSupplier` carries no anchor, and its last clause follows from the others

§4.2 insists that a supplier is rotation-anchored and is not a bare infix. In `Suggested.lean` the last clause of `ShortArcSupplier D L x d` (every gap starting at a mark of the closed arc, other than `x + d`, has length at most `L`) is implied by `x + d ∈ D` and `d.val ≤ L`: the gap leaving such a mark ends at or before `x + d`. So the predicate is "a supplier of `d` with `d.val ≤ L`", the hypothesis `hL` of `existsUnique_shortArcSupplier` is not used, and `rotationAnchoredSuppliers_not_all_infixes` holds only because `2 > 1`. Either define the anchored object the prose describes (a gap longer than `L` and the supplier's position in the cut at that gap), or say in §4.2 that after the transfer the anchor is redundant.

## C04 — Some fifteen of the 96 targets ask an implementer for nothing

Decided by reading, since the file could not be elaborated. `gap_division_of_invariant_not_planar` restates `exists_gap_prime_division`; `exists_gap_halving_of_doubling_invariant` is its case `p = 2` and `exists_gap_odd_root` the case `p = 2` of `exists_gap_primePow_division` (with an unused `hd`); `cutAt_excess_identity` is a ring identity that uses none of its hypotheses; `runSupplyCount_eq_one_iff` unfolds a cardinality; `MultiRunCover.mono` is immediate; `jointSixC_exact` is `norm_num`; the first conjuncts of `binaryC2_exact`, `ternaryC3_and_q81_floor` and `characteristicFiveC5_and_q625_floor` are `rfl`; `window_ledger_014`, `window_014_moments`, `atLeastOnce_not_exactOnce_example` and the `611` example mirror README Checks. `relaxedCoverMaximumMarks` is used by no statement.

Mark these as sanity checks or move them to the README as Checks. For the coefficients, the content of (3.5.1) is that the value of the series (3.4.1) at `(p, t) = (2, 11/27)` is `295507/2177280`; I confirm that value, and `152063/1010880` at `(3, 47/120)` and `458299/2615625` at `(5, 11/30)`. Defining `binaryC2` as the bare fraction loses that statement: define the coefficient by (3.4.1) and state the three evaluations.

## C05 — `primeRoot` and target 3.2.1 are Mathlib's `ordCompl` and two of its lemmas

`primeRoot p g = g / p ^ g.factorization p` is the notation `ordCompl[p] g` of `Mathlib/Data/Nat/Factorization/Defs.lean`, and `eq_primeRoot_mul_pow_factorization` is `Nat.ordProj_mul_ordCompl_eq_self` together with `Nat.not_dvd_ordCompl` (`Mathlib/Data/Nat/Factorization/Basic.lean`). Use the library's notation and cite the two lemmas under "From Mathlib" instead of stating the target.

## C06 — Eight README names are declared nowhere, and 84 of the 96 Lean theorems are not named in the README

The README writes `cutAtGap_isOrderedGolombRuler`, `cutAtGap_gaps`, `subCutGap_mem_differences`, `gap_injective`, `hall_multiplier_translate`, `gap`, `maxGap` and `cutAtGap` in code font; the Lean file has `cutAt_diameter_sites`, `exists_translate_dilate_prime_of_dvd`, `largestGap`, `cutAt` and so on. A prose statement cannot be matched to its formal one. Use one name for each, and name in each README section the Lean targets that state it.

## C07 — The floor for orders divisible by six is a Lean theorem that the README does not state, and the README gives no definition of its coefficient

§3.5 only "records" `C₆ = C₂ − 1/1296`, calls it "a later target" with "weaker independent-receipt coverage", and states no theorem; `exists_add_const_six_order_gap_floor` states one. The README also omits the floors `129` and `977` that the Lean file asserts at `q = 81` and `q = 625`.

The Lean statements hold as far as I can compute. With `(a, b) = (47, 120)`, `p = 3` the certificate excludes cap 128 and not 129; with `(11, 30)`, `p = 5` it excludes 976 and not 977. For inventories closed under division by both 2 and 3, the relaxation over order ideals of the chains `r·2^i·3^j` at `t = 11/27` has coefficient `28891291171/242822085120 ≈ 0.11898`, below `293827/2177280 ≈ 0.13495`, so the stated floor follows with room. State in §3.5 how the joint coefficient is defined and the theorem for `6 ∣ q` with its hypotheses, give the two finite floors with their `(a, b, G)`, and drop the sentence about later targets.

## C08 — The last step of (4.4.4) is "as in the source proof", with no locator, and Layers 3 and 4 cite no source at any claim

§4.4 says to "sum the short gaps as in the source proof"; the source is the manuscript, cited only as a whole in the References. A reader cannot see how `λ` becomes `(5 − 2√2)/6`. The step is short and can be written out: the envelope gives at least `λ√L − O(L^(1/4))` gaps of length at most `L`, so `g_(j) ≤ (j/λ)² + O(j^(3/2))`; against the distinctness caps `g_(j) ≤ G − (k − j)` this loses `(2λ/3)(q/2)^(3/2) + O(q^(5/4))` from `(q+1)G − q(q+1)/2 ≥ v`, which gives `G ≥ 3q/2 + λ√q/(3√2) − O(q^(1/4))`. I checked that this reproduces both stated constants (`λ = 3/2` gives `1/(2√2)`). Add the step, and give section or theorem numbers of the manuscript at the claims of Layers 3 and 4.

## N01 — Layers 3 and 4 and the Worked examples are written in LaTeX

From §3.1 to the end of the Worked examples the mathematics is in `$…$` and `$$…$$` with `\mathbb`, `\sum`, `\begin{cases}`, including the heading of §4.5. Layers 1 and 2 already use Unicode and code spans; the rest should match.

## N02 — Process narrative in the README

"The roadmap was rebuilt with AI assistance coordinated on Open Math OS …", "The source repository licence notice is prepared locally and has not yet landed on `main`", "The local PDF and `part1_v5.tex` … are the manuscript sources used", "it remains a later target", "independent-receipt coverage", "Adapted-corpus provenance". A reader a year from now needs the credits and the references, not the state of the drafting.

## N03 — Imports and two definitions

`import Lean.Elab.Tactic.Omega` is an import of another package; a Mathlib module that provides `omega` should replace it. `nextMark` picks its gap with `Classical.choose`; the gap leaving a mark is unique once the set has two marks, so it can be defined as the nearest mark instead. `translate b D` and `dilate p D` are the pointwise `b +ᵥ D` and `(p : ZMod v) • D`; with the library's operations the supplier's `isSidon_vadd_finset` applies directly.

## N04 — Which rank rows the Checks of §4.6 use

`J(17,28) = 270` and `J(17,29) = 283` hold for the labelled rows of §4.3; with the triangular rows the maxima are 275 and 289, and the floor at `q = 16` would be 28. Say "with the labelled rows" in that bullet.

## N05 — The equality case cited from §1.3 of the supplier is a Tau Ceti declaration, not that section's statement

`SidonSetsAndLinearEquations` §1.3 states the inequality `|A|(|A|−1) ≤ |G|−1`; the equality case used here is the Tau Ceti declaration `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`, which that section's text does not state. Cite the declaration under "From Tau Ceti" rather than as the content of §1.3.

## Questions for the author

- At `q = 128` the README says the "exact-sum inventory cap 210 … is rejected", while `labelled_q128_exactSum_cap211` asserts that no labelled inventory at cap 210 has sum at least 16513. Is the maximum at cap 210 below 16513, or is only the exact value 16513 unattained? I have no integer-programming solver here and could not compute either. The same question applies to `labelled_q256_exactSum_cap418`.
- Is there a published uniqueness theorem for cyclic planes of orders 32, 64, 81 and 128 that R03 could cite? I could not look for one in the literature within the sources I can read.
- `RelaxMax` jumps from 47 at 11 gaps to 60 at 12 gaps after `45, 47` at 10 and 11. Is the exclusion at 11 gaps through 48 a complete search over all run splits? Its record is in the manuscript's repository, which I could not read.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 least diameter, Sidon bridge | `n = 0…4`; `N = 6, 7`, `k = 3` | diameters `0,1,3,6,11`; `N=7`: `4 ≤ 4 ↔ 6 ≤ 6`; `N=6`: `4 ≤ 3 ↔ 6 ≤ 5`, both false | holds | none |
| 1.1 Check `{0,2,3}` / `{0,1,2}` | differences | `2,3,1` distinct; `1` twice | holds | none |
| 1.2 window moments | `A={0,1,4}`, `N=5`, `u=2`; `u=0` | counts `(1,2,1,0,1,1)`, sums `6`, `8`, `P=1`, `V=2`; `u=0`: `0=0` | holds | none |
| 1.3 ledger identity | `A={0,1,4}`; non-Sidon `A={0,1,2}`, `N=3`, `u=2`; symbolic | `4=7−0−0−3`; `6=5−1+2`; reduces to `k²−N` for all `A` | holds; Sidon unused | C02 |
| 1.3 immediate bound | symbolic | `BOUND + N = T(k+u−1)/u` | holds | none |
| 2.1 planarity ↔ Sidon and `q+1` marks | `q=0,1,2`; `{0,1,2} ⊆ ℤ/7` | `q=1`: `{0,1} ⊆ ℤ/3` gaps `1,2`; Fano gaps `(1,2,4)`, spans `(3,6,5)` sum 14 | holds | none |
| 2.1 census (2.1.8) | Singer sets `q=2,4,32,64,81,128`, all unit dilates | minima `4,10,76,185,245,464` | Singer class only | R03 |
| 2.2 cuts, mex | Fano at `g=4`, `g=1`; `q=1` | `{0,1,3}` diffs `{1,2,3}`, mex 4; `{0,2,6}` diffs `{2,4,6}`, mex 1; `q=1`: mex `1`, `2` | holds | none |
| 2.3 Hall route | coefficients of `C` | `∑b = q/p`; identity coefficient `v+2q+p²∑b² = q²+2q+v` | route correct | none |
| 2.3 centre | Fano; `{0,1,4,14,16} ⊆ ℤ/21`; `q=1` | `c=6`, `D−c={1,2,4}`; `c=7`, `D−7={7,9,14,15,18}`, sum 63, doubling fixes it; `q=1`: sum 3 | holds | none |
| 3.1 gap division | pull-back argument; `p` composite | mark `x'+j` maps to `x+pj`, `0<pj<pg<v` | holds, any unit `p` | none |
| 3.1 padding targets | 3.1.4, 3.1.7, 3.1.8 | special cases or restatements of 3.1.3, 3.1.6 | ask nothing | C04 |
| 3.2 prefix equivalence (3.2.2) | `p=2`, `G=1`, `I={3}`; `I={0}` | right side true (`m=0`), left side false | false | R02 |
| 3.2 chain sums, maxima | `p=2`, `M=4`; `r=0` | chains `1,2,4` (sum 7), `3` (sum 3); convex prefix sums | holds | none |
| 3.2 `primeRoot` (3.2.1) | Mathlib at the pin | `ordCompl[p] g`; two library lemmas | duplicate | C05 |
| 3.3 certificate `q=32768` | `(a,b,G,p)=(11,27,52456,2)` | ceiling `28991824944`, `bv=28991914011`, margin `89067`; cap 52457 not excluded | holds | none |
| 3.4 coefficient, `c_p(1/3) > 3/2` | `p=3,5,7,11,101` | `C_p(1/3)=0.1904, 0.1975, 0.2028, 0.2089, 0.2206`, all `< 2/9`; `2c²+3c−9=0` at `c=3/2` | holds | none |
| 3.5 exact coefficients | series (3.4.1) in exact rationals | `295507/2177280`, `152063/1010880`, `458299/2615625`; `c₂=1.6008282361713…` | holds | C04 |
| 3.5 floors at 81, 625; six-order floor | certificates; joint order-ideal relaxation | first non-excluded caps 129, 977; joint coefficient `≈0.11898 < 0.13495` | holds; unstated in README | C07 |
| 4.1 exact-once covers | `(0,1,2)`; gaps `(1,3,6,2,5,14)`; `RelaxMax(0…4)` | 1 twice; 21 distinct sums cover `1…14`; `0,1,3,6,9` | holds | none |
| 4.1 `RelaxMax(11)`, `(12)`, exclusion at 61 | witness only | 78 distinct differences, `1…60` once, 61 absent | upper bounds unverified | R04 |
| 4.2 short-run transfer | `q=1`, `L=1`; Fano at `g=4` | runs `[[1]]`; run `(0,1,3)` covers `1,2,3` | holds | none |
| 4.2 `ShortArcSupplier` | last clause against the others | outgoing gap `≤ (x+d−y).val ≤ d.val ≤ L` | clause redundant | C03 |
| 4.3 rank rows | Fano; `q=3` `{0,1,3,9}`; `q=4` | gaps `1,2,4`; `1,2,4,6 ≤ 1,2,4,7`; `1,2,3,5,10 ≤ 1,2,4,7,10` | holds | none |
| 4.3 labelled caps | caps against triangular | `10<11`, `14<16`, …, `61<79`; first five reproduced | later caps unverified | R04 |
| 4.4 degree envelope (4.4.2) | three ranges, joins `t=H`, `t=K`, `K=2H=t` | `H²+H` both sides; `2HK−H²+H` both sides | holds | none |
| 4.4 real envelope, `λ`, constants | joins, branch at `√2` | `1/2`; `√2−1/2`; `λ=1.535534`; `0.3619288`, `0.3535534` | holds | none |
| 4.4 floor (4.4.4) | summation of the rank caps | loss `(2λ/3)(q/2)^(3/2)`; coefficient `λ/(3√2)` | holds; step missing in text | C08 |
| 4.5 `L_max(13) = 60` | deduction from witness and exclusion | lower bound 60 from the witness; upper bound needs the 12-gap exclusion | conditional | R04 |
| 4.6 weight inequality, `J` values | symbolic; `J(17,28)`, `J(17,29)` | `∑W = d∑I − uk + ∑w_j·#{g ≤ T_j}`; `270`, `283` (labelled), `275`, `289` (triangular) | holds | N04 |
| Headline: even-order floor (3.5.3) | `q=2,4,32,64,128` | largest gaps `4, 10, 76, 185, 464` against `1.6008·q` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | `IsSidon`, `isSidon_iff_sub` |
| 1.1 | SidonSetsAndLinearEquations §2.4 | yes, on main | yes | `sidonNumber` over `{1,…,N}`, `sidonNumber_isEquivalent` |
| 1.3 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | |
| 2.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | |
| 2.1 | SidonSetsAndLinearEquations §1.3 | yes, on main | partly | the section states the inequality; the equality case is the Tau Ceti declaration (N05) |
| 4.2 | §1.3 declaration, through §2.1 | yes, Tau Ceti at main's pin | yes | |
| 4.4 | SidonSetsAndLinearEquations §1.4 | yes, on main | yes | `|A| < √N + N^(1/4) + 1` for `A ⊆ {1,…,N}` |
| contracts | SidonSetsAndLinearEquations §2.3 | yes, on main | yes | used for examples only |

- Source locators checked against the text: 1 (Jones, Example 2.7, printed p. 9, `Jones21` lines 326–385: zero-sum translate `s₀ = −(q+1)⁻¹c` and `D + 14 = {14,15,18,7,9}`, agreeing with `c(D) = 7`).
- Library declarations opened at main's pin `f98bd9c`: `Finset.IsSidon`, `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq` (`Sidon/Basic.lean`), `TauCeti.sidonNumber`, `TauCeti.sidonNumber_isEquivalent` (`Sidon/SidonNumber.lean`), `Finset.IsSidon.card_lt_sqrt_add_rpow_add_one` (`Sidon/UpperBound.lean`), `TauCeti.singerSet_spec`, `TauCeti.exists_perfect_difference_set` (`Sidon/Singer.lean`); Mathlib `Nat.ordProj_mul_ordCompl_eq_self`, `Nat.not_dvd_ordCompl` at both pins. None of the Tau Ceti ones exists at the branch's pin `358314d`.
- Cross-roadmap citations resolved: 8, all to `SidonSetsAndLinearEquations` on main.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: the targeted build fails (R01); the LaTeX scanners are right (N01); the import and choice notes are N03. Elaboration, the signature comparison by `#check` and the one-tactic probe were not possible; padding was decided by reading.
- Downstream use: even-order floor (3.5.3), 5 clauses: `q` even → `ℕ`; planar `D` → §2.1 `IsCyclicPlanar`; largest gap → §2.1 `largestGap`; constant → §3.5 `binaryRoot`; invariance → §2.3 with §3.1–3.4.
- Downstream use: two-window floor (4.4.4), 5 clauses: planar `D` → §2.1; largest gap → §2.1; constant → §4.4 `twoWindowConstant`; Sidon bound → SidonSetsAndLinearEquations §1.4; summation over rank caps → not written in the README (C08).
- Downstream use: window ledger (§1.3), 4 clauses: `A ⊆ {0,…,N−1}` → §1.2; windows and starts → §1.2; four terms → §1.3 definitions; Sidon → SidonSetsAndLinearEquations §1.1 (used for `LAG ≥ 0` only).
- Overlap check: read SidonSetsAndLinearEquations; nothing shared (it owns Sidon sets, Singer's sets and `sidonNumber`; this roadmap owns ordered rulers, general cyclic planar sets, the multiplier theorem and the gap theorems). Open pull requests were searched for Golomb rulers, perfect and planar difference sets and the multiplier theorem; no other owner.
- Source independence: 3 passages compared with 1 source (Jones, Example 2.7), none shared; largest share by reliance is the manuscript of Beasley et al. (the only source of Layers 1, 3 and 4), which could not be read, so its wording and its table of contents were not compared.
- Research link: Layer 2 states the multiplier theorem for cyclic planar difference sets (Hall 1947; Hall and Ryser 1951) on Singer's sets (Singer 1938); Layers 1, 3 and 4 state results of an unpublished 2026 manuscript of Beasley and collaborators aimed at Erdős's Sidon-set problem. Rests on the README's references.

## Not verifiable

- Hall and Ryser 1951, Theorem 3.1: the publisher's page is on a host the sources service does not classify. Jones, Example 2.7, cites Hall 1947, Theorem 4.5, for the multiplier at prime-power order; Hall 1947 has no open PDF at its DOI.
- Lu, RealGolomb preprint, Theorem 3.3, and its software: Zenodo is not a classified host.
- The manuscript "Erdős #30: What the Ruler Must Keep" v5 and its repository records: the repository host is not classified; no locator of Layers 1, 3 or 4 could be checked against it.
- OEIS A003022, Leech 1956, Golay 1972, the formal-conjectures reference, and the journal pagination of Jones's article: not read.
- `RelaxMax(11) = 47`, `RelaxMax(12) = 60`, the exclusion at 61, the caps `14, …, 48`, the inventories at `k = 33, 129, 257, 513`: not reproduced (only `RelaxMax(0…4)` and `J(17, ·)` were).
- Elaboration of `Suggested.lean` at either pin.

Automatic checks set aside as false positives: the pull-request-number scan flags the bibliographic identifier of a merged pull request of another project's repository, cited as prior art in §1.1 and the References, not this project's process.

## Source issues

- **Misprint** in Jones21 at the proof of Proposition 2.8, printed p. 10: the source says the triple is `(m, m+d, m+(p+1)d)`; it should be `(m, m+d, m+(q+1)d)`, as in the definition of `T′`; affects nothing.

## For the human reviewers

- **Scope.** Layers 1, 3 and 4 rest on one unpublished manuscript and repository of the pull request's author (Beasley et al., v5, 5 December 2026), which credits AI model runs as authors of results; no refereed source states their headline theorems.
- **Scope.** Whether results of exhaustive computer searches (`RelaxMax(12) = 60`, inventory maxima at `k = 129, 257`, the census) belong in a roadmap is tied to R04; I reproduced only the small cases.
- **Licence.** README line 556 says the source repository's licence notice "is prepared locally and has not yet landed on `main`"; lines 558–568 say Layer 1 adapts that repository's `Foundation.lean` and `TheoremD.lean`.
- **Licence.** The README's `subCutGap_mem_differences` and `cutGap_not_mem_differences` are close to RealGolomb's `subCutGap_mem_intDiffSet` and `cutGap_not_mem_intDiffSet` (Apache-2.0); §2.1 overlaps the GPL-3.0-only `d0d1/singer-theorem-lean`. I could read neither repository.
- **Not tested.** The manuscript, the source of most of the roadmap, could not be read: wording and arrangement were not compared with it.
