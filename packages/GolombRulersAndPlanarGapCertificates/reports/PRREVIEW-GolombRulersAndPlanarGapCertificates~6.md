# Review of GolombRulersAndPlanarGapCertificates (pull request #5288 at 2aafc6e)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false, and every numerical claim that could be recomputed agrees, including the new paired-chain bound `C₂ − 1/1296` of §3.5, the three score certificates, and the four all-planar censuses (60, 144, 432, 672 centred sets; minima 76, 185, 245, 464), which were reproduced by the orbit-union enumeration the README describes. `Suggested.lean` elaborates with 90 `sorry` warnings and nothing else. Seven small corrections and three format notes remain, none blocking; the scope and licence questions are for the human reviewers.

## C01 — The description is written for an earlier head

The description says "Current head `9c75fc48`" and gives a SHA-256 of `Suggested.lean` beginning `a7311c4e`; the file at this head hashes to `5bb80b2d…`. It does not mention what this head changes: the paired-chain derivation of the six-order coefficient, `nextMark` defined by a least clockwise distance, `ordCompl[p]` in place of the removed definition `primeRoot`, and the dropped import. Its sentence "The Fano example explains why the upper bound is needed" still refers to an example the README does not contain (§4.3 has only the triangular-cap Fano bullet). Update the head, the hash and the list of changes, and drop or supply the Fano sentence.

## C02 — The implementation order contradicts several `*Needs:*` lines, and one target uses a later section

The opening says "no target needs a result proved later", but `planar_census_examples_scoped` stands in §2.1 and its step 2 uses "Hall–Ryser gives `pD = D + b`", the theorem of §2.3; likewise the Check of §3.3 concludes `G_max ≥ 52457` "for every cyclic planar set of this order", which needs the centred translate of §2.3, while §3.3 lists §§2.1–2.2 and §3.2 only. The numbered list also disagrees with the lines: item 3 calls §2.1–§2.2 "independent of Layer 1" with "the `ZMod` API only", but §2.2 needs §1.1 and §2.1 needs the supplier's §§1.1, 1.3; item 5 gives §3.1 "§2.1 only" against "§§2.1–2.2"; item 7 gives §4.1 a need for §1.1 that its line lacks; item 8 gives §4.3 "§4.1 and §4.2" against "§4.2", and the halving statement there uses §3.1; item 9 gives §4.5 "§4.1 and §4.3" and §4.6 "§4.3" against "§4.3" and "§§3.1–3.2, §4.3". Mark the census and the `q = 32768` floor as needing §2.3, and make the list and the lines agree.

## C03 — The floors 29 and 55 in the Checks of §4.6 are stated as consequences, but rest on staircase rows the roadmap only assumes

The third Check of §4.6 says "Thus the corresponding doubling-invariant lower floors are `29` at `q = 16` and `55` at `q = 32`". The maxima are right with the labelled rows (`J(17,28) = 270`, `J(17,29) = 283`, `J(33,54) = 1051`, `J(33,55) = 1077`, recomputed), but at cap 28 the rows through rank 8 are active and at cap 54 those through rank 12, and the rows of rank 8 to 12 need the exclusions `RelaxMax(7) = 21`, …, `RelaxMax(11) = 47`, which §4.5 and worked example 4 treat as hypotheses (the values `0, 1, 3, 6, 9, 13, 18` for 0 to 6 gaps were confirmed by exhaustive search here; the later ones were not). Write "assuming the staircase rows through rank 8 (respectively 12)".

## C04 — Some paragraphs still describe computations and their records rather than hypotheses and conclusions

Carried from the previous review. §4.6 still has "Define separate LP-relaxation and integer-inventory predicates. Exact rational dual feasibility may certify the former"; §2.1 ends with "Replay: `replay/atlas-cyclic-planar-multiplier-dot/` of the source repository" and "discharging it requires the enumeration as a certificate"; §4.5 and §4.6 speak of "source receipts"; the consumers are "certificate generators" and "Exact-cover solvers". State what is assumed and what follows, as §4.3 and §4.5 now do, and keep the repository pointers in the References.

## C05 — Two targets still carry hypotheses they do not use

`eq_centeredPlanarSet_of_zero_sum_of_dilate` assumes `hp`, `hpq` and `hfix`, although `E = D + b` and `∑E = 0` alone force `b = −c(D)` because `q + 1` is invertible modulo `v`; `inventory_rankWeight_bound` needs neither `hJ` nor `hd` (the inequality is `∑_{g∈I} W(g) = d∑g − uk + ∑_j w_j·#{g ≤ T_j}` and `w_j ≥ 0`). The unused `hL` of `existsUnique_shortArcSupplier` is now explained in §4.2. Drop the others or say what each is kept for.

## C06 — Layers 3 and 4 give no locator into the manuscript at their main claims

§3.5 and worked example 4 now link two records of the source repository, but (3.3.1), (3.4.2), (3.5.1), (4.4.2) and (4.6.1) still cite nothing, and the manuscript is cited only as a whole in the References. Give its section or theorem number at each.

## C07 — Five definitions of `Suggested.lean` are used by no statement, and one docstring calls hypotheses "checked"

`checkedStaircaseCaps`, `labelledRankThreshold`, `GenericHalvingInventory`, `LabelledHalvingInventory` and `relaxedCoverMaximum` (with `relaxedCoverMaximumMarks`, which §4.7 already names) occur in no theorem since the inventory targets take an arbitrary staircase `T`. The docstring of `checkedStaircaseCaps` says "The checked sharper staircase, ending with the newly checked thirteenth cap", while the README treats the rows from rank 8 on as hypotheses. Either remove the unused definitions or state the instance they are for (for example the labelled staircase as an explicit `T` in a statement), and reword the docstring to "recorded".

## N01 — Two Mathlib names in `*Needs:*` lines do not exist at the pin

`Fin.rotate` (§2.1) and `List.Sorted` (§4.3) occur nowhere in the pinned Mathlib; the pin has `finRotate` and `List.SortedLT`/`List.SortedLE`.

## N02 — Remaining process wording and two slips

"Adapted-corpus provenance", "The prototype", "for this draft", "The local PDF and `part1_v5.tex` … are the manuscript sources used" (Scope and References); §1.3 names `TheoremA.lean` where the provenance paragraph names `TheoremD.lean`; §4.7 lists the `611` comparison twice.

## N03 — The module docstring does not say which headline statements are not stated

The general floor (3.4.3) for arbitrary `p, t` and the integer envelope (4.4.2) have no Lean statement (only their specialisations do); the docstring could name them and say why.

## Questions for the author

- Hall and Ryser 1951 could not be read. Jones (Example 2.7) cites Hall 1947, Theorem 4.5, for the multiplier `p` at `q = pⁿ`; is Theorem 3.1 of Hall–Ryser stated for every prime `p ∣ n` with `p > λ` and `gcd(p, v) = 1`, so that it covers every prime divisor of a non-prime-power order `q` as §2.3 uses it?
- Is there a short certificate for each exclusion `RelaxMax(7) = 21`, …, `RelaxMax(12) = 60`, and for the maxima at `k = 129` and `k = 257`, that the worked examples could quote?

## Previous findings

The previous review (of `9c75fc4`) had no finding. Its small corrections and format notes at this head:

- C01 (description cites a Fano example) — not repaired: the sentence is unchanged (C01 here).
- C02 (implementation order against the `*Needs:*` lines) — partly: the list is rewritten but still disagrees (C02 here).
- C03 (computations and records) — not repaired (C04 here).
- C04 (`C₂ − 1/1296` without derivation) — repaired: "Each pair therefore costs at least `G/18`" and "`G/72 + O(1)` roots in the interval"; recomputed below.
- C05 (unused hypotheses) — partly: §4.2 now says "the hypothesis `hL` of `existsUnique_shortArcSupplier` is not used" (C05 here).
- C06 (no locators in Layers 3–4) — partly: two repository links added (C06 here).
- N01 (LaTeX) — repaired: no `$` remains. N02 (process narrative) — partly (N02 here). N03 — repaired for the import and `nextMark` ("adds the least clockwise distance to any other mark using `Finset.min'`"). N04 — repaired (the docstring now says "for any finite integer set"). N05 — repaired ("The equality case used in §2.1 comes from the Tau Ceti declaration below"). N06 — repaired ("With the labelled rank rows").

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 least diameters | `n = 0..4` gaps, exhaustive | `0, 1, 3, 6, 11`; `{0,1,4,6}`, `{0,1,4,9,11}` Golomb; `{0,1,2}` distance 1 twice | Checks true | none |
| 1.1 bridge | `N = 7`, `k = 0`, `k = 3` | supplier's `sidonNumber 7 = 4`; `3+1 ≤ 4 ↔ 6 ≤ 6`; `k = 0`: `1 ≤ s(N) ↔ 0 ≤ N−1` | holds | none |
| 1.2 moments | `A={0,1,4}, N=5, u=2`; `u = 0` | occupancy `(1,2,1,0,1,1)`, `∑a=6`, `∑a²=8`, `P=1`, `Δ=0`, `V=2`; `u=0`: both sides 0 | holds | none |
| 1.3 ledger | same; 200 random `(N,u,A)`, `A` not Sidon included | `BOUND=7`, `INTERIOR=3`, `4=7−0−0−3`; identity exact in every trial; `BOUND+N = T(k+u−1)/u` | holds for every finite `A` | none |
| 2.1 planarity iff | `q=1` `{0,1} ⊆ ℤ/3`; Fano; `{0,1,2} ⊆ ℤ/7` | differences `1,2`; Fano `±1,±2,±3`; `{0,1,2}`: 1 twice | holds | none |
| 2.1 gaps and spans | Fano | gaps `(1,2,4)` sum 7; width-2 spans `(3,6,5)` sum 14 | Check true | none |
| 2.1 unit-mark table | `q = 32, 64, 81, 128` | `12+3=15<33`; `37+15+8=60<65`; `31+23+10=64<82`; `49+7=56<129` (`16513 = 7²·337`) | table true | none |
| 2.1.8 census | orbit unions containing the orbit of 1, all unit dilates | centred sets 60, 144, 432, 672; minima 76, 185, 245, 464; two minimisers each; Singer dilates give the same counts | reproduced | none |
| 2.2 cut and mex | Fano at `g=4` and `g=1` | `{0,1,3}`, differences `{1,2,3}`, 4 missing; `{0,2,6}`, differences `{2,4,6}`, 1 missing | holds | none |
| 2.3 Hall route | coefficients of `C = (pD)D*` | `C ≡ J (mod p)`; `p∑b = k²−v = q`; identity coefficient gives `p²∑b² = q²` | route sound | none |
| 2.3 centre | Fano; Jones `{0,1,4,14,16} ⊆ ℤ/21` | `c=6`, `2D=D+6`, `D−6={1,2,4}`; `c=7`, `D−7={7,9,14,15,18}`, sum 0, fixed by 2 | Checks true; agrees with Jones Example 2.7 | none |
| 3.1 division | `{1,2,4,8,16}` mod 31 and its triple; `p` composite, `p = 0` | gaps `1,2,4,8,16`; triple `{3,6,12,17,24}` gaps `3,6,5,7,10`; `p=0` forces `v=1`, vacuous | holds | none |
| 3.2 prefix maximum | `p=2, M=4`; `r=0`, `b=0` | chains `1,2,4` (`R₃=7`) and `3`; increments `b·r·pⁱ − aG` nondecreasing; junk cases give scores `≤ 0` | holds | none |
| 3.3 certificate `q=32768` | Lean definition evaluated at `G=52456`, `52457` | `28991824944 < 28991914011`, margin `89067`; at `52457` not strict | holds | none |
| 3.5 `q=81`, `q=625` floors | `(3,47,120)`, `G=128,129`; `(5,11,30)`, `G=976,977` | strict at 128 and 976, not at 129 and 977 | floors 129, 977 hold | none |
| 3.4.1, 3.5.1 coefficients | exact rational integration | `C₂(11/27)=295507/2177280`, `C₃(47/120)=152063/1010880`, `C₅(11/30)=458299/2615625` | equal | none |
| 3.4 odd `p`, `t=1/3` | `p = 3,5,7,11,13` | `C_p(1/3) = 0.1904, 0.1975, 0.2028, 0.2089, 0.2107 < 2/9`; `2/9` gives root `3/2` | `c_p > 3/2` | none |
| 3.5.2 root | float | `c₂ = 1.60082823617`, inside the enclosure; two closed forms agree | holds | none |
| 3.5 paired chains | `G/8 < r < G/6`, `t = 11/27` | prefixes `< −13G/54, −17G/54, −G/18`; `9r − 22G/27 > 67G/216`; `9r > G`; `G/72` roots; `295507/2177280 − 1/1296 = 293827/2177280` | bound holds | none |
| 4.1 covers | `(0,1,2)`; `(1,3,6,2,5,14)` | 1 supplied twice; `1..14` once each | Checks true | none |
| 4.1 `RelaxMax` | exhaustive, 0 to 6 gaps | `0, 1, 3, 6, 9, 13, 18`; 21 attained with 7 gaps | agrees with caps `1,2,4,7,10,14,19` | none |
| 4.2 `ShortArcSupplier` | Fano, `L=1`, `d=2` | supplier count 1; `d.val ≤ L` fails; last clause implied by `d.val ≤ L` | as §4.2 says | none |
| 4.3.1 triangular rows | Fano; `j−1` short gaps | caps `1,2,4`; at most `j(j−1)/2` suppliers `< 1 + j(j−1)/2` | holds | none |
| 4.4.2 envelope | `t ≤ H`, `H ≤ t ≤ K`, `t ≥ K`; joins | `t(t+1)`; `2Ht − H(H−1)`; both forms give `2KH − H² + H` at `t=K` | holds | none |
| 4.4.3 limit | `λ`, constants | `λ = 1.5355339`, `f(λ) = 1`; `λ/(3√2) = (5−2√2)/6 = 0.3619288`; `1/(2√2) = 0.3535534` | holds | none |
| 4.5 witness | the 13 marks | 78 distinct differences; `1..60` once; 61 absent; with `(0,61)` 13 gaps through 61 | holds | none |
| 4.5.1 `H61 ⇒ L_max(13)=60` | `sSup` bounded by 78; `k = 1` | witness gives 60; a cover through 61 is a 12-gap family | holds | none |
| 4.6 small maxima | labelled and triangular rows | `270, 283` (triangular `275, 289`); `1051, 1077`; `v = 273, 1057` | Check true (C03 on its premise) | C03 |
| 4.6.1 weight bound | summation | `∑_{g∈A} W(g) ≥ d∑g − uk + ∑ j·w` | holds without `hJ`, `hd` | C05 |
| One-tactic probe, all 90 targets | `rfl`, `simp`, `ring`, `norm_num`, `decide`, `positivity`, with unfolding | closed: `cutAt_excess_identity` (`ring`), `jointSixC_exact` (`norm_num`); both named in §4.7 | marked as sanity checks | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | `Finset.IsSidon`, difference form |
| 1.1 | SidonSetsAndLinearEquations §2.4 | yes, on main | yes | `sidonNumber` on `{1,…,N}`, `sidonNumber_isEquivalent` |
| 1.3 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | distinct differences give `r_A(d) ≤ 1` |
| 2.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | as above |
| 2.1 | SidonSetsAndLinearEquations §1.3 | yes, on main | yes | the inequality; equality case is the Tau Ceti declaration, as the contracts say |
| 4.4 | SidonSetsAndLinearEquations §1.4 | yes, on main | yes | `|A| < √N + N^(1/4) + 1` gives `H`, `K` |
| Supplier contracts | SidonSetsAndLinearEquations §2.3 | yes, on main | yes | Singer sets, for examples only |

- Downstream use: window ledger (§1.3), 5 clauses: `A ⊆ {0,…,N−1}` → `Finset.Icc`; `1 ≤ u ≤ N` → `hu`, `huN`; windows and starts → §1.2 definitions; four terms → `BOUND`, `EDGE`, `LAG`, `INTERIOR`; identity over `ℚ` → `window_ledger_identity`.
- Downstream use: even-order floor (3.5.3), 5 clauses: planar set → `IsCyclicPlanar` (§2.1); largest gap → `largestGap`; invariance → §2.3 centre and §3.1; coefficient → `binaryC2`, `binaryRoot`; uniform `B` → `exists_add_const_even_order_gap_floor`.
- Downstream use: inventory exclusion (§4.3), 5 clauses: staircase rows → `CoverBound`; ranked inventory → `RankedInventory`; halving → `HalvingClosed`, §3.1; cap and sum → `InventoryCap`, `hM`; conclusion → `largestGap_gt_of_inventory_exclusion`.
- Source locators checked against the text: 1 (Jones, Example 2.7: Jones2021 lines 326–383; the zero-sum translate, the prime-power scope and the example `D + 14 = {14,15,18,7,9}` agree with §2.3).
- Library declarations opened at the pin: `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`, `Finset.IsSidon.card_mul_card_sub_one_le` (`TauCeti/Combinatorics/Additive/Sidon/Basic.lean`), `TauCeti.sidonNumber`, `TauCeti.sidonNumber_isEquivalent` (`…/Sidon/SidonNumber.lean`), `TauCeti.singerSet_spec`, `TauCeti.exists_perfect_difference_set` (`…/Sidon/Singer.lean`), `Finset.IsSidon.card_lt_sqrt_add_rpow_add_one` (`…/Sidon/UpperBound.lean`), `Nat.ordProj_mul_ordCompl_eq_self`, `Nat.not_dvd_ordCompl`, `Nat.ordCompl_pow_mul_of_not_dvd` (`Mathlib/Data/Nat/Factorization/Basic.lean`), `Int.card_Icc` (`Mathlib/Data/Int/Interval.lean`). No Golomb-ruler or planar-difference-set declaration exists in either library.
- Cross-roadmap citations resolved: 7, all to `SidonSetsAndLinearEquations` on main.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration at the head: exit 0, 90 `sorry` warnings, no other diagnostic; no `set_option`, no sorry'd data, no import outside Mathlib and Tau Ceti. Elaborated types compared with the README statements: eight definitions (`cyclicDistance`, `nextMark`, `orientedBlockSum`, `dilate`, `translate`, `cutAt`, `IsMultiplierInvariant`, `supplierCount`) do not carry `[NeZero v]`, which their bodies do not need; every theorem states its own modulus.
- Changes outside the folder against main: none.
- Automatic checks: one form check failed (below).

Overlap check: read SidonSetsAndLinearEquations (on main and at its open revision); nothing shared (it owns Sidon sets, Singer's sets and `sidonNumber`; this roadmap owns ordered rulers, general cyclic planar sets, the multiplier and the gap theorems). A search of the open roadmaps and main for Golomb rulers, planar or perfect difference sets and the multiplier theorem found no other owner.

Source independence: 5 passages compared with 1 source (Jones, Example 2.7, against the centre formula, its uniqueness sentence, the Jones Check, the Conventions' definition of planarity and the reference annotation), none shared beyond formulas; largest share Hall–Ryser, Theorem 3.1, 4 of about 12 locators, not readable, so its contents were not compared; by reliance the largest source is the manuscript of Beasley et al., also not readable.

Research link: Layer 2 states the multiplier theorem for cyclic planar difference sets (Hall 1947; Hall and Ryser 1951) with the zero-sum translate of Jones (2021, Example 2.7); Layers 1, 3 and 4 state results of an unpublished 2026 manuscript of Beasley and collaborators on Erdős's Sidon-set problem. Rests on the README's references and on Jones's text.

## Not verifiable

- The manuscript "Erdős #30: What the Ruler Must Keep" v5 and the records of its repository (the two linked files included): the host is in no licence class; no claim of Layers 1, 3 or 4 was checked against them (the mathematics was recomputed instead).
- Hall and Ryser 1951, Theorem 3.1, and Hall 1947: no readable copy (Cambridge and Project Euclid landing pages only).
- The RealGolomb preprint (Theorem 3.3), the d0d1 repository, the `formal-conjectures` commit, Leech 1956, Golay 1972 and OEIS A003022: not read; the small least diameters were recomputed.
- The exclusions behind the staircase rows of rank 8 to 13, the maxima at `k = 129` and `k = 257`, the caps 211, 418 and 829, and the floor 107 at `q = 64`: not reproduced.

Automatic checks set aside as false positives: the scan for pull-request numbers flags the bibliographic identifier of a merged pull request of another project's repository, cited as prior art in the References beside its merge commit.

## Source issues

- **Misprint** in Jones2021 at the proof of Proposition 2.8, printed page 10: the source says the triple under consideration is `(m, m+d, m+(p+1)d)`; it should be `(m, m+d, m+(q+1)d)`, as in the definition of `T′`; affects nothing.

## For the human reviewers

- **Scope.** Layers 1, 3 and 4 rest on one unpublished manuscript and repository of the pull request's author (Beasley et al., v5, 5 December 2026), which credits AI model runs with results; no refereed source states their headline theorems.
- **Scope.** `planar_census_examples_scoped` and the floors at `q = 32768`, 81, 625 are finite computations kept as Lean targets (§2.1 says the census "requires the enumeration as a certificate"). Each was reproduced here; whether such targets belong in a roadmap is yours to decide.
- **Licence.** The Scope section says Layer 1 adapts the source repository's `Foundation.lean` and `TheoremD.lean`, under a scoped Apache-2.0/CC BY 4.0 approval that "does not establish a repository-wide licence". The repository was not read.
- **Licence.** §2.2 names RealGolomb's `subCutGap_mem_intDiffSet` and `cutGap_not_mem_intDiffSet` (Apache-2.0) beside this file's `cutGap_not_mem_differences`; §2.1 overlaps the GPL-3.0-only `d0d1/singer-theorem-lean`. Neither repository was read.
- **Not tested.** Hall–Ryser and the manuscript could not be read: wording and arrangement were not compared with them.
