# Review of GolombRulersAndPlanarGapCertificates (pull request #5288 at 88b4bf0)

**Verdict:** needs changes

**Summary.** Changes are needed. `Suggested.lean` still does not build at the branch's pins; the new rank-row target of §4.3 is false (Fano plane, `L = 7`, `j = 4`); the inventory-exclusion target still rests on the unproved staircase caps that the README now calls inputs; a Check of §1.1 is false again; and one deduction of §4.5 needs a second premise. The prefix equivalence of §3.2 is repaired, and the four "all-planar" minima are now supported: I reproduced the census (60, 144, 432, 672 centred sets; minima 76, 185, 245, 464). There are seven small corrections and six format notes; scope and licence questions are left for the human reviewers.

## R01 (P1) — `Suggested.lean` does not build at the head: its three Tau Ceti imports do not exist at the branch's pins

Nothing in the file has been elaborated against the library it is to be merged with, so every signature is untested. The branch's `lake-manifest.json` still pins Tau Ceti at `358314d`, where `TauCeti/Combinatorics/` has no `Additive` directory; the targeted build of `TauCetiRoadmap.GolombRulersAndPlanarGapCertificates.Suggested` exits with "bad import" for `TauCeti.Combinatorics.Additive.Sidon.Basic`, `.Singer` and `.SidonNumber`. The merge base with main is still `c994070`, now 3271 commits behind, and the branch's tree has no `TauCetiRoadmap/SidonSetsAndLinearEquations/`, the supplier every layer cites.

This was the first finding of the previous review and the head does not address it. Merge main into the branch (main's pin has all five Sidon modules and the declarations the README names) and re-elaborate the file there.

## R02 (P1) — `rankRow_of_coverBound` is false: it lacks the bound `j ≤ q + 1` that §4.3 states

This is the target every rank row is meant to come from, and `False` follows from it as written. The README proves the transfer "For `1 ≤ j ≤ k`"; the Lean statement (target 4.3.2) has no bound on `j`. Take the Fano set `D = {0,1,3} ⊆ ℤ/7`, `q = 2`, `L = 7`, `j = 4`. `CoverBound 7 4` holds: runs with at most three gaps have at most `C(4,2) = 6` positional suppliers, so none covers `1,…,7`. The conclusion reads `4 ≤ #{g ∈ {1,2,4} : g ≤ 7} = 3`. The same happens at every order with `L > (q+1)(q+2)/2` and `j = q + 2`.

Add the hypothesis `hj : j ≤ q + 1`. With it both cases of the README's argument go through (a gap above `L` gives a cover with `#{g ≤ L}` gaps; otherwise the count is `q + 1`). `labelledHalvingInventory_of_coverBound` already restricts to `j ∈ Icc 1 (q + 1)` and is unaffected.

## R03 (P2) — `largestGap_gt_of_inventory_exclusion` still assumes the unproved staircase caps, which the README says are inputs

The README now says "The finite facts are **inputs, not admitted targets**" and, in the implementation order, "The finite searches enter as hypotheses, so no target waits on one". Target 4.3.5 contradicts both: its hypothesis quantifies over `LabelledHalvingInventory (q + 1) I`, whose rows are the hard-coded `checkedStaircaseCaps = [0, 1, 2, 4, 7, 10, 14, 19, 22, 29, 38, 46, 48, 61]`. The conclusion `M < largestGap D` then needs the gap inventory of every doubling-invariant planar set to satisfy those rows, that is `CoverBound (T j) j` for all thirteen caps, including the 11- and 12-gap exclusions.

By exhaustive search I reproduce the relaxed maxima `0, 1, 3, 6, 9, 13, 18, 21, 28` for `0,…,8` gaps, hence the caps through rank 9 (`…, 19, 22, 29`); the caps `38, 46, 48, 61` I could not reproduce. (On the centred planar sets I enumerated, at orders 2, 3, 5, 7, 8, 9, 11, 13, 16, 25, 27, 32, 49, 64, 81 and 128, the thirteen rows do hold.)

State the target as its neighbour 4.3.3 is stated: for an arbitrary `T : ℕ → ℕ` with `hT : ∀ j ∈ Finset.Icc 1 (q + 1), CoverBound (T j) j`, and `hM` quantified over `RankedInventory T (q + 1) I ∧ HalvingClosed I`. `labelledRankThreshold` then remains a worked instance, not an assumption of a theorem.

## R04 (P2) — The Check of §1.1 is false: `{0,2,3}` is a Golomb ruler

The bullet at line 134 says "Sorting `{0,2,3}` is not a Golomb ruler because distance 1 occurs twice". Its positive differences are `2, 3, 1`, all distinct; it is a two-gap ruler of diameter 3 (the least, by the first bullet of the same list). The previous head had the correct example and this head reverts it. Restore `{0,1,2}`, where distance 1 occurs twice.

## R05 (P2) — In §4.5, "exactly 12 gaps are needed for every cutoff `48 ≤ L ≤ 60`" does not follow from the stated premise

The paragraph says the roadmap proves a deduction from one hypothesis, that no family with at most 12 gaps covers through 61, and continues "From the same premise exactly $12$ gaps are needed for every cutoff $48\le L\le60$". That premise gives: 12 gaps suffice through 60 (the witness), and 13 are needed and suffice at 61. That 11 gaps do not suffice at 48 is a different exclusion (`RelaxMax(11) = 47`), which the premise does not contain. Add it as a second premise of that sentence, or drop the clause about `48 ≤ L ≤ 60`.

## C01 — The pull request's description and the module docstring describe an earlier head

The description says "Suggested.lean prototypes 96 targets", "the 96 theorem declarations" and "Every target still elaborates at the pin with exactly 96 admissions"; the module docstring says "The 96 admitted targets". The head has 90 theorems (seven finite targets were removed, among them `relaxedCoverMaximum_eleven_and_twelve`, `generic_k129_cap209_exclusion` and `labelled_q256_exactSum_cap418`, and `eq_primeRoot_mul_pow_factorization`, which the description still discusses), and none elaborates at the branch's pin (R01). The description also says of §1.1 "the example is now `{0,1,2}`"; the head has `{0,2,3}` again (R04). The quoted SHA-256 is of an earlier file. Update the counts, list the removed declarations, and say against which pin the elaboration was run.

## C02 — The Worked examples section contains residue of an editing script and a duplicated heading

After item 4 the text reads `",` then `'4.1')`, then a line `# append a new worked example on the inventories` (which renders as a top-level heading), then `rep(6. **Inventory relaxations …`; a first `## Downstream consumers` heading follows, with item 5 under it, before the real one. A reader cannot tell where the examples end. Remove the residue, and put items 5 and 6 in order under `## Worked examples`.

## C03 — The new implementation order contradicts the `*Needs:*` lines in several places

Item 3 says §2.1–§2.2 "need the `ZMod` API only, and are independent of Layer 1", but §2.2 needs §1.1 (`cutAt_diameter_sites` returns an `OrderedRuler`); item 1 says everything later uses the four names of §1.1, which §2.1, §2.3 and Layer 3 do not. Item 5 gives §3.1 "§2.1 only" against "§§2.1–2.2"; item 7 gives §4.1 a need for §1.1 that its line does not have; item 9 omits §§3.1–3.2 from §4.6. The closing sentence "a multiplier is invoked only in §2.3 — elsewhere invariance is an assumption, never a conclusion" is not so: the floors at `q = 32768`, 81 and 625 and (3.4.3), (3.5.3) hold for every planar set and use the centred translate of §2.3. §3.4 lists §2.3; §3.3, whose Check claims the floor "for every cyclic planar set of this order", does not. Make the list agree with the `*Needs:*` lines, and add §2.3 to §3.3's.

## C04 — Some paragraphs still specify computations and their records rather than mathematics

The previous review asked that these be replaced by the statements they support; the Lean targets were changed, the prose was not. §4.5 item 2 ("A complete split-run traversal, with its capacity bounds and an independent prefix traversal, certifies CoverBound … Its output must state which run partitions were excluded"), §4.6 ("Define separate LP-relaxation and integer-inventory predicates. Exact rational dual feasibility may certify the former"), the "Receipts" and "recomputed exactly here (0/1 MILP, …)" of the worked examples, step 4 and the "Replay:" pointer of the census in §2.1, and the consumers "certificate generators" and "Exact-cover solvers" describe programs. The Scope section also still says the roadmap "owns the finite witness/exclusion statements explicitly marked as targets", while §4.5 says they are not targets. State the hypotheses (`CoverBound (L, j)`, an inventory exclusion) and what follows from them, and say once that the finite values quoted are premises.

## C05 — The six-order coefficient `C₂ − 1/1296` is given with no derivation

§3.5 now defines `C₆ = C₂ − 1/1296` and states (3.5.4), but says neither where `1/1296` comes from nor why the floor holds; "weaker independent-receipt coverage" tells a reader nothing. The floor is true: for inventories closed under division by 2 and by 3, the relaxation over order ideals of the chains `r·2^i·3^j` at `t = 11/27` has coefficient `≈ 0.118981`, below `293827/2177280 ≈ 0.134951`, so `c₆ ≈ 1.603183` is a valid (and not sharp) constant. Give the route (which band of two-dimensional chains loses at least `1/1296`), or define the coefficient by the order-ideal relaxation and state `C₆` as an upper bound for it.

## C06 — Three targets carry hypotheses they do not use

`eq_centeredPlanarSet_of_zero_sum_of_dilate` assumes `hp`, `hpq` and `hfix`, but `E = D + b` and `∑E = 0` already give `(q+1)b = −∑D`, so `b = q∑D = −c(D)`; §2.3 itself says the zero-sum translate is unique. `inventory_rankWeight_bound` does not need `hJ` or `hd` (the inequality is `∑_g W(g) = d∑I − uk + ∑_j w_j·#{g ≤ T_j}` and the rows). §4.2 already says `hL` of `existsUnique_shortArcSupplier` is unused. Drop them, or say what each is kept for.

## C07 — Layers 3 and 4 still cite no source at any claim

The step of (4.4.4) is now written out, but no statement of §§3.1–3.5 or 4.1–4.6 carries a locator; the manuscript is cited only as a whole in the References. Give its section or theorem numbers at (3.3.1), (3.4.2), (3.5.1), (4.4.2) and (4.6.1).

## N01 — Layers 3 and 4 and the Worked examples are still in LaTeX

From §3.1 on the mathematics is in `$…$` and `$$…$$` with `\mathbb`, `\sum`, `\begin{cases}`, including the heading of §4.5. Layers 1 and 2 use Unicode and code spans.

## N02 — Process narrative in the README

"rather than the earlier sampled 272", "replayed twice with independent programs", "(W4 below)", "The roadmap was rebuilt with AI assistance …", "The source repository licence notice is prepared locally and has not yet landed on `main`", "The local PDF and `part1_v5.tex` … are the manuscript sources used", "Adapted-corpus provenance", and the number of another project's pull request in §1.1 (its merge commit is the stable reference).

## N03 — Imports and three definitions

`import Lean.Elab.Tactic.Omega` is an import of another package. `nextMark` picks its gap with `Classical.choose`, though the gap leaving a mark is unique. `translate` and `dilate` are the pointwise `b +ᵥ D` and `(p : ZMod v) • D`; `translate` is also the name of a root declaration of `Mathlib/Algebra/Group/Translate.lean`.

## N04 — Names

`cutAtGap` (§2.2) is in code font and declared nowhere. Fifty of the ninety Lean theorems are not named in the README (for example `sum_windowCount_sq`, `dilate_centeredPlanarSet`, `inventory_sum_le_signedScoreCeiling`, `exists_add_const_even_order_gap_floor`), so their prose statements cannot be matched to them. The docstring of `usedLagWeight_add_shortLagDeficit` still says "in a Sidon set".

## N05 — The equality case is cited as the content of the supplier's §1.3

`SidonSetsAndLinearEquations` §1.3 states the inequality `|A|(|A|−1) ≤ |G|−1`; the equality case `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq` is a Tau Ceti declaration (`TauCeti/Combinatorics/Additive/Sidon/Basic.lean`) that the section does not state. The entry under "From Tau Ceti" suffices.

## N06 — Which rank rows the small maxima of §4.6 use

`J(17,28) = 270`, `J(17,29) = 283`, `J(33,54) = 1051`, `J(33,55) = 1077` and the floor 107 at `q = 64` hold with the labelled rows. With the triangular rows the values are 275, 289, 1060, 1086, and `275 ≥ 273`. Say "with the labelled rows" in that bullet.

## Questions for the author

- The maxima at `k = 129` (16426, 16538 generic; 16450, 16569 labelled) and `k = 257` (65680, 65914), and the record at `q = 512`: my branch and bound did not finish on them. Is there a short dual certificate in the form of (4.6.1), that is a `(d, u, w)`, for each upper bound that could be quoted in the text?
- Are the relaxed maxima `37, 45, 47, 60` for 9 to 12 gaps published anywhere? My search confirms the values through 8 gaps only.

## Earlier findings

- R01 of the previous review (build at the pins): not repaired; the manifest and merge base are unchanged (R01).
- R02 (`primeChainClosed_iff_prefix_selection`): repaired; "`(hI : I ⊆ Finset.Icc 1 G) : PrimeChainClosed p I ↔ …`"; the instance `p = 2`, `G = 1`, `I = {3}` is now excluded and both directions hold.
- R03 (minima for all planar sets): repaired; §2.1 now gives "a completeness argument that needs no classification of cyclic planes", and its table and census reproduce.
- R04 (finite search outputs as targets): partly; the seven finite targets are removed and `CoverBound` rows are hypotheses, but target 4.3.5 still assumes the caps (R03) and the prose remains (C04).
- C01 (description): not repaired (C01). C02 (ledger without Sidon): repaired. C03 (`ShortArcSupplier`): repaired by the paragraph in §4.2. C04 (padding): repaired by §4.7. C05 (`ordCompl`): repaired; target 3.2.1 is removed and the lemmas cited. C06 (names): partly (N04). C07 (six-order floor): partly (C05). C08 (step of (4.4.4), locators): the step is written; locators are not (C07).
- N01, N02, N03, N04, N05: not repaired (N01, N02, N03, N06, N05).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check `{0,2,3}` | differences | `2, 3, 1` distinct; `{0,1,2}`: 1 twice | Check false | R04 |
| 1.1 least diameters | `n = 0…4` | `0, 1, 3, 6, 11` | holds | none |
| 1.2 moments (`sum_windowCount`, `_sq`) | `u = 0`; `A={0,1,4}`, `N=5`, `u=2` | `u=0`: `0 = 0`; sums `6`, `8`, `P = 1` | holds | none |
| 1.3 ledger, lag identity | `{0,1,4}`; `u = 0` | `4 = 7−0−0−3`; `∑(u−d) = u(u−1)/2`, `0` at `u = 0` | holds for every `A` | none |
| 2.1 census (2.1.8) | all `p`-invariant planar sets through 1, all unit dilates | 60, 144, 432, 672 sets; minima 76, 185, 245, 464; 2 minimisers each | holds given §2.3 | none |
| 2.1 unit-mark table | `h(h−1) ≤ v/ℓ − 1` | 32: 12+3; 64: 37+15+8; 81: 31+23+10; 128: 49+7; sums 15, 60, 64, 56 | holds | none |
| 2.1 unit step at other orders | `q = 4` | centred `{7,9,14,15,18}` has no unit | table needed per order | none |
| 2.2 cuts, mex | Fano at `g = 4`, `g = 1` | `{0,1,3}`, mex 4; `{0,2,6}`, mex 1 | holds | none |
| 2.3 centre | Fano; Jones's `{0,1,4,14,16}` | `c = 6`, `D−6 = {1,2,4}`; `c = −140 = 7`, sum 63 | holds | none |
| 2.3.8 uniqueness of the centred translate | `(q+1)b = −∑D` | `b = q∑D = −c` without `hp`, `hfix` | holds; hypotheses unused | C06 |
| 3.1 gap division | pull-back; `p = 1`; `v = 1` | mark `y+j` maps to `x+pj`, `0 < pj < p·d.val < v` | holds | none |
| 3.2.2 prefix equivalence | `p=2`, `G=1`, `I={3}`; `G = 0` | excluded by `hI`; `I = ∅` both sides true | holds | none |
| 3.2.5 score ceiling | composite `p = 4` | chains `r·4^i`, `4 ∤ r`, still unique | holds for `p > 1` | none |
| 3.3 certificates | `(11,27,52456,2)`; `(47,120,128,3)`; `(11,30,976,5)` | `28991824944 < 28991914011`; `793832 < 797160`; `11732854 < 11737530`; next caps not excluded | floors 52457, 129, 977 | none |
| 3.4 `c_p(1/3) > 3/2` | `p = 3,5,7,11,13,101` | `C_p(1/3) = 0.1904, 0.1975, 0.2028, 0.2089, 0.2107, 0.2206 < 2/9` | holds | none |
| 3.5 coefficients | series (3.4.1), exact | `295507/2177280`, `152063/1010880`, `458299/2615625`; `c₂ = 1.6008282361713` | holds | none |
| 3.5 six-order floor | order-ideal relaxation, 200000 sample points | joint `≈ 0.118981 < 0.134951`; `c₆ ≈ 1.603183` | holds; no route in text | C05 |
| 4.1 witness, examples | 13 marks; `(1,3,6,2,5,14)`; `[[1,1]]` | 78 distinct differences, `1…60` once, 61 absent; `1…14` once; 1 twice | holds | none |
| 4.1 relaxed maxima | exhaustive, 0 to 8 gaps | `0, 1, 3, 6, 9, 13, 18, 21, 28` | caps through rank 9 | R03 |
| 4.3.2 `rankRow_of_coverBound` | Fano, `L = 7`, `j = 4` | `CoverBound 7 4` true (6 suppliers < 7); count 3 | false | R02 |
| 4.3.1 triangular rows | `q = 1`; Fano | gaps `1,2 ≤ 1,2`; `1,2,4 ≤ 1,2,4` | holds | none |
| 4.3.5 inventory exclusion | labelled rows on enumerated planar sets, 16 orders | 0 violations; rows need caps 38, 46, 48, 61 | rests on unproved caps | R03 |
| 4.3.4 weight inequality | symbolic | `∑W = d∑I − uk + ∑w_j·#{g ≤ T_j}` | holds; `hJ`, `hd` unused | C06 |
| 4.4 `λ`, constants | third branch; `x = √2` | `λ = 5/√2 − 2 = 1.535534`; `λ/(3√2) = (5−2√2)/6`; value `0.914` at `√2` | holds | none |
| 4.4 floor (4.4.4) | summation of rank caps | loss `(2λ/3)(q/2)^(3/2)`; coefficient `λ/(3√2)` | holds | none |
| 4.5 `L_max(13)` deduction | premise against conclusions | 61: 13 needed and suffice; `48…60`: needs the 11-gap exclusion too | one clause unsupported | R05 |
| 4.6 small maxima | branch and bound | labelled 270, 283, 1051, 1077, 4129, 4181; triangular 275, 289, 1060, 1086, 4154, 4217 | holds with labelled rows | N06 |
| Headline: even-order floor (3.5.3) | `q = 2, 8, 32, 64, 128` | minima `4, 18, 76, 185, 464` against `1.6008·q` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | `Finset.IsSidon` |
| 1.1 | SidonSetsAndLinearEquations §2.4 | yes, on main | yes | `sidonNumber` on `{1,…,N}`, `sidonNumber_isEquivalent` |
| 1.3 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | |
| 2.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | |
| 2.1 | SidonSetsAndLinearEquations §1.3 | yes, on main | partly | the section states the inequality; the equality case is the Tau Ceti declaration (N05) |
| 4.2 | the equality-case declaration, through §2.1 | yes, Tau Ceti at main's pin | yes | |
| 4.4 | SidonSetsAndLinearEquations §1.4 | yes, on main | yes | `card_lt_sqrt_add_rpow_add_one` |
| contracts | SidonSetsAndLinearEquations §2.3 | yes, on main | yes | examples only |

- Source locators checked against the text: 1 (Jones, Example 2.7, `Jones21` lines 326–352: unique zero-sum translate `s₀ = −(q+1)⁻¹c`; it cites Hall 1947, Theorem 4.5, for the multiplier at prime-power order).
- Library declarations opened at main's pin: `Finset.IsSidon` and `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq` (`Sidon/Basic.lean`), `TauCeti.sidonNumber`, `sidonNumber_isEquivalent` (`Sidon/SidonNumber.lean`), `IsSidon.card_lt_sqrt_add_rpow_add_one` (`Sidon/UpperBound.lean`), `singerSet_spec`, `exists_perfect_difference_set` (`Sidon/Singer.lean`); Mathlib `Nat.ordProj_mul_ordCompl_eq_self`, `Nat.not_dvd_ordCompl`, `translate` at the branch's pin. None of the Tau Ceti ones exists at the branch's pin.
- Cross-roadmap citations resolved: 8, all to `SidonSetsAndLinearEquations` on main.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: the targeted build fails (R01); the LaTeX scans are right (N01); the import and choice notes are N03. Elaboration, the `#check` comparison of signatures and the one-tactic probe were not possible; all Lean statements were checked by reading. No `set_option`, no sorry'd data, 90 theorems each ending in `sorry`.
- Downstream use: even-order floor (3.5.3), 5 clauses: `q` even → `ℕ`; planar `D` → §2.1 `IsCyclicPlanar`; largest gap → §2.1 `largestGap`; constant → §3.5 `binaryRoot`; invariance → §2.3 with §§3.1–3.4.
- Downstream use: two-window floor (4.4.4), 5 clauses: planar `D` → §2.1; largest gap → §2.1; constant → §4.4 `twoWindowConstant`; Sidon bound → SidonSetsAndLinearEquations §1.4; summation over rank caps → §4.4, now written out.
- Downstream use: window ledger (§1.3), 4 clauses: `A ⊆ {0,…,N−1}` → §1.2; windows and starts → §1.2; four terms → §1.3; Sidon → SidonSetsAndLinearEquations §1.1, for `LAG ≥ 0` only.

Overlap check: read SidonSetsAndLinearEquations; nothing shared (it owns Sidon sets, Singer's sets and `sidonNumber`; this roadmap owns ordered rulers, general cyclic planar sets, the multiplier theorem and the gap theorems). The open pull requests and main were searched for Golomb rulers, cyclic planar and perfect difference sets and the Hall multiplier; the only other hits are in SidonSetsAndLinearEquations and one mention in AlmostPeriodicityAndBohrSets, neither an owner.

Source independence: 4 passages compared with 1 source (Jones, Example 2.7, against §2.3's centre, its Check, the census step 2 and the reference entry), none shared; the largest share by reliance is the manuscript of Beasley et al. (the only source of Layers 1, 3 and 4, with no locators), which could not be read, so its wording and its table of contents were not compared.

Research link: Layer 2 states the multiplier theorem for cyclic planar difference sets (Hall 1947; Hall and Ryser 1951) for sets first built by Singer (1938); Layers 1, 3 and 4 state results of an unpublished 2026 manuscript of Beasley and collaborators aimed at Erdős's Sidon-set problem. Rests on the README's references.

## Not verifiable

- Hall and Ryser 1951, Theorem 3.1: the publisher's page is on a host the sources service does not classify. Hall 1947: no PDF at its DOI's open page.
- Lu, RealGolomb preprint, Theorem 3.3: Zenodo is not a classified host.
- The manuscript "Erdős #30: What the Ruler Must Keep" v5 and its repository records: the repository host is not classified; no claim of Layers 1, 3 or 4 could be checked against it.
- OEIS A003022, Leech 1956, Golay 1972, the formal-conjectures reference and the journal pagination of Jones's article: not read.
- The relaxed maxima for 9 to 12 gaps (`37, 45, 47, 60`), the inventory maxima at `k = 129` and `k = 257`, and the record at `q = 512`: not reproduced.
- Elaboration of `Suggested.lean` at either pin.

Automatic checks set aside as false positives: the pull-request-number scan flags the bibliographic identifier of a merged pull request of another project's repository, cited as prior art in §1.1 and the References (N02 suggests the merge commit instead).

## Source issues

- **Misprint** in Jones21 at the proof of Proposition 2.8, printed p. 10: the source says the triple is `(m, m+d, m+(p+1)d)`; it should be `(m, m+d, m+(q+1)d)`, as in the definition of `T′`; affects nothing.

## For the human reviewers

- **Scope.** Layers 1, 3 and 4 rest on one unpublished manuscript and repository of the pull request's author (Beasley et al., v5, 5 December 2026), which credits AI model runs with results; no refereed source states their headline theorems.
- **Scope.** Target 2.1.8 (minima 76, 185, 245, 464) and the floors at `q = 32768`, 81, 625 are finite computations kept as Lean targets; I reproduced each, but whether exhaustive-search results belong in a roadmap is yours to decide.
- **Licence.** The README (Scope, "Source rights and notices") says the source repository's licence notice "is prepared locally and has not yet landed on `main`", and that Layer 1 adapts that repository's `Foundation.lean` and `TheoremD.lean`.
- **Licence.** §2.2 names RealGolomb's `subCutGap_mem_intDiffSet` and `cutGap_not_mem_intDiffSet` (Apache-2.0) beside this file's `cutGap_not_mem_differences`; §2.1 overlaps the GPL-3.0-only `d0d1/singer-theorem-lean`. I could read neither repository.
- **Not tested.** The manuscript, the source of most of the roadmap, could not be read: wording and arrangement were not compared with it.
