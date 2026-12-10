# Review of GolombRulersAndPlanarGapCertificates (pull request #5288 at 9c75fc4)

**Verdict:** accepted

**Summary.** Accepted: the five findings of the previous review are repaired and the repairs introduce no new defect. The branch now carries main's pins and `Suggested.lean` elaborates with its 90 `sorry` warnings and nothing else; `rankRow_of_coverBound` has the bound `j ≤ q + 1`; the inventory exclusion takes an arbitrary staircase with its `CoverBound` rows as hypotheses; the Check of §1.1 and the deduction of §4.5 are true as written. Six small corrections and six format notes remain, none blocking, most carried from the previous review; the scope and licence questions are still for the human reviewers.

## C01 — The description cites a Fano example that the README does not contain

The description says of the repaired rank row "The Fano example explains why the upper bound is needed". The only Fano bullet of §4.3 (line 510) is about the first three triangular caps; nothing in the README shows the failure without `j ≤ q + 1`. Either drop the sentence, or add the instance to the Checks of §4.3 as a negative control: for `D = {0,1,3} ⊆ ℤ/7`, `CoverBound 7 4` holds (three gaps give at most 6 suppliers) while only 3 gaps are at most 7.

## C02 — The implementation order and two `*Needs:*` lines disagree with what the sections use

Carried from the previous review, unchanged. Item 3 says §2.1–§2.2 are "independent of Layer 1", but §2.2 lists §1.1; item 5 gives §3.1 "§2.1 only" against "§§2.1–2.2"; item 7 gives §4.1 a need for §1.1 that its line lacks; item 9 omits §§3.1–3.2 from §4.6; and "a multiplier is invoked only in §2.3" overlooks that §3.4 lists §2.3 and that the floors of §3.3 for every planar set use the centred translate. In the rewritten paragraph of §4.3 (lines 498–505) the halving closure "With doubling invariance" is the gap-halving statement of §3.1 and `CoverBound` is defined on the covers of §4.1, yet the line reads "*Needs:* §4.2". Add §3.1 and §4.1 there, §2.3 to §3.3, and make the list agree with the lines.

## C03 — Some paragraphs still describe computations and their records

Partly repaired: item 2 of §4.5 and the ownership sentence of the Scope section now state hypotheses. What remains: §4.6 ("Define separate LP-relaxation and integer-inventory predicates. Exact rational dual feasibility may certify the former"), the "Receipts" of worked example 4 and "recomputed exactly here (0/1 MILP, …)" of example 6, the "Replay:" pointer of the census in §2.1, and the consumers "certificate generators" and "Exact-cover solvers". State what is assumed and what follows, as §4.3 and §4.5 now do.

## C04 — The six-order coefficient `C₂ − 1/1296` is still given with no derivation

Unchanged in §3.5 (lines 438–447): the text says neither where `1/1296` comes from nor why (3.5.4) holds; "weaker independent-receipt coverage" tells a reader nothing. The floor is true (the order-ideal relaxation over the chains `r·2^i·3^j` at `t = 11/27` has coefficient about `0.118981 < 293827/2177280`), so give the route, or define the coefficient by that relaxation and state `C₆` as an upper bound for it.

## C05 — Three targets carry hypotheses they do not use

Unchanged: `eq_centeredPlanarSet_of_zero_sum_of_dilate` assumes `hp`, `hpq`, `hfix`, though `E = D + b` and `∑E = 0` already force `b = −c(D)`; `inventory_rankWeight_bound` does not need `hJ` or `hd`; `hL` of `existsUnique_shortArcSupplier` is unused, as §4.2 itself says. Drop them, or say what each is kept for.

## C06 — Layers 3 and 4 still cite no source at any claim

No statement of §§3.1–3.5 or 4.1–4.6 carries a locator; the manuscript is cited only as a whole in the References. Give its section or theorem numbers at (3.3.1), (3.4.2), (3.5.1), (4.4.2) and (4.6.1).

## N01 — Layers 3 and 4 and the Worked examples are still in LaTeX

From §3.1 on the mathematics is in `$…$` and `$$…$$`, including the heading of §4.5; Layers 1 and 2 and the rewritten paragraphs of §4.3 and §4.5 use Unicode and code spans.

## N02 — Process narrative in the README

"rather than the earlier sampled 272", "replayed twice with independent programs", "The roadmap was rebuilt with AI assistance …", "is prepared locally and has not yet landed on `main`", "Adapted-corpus provenance", and the number of another project's pull request in §1.1 (its merge commit is the stable reference).

## N03 — Imports and three definitions

`import Lean.Elab.Tactic.Omega` is an import of another package. `nextMark` picks its gap with `Classical.choose`, though the gap leaving a mark is unique. `translate` and `dilate` are the pointwise `b +ᵥ D` and `(p : ZMod v) • D`.

## N04 — Names

`cutAtGap D i` (§2.2) is in code font and declared nowhere; many Lean theorems are not named in the README; the docstring of `usedLagWeight_add_shortLagDeficit` still says "in a Sidon set".

## N05 — The equality case is cited as the content of the supplier's §1.3

`SidonSetsAndLinearEquations` §1.3 states the inequality; the equality case is the Tau Ceti declaration `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`. The entry under "From Tau Ceti" suffices.

## N06 — Which rank rows the small maxima of §4.6 use

`J(17,28) = 270`, `J(17,29) = 283`, `J(33,54) = 1051`, `J(33,55) = 1077` hold with the labelled rows (the triangular rows give 275, 289, 1060, 1086). Say "with the labelled rows" in that bullet.

## Questions for the author

- The maxima at `k = 129` and `k = 257` and the relaxed maxima `37, 45, 47, 60` for 9 to 12 gaps are now premises only; is there a published or short dual certificate for each that the worked examples could quote?

## Previous findings

- R01 — repaired: the branch contains main's `5c95ab4`, pins Tau Ceti `f98bd9c`; the file elaborates with 90 `sorry` warnings and no other diagnostic; nothing outside the folder differs from main.
- R02 — repaired: "`(hj : j ≤ q + 1) (h : CoverBound L j)`"; the Fano instance `L = 7`, `j = 4` is excluded, and §4.3 says "For `1 ≤ j ≤ q + 1`".
- R03 — repaired: "`(T : ℕ → ℕ) (hT : ∀ j ∈ Finset.Icc 1 (q + 1), CoverBound (T j) j)`", `hM` over `RankedInventory T (q + 1) I → HalvingClosed I`; "The numeric staircase is one instance of the hypotheses."
- R04 — repaired: "Sorting `{0,1,2}` is not a Golomb ruler because distance 1 occurs twice".
- R05 — repaired: "The minimum of 12 gaps for cutoffs 48 through 60 uses the separate exclusion of all covers through 48 with at most 11 gaps, together with the 60-label witness."
- Small corrections and format notes of the previous review: C01 (description) repaired except one sentence (C01 here); C02 (editing residue) repaired; C03 not (C02); C04 partly (C03); C05, C06, C07 not (C04, C05, C06); N01–N06 not (N01–N06).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3.2 `rankRow_of_coverBound` | Fano `L=7`: `j=4`, `j=3`; `j=0`; `L ≥ largestGap`; `L < largestGap` | `j=4` excluded by `hj`; `j=3`: `3 ≤ 3`; all gaps short: count `q+1 ≥ j`; else §4.1.4 cover has count gaps | holds | none |
| 4.3.5 `largestGap_gt_of_inventory_exclusion` | Fano, triangular `T`, `M=3`; `q=4`, `D={3,6,7,12,14}`, `M=7,8,9` | Fano: only `{1,2,3}`, sum 6 ≠ 7, `3<4`. `q=4`: gaps `1,2,3,5,10`; `M=7`: max 20; `M=8`: none sums 21; `M=9`: `{1,2,3,6,9}` sums 21 | holds; at `M=9` premise fails, no conclusion | none |
| 4.3.5 proof route | `largestGap ≤ M` | gap inventory is ranked (4.3.3), halving-closed (`v` odd), capped, sum `v` (gaps distinct) | contradiction with `hM` | none |
| 4.3 staircase rows | `T_j = RelaxMax(j−1)+1` | `0,1,3,6,9,13,18,21,28` gives `1,2,4,7,10,14,19,22,29`; `37,45,47,60` gives `38,46,48,61` | consistent with the list | none |
| 1.1 Check `{0,1,2}` | differences | `1, 2, 1`: distance 1 twice | Check true | none |
| 4.5 item 2 | premises against conclusions | through 61: 12 excluded, 60-run plus `(0,61)` has 13; 48–60: 11-gap exclusion at 48 and 12-gap witness | each clause has its premise | none |
| 4.5 `L_max(13) = 60` | `sSup` boundedness | one 12-gap run has 78 suppliers, set bounded; witness gives 60, exclusion gives ≤ 60 | holds | none |
| One-tactic probe, two changed theorems | `simp_all`, `omega`, unfolding, `rfl` | none closes either | not padding | none |

The rows for untouched statements stand as in the previous review, of `88b4bf0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SidonSetsAndLinearEquations §1.1 | yes, on main | yes | `Finset.IsSidon`, at the pin in `Sidon/Basic.lean` |
| 1.1 | SidonSetsAndLinearEquations §2.4 | yes, on main | yes | `TauCeti.sidonNumber`, `sidonNumber_isEquivalent`, at the pin in `Sidon/SidonNumber.lean` |

- Source locators checked against the text: 0 (the changed passages carry none).
- Library declarations opened at the pin: `Finset.IsSidon` (`TauCeti/Combinatorics/Additive/Sidon/Basic.lean`), `TauCeti.sidonNumber`, `TauCeti.sidonNumber_isEquivalent` (`TauCeti/Combinatorics/Additive/Sidon/SidonNumber.lean`).
- Cross-roadmap citations resolved: 2 in the changed sections, both to `SidonSetsAndLinearEquations` on main.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration at the head: exit 0, 90 `sorry` warnings, no other diagnostic; 90 theorems; no `set_option`, no sorry'd data. The file's SHA-256 agrees with the description's.
- Changes outside the folder against main: none.
- Automatic checks: the LaTeX scans are right (N01); the import and choice notes are N03.

Overlap check: read SidonSetsAndLinearEquations; nothing shared (it owns Sidon sets, Singer's sets and `sidonNumber`; this roadmap owns ordered rulers, general cyclic planar sets and the gap theorems). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 6 changed passages (the Check of §1.1, §4.3, §4.5, worked examples 4–5, the Scope sentence, the module docstring), none carrying a source locator, compared with no source; the largest share by reliance remains the manuscript of Beasley et al., which could not be read, so wording and table of contents were not compared with it.

Research link: Layer 2 states the multiplier theorem for cyclic planar difference sets (Hall 1947; Hall and Ryser 1951) for sets first built by Singer (1938); Layers 1, 3 and 4 state results of an unpublished 2026 manuscript of Beasley and collaborators aimed at Erdős's Sidon-set problem. Rests on the README's references.

## Not verifiable

- The manuscript "Erdős #30: What the Ruler Must Keep" v5 and its repository records: not readable from a classified host; no claim of Layers 1, 3 or 4 was checked against it.
- Hall and Ryser 1951, Hall 1947, the RealGolomb preprint, OEIS A003022: not read (as in the previous review).
- The relaxed maxima for 9 to 12 gaps and the inventory maxima at `k = 129` and `k = 257`: not reproduced; they are now hypotheses and worked examples only.

Automatic checks set aside as false positives: the pull-request-number scan flags the bibliographic identifier of a merged pull request of another project's repository, cited as prior art in §1.1 and the References (N02 suggests the merge commit instead).

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 1, 3 and 4 rest on one unpublished manuscript and repository of the pull request's author (Beasley et al., v5, 5 December 2026), which credits AI model runs with results; no refereed source states their headline theorems.
- **Scope.** Target 2.1.8 (minima 76, 185, 245, 464) and the floors at `q = 32768`, 81, 625 are finite computations kept as Lean targets; the previous review reproduced each. Whether exhaustive-search results belong in a roadmap is yours to decide.
- **Licence.** The README (Scope, "Source rights and notices") says the source repository's licence notice "is prepared locally and has not yet landed on `main`", and that Layer 1 adapts that repository's `Foundation.lean` and `TheoremD.lean`.
- **Licence.** §2.2 names RealGolomb's `subCutGap_mem_intDiffSet` and `cutGap_not_mem_intDiffSet` (Apache-2.0) beside this file's `cutGap_not_mem_differences`; §2.1 overlaps the GPL-3.0-only `d0d1/singer-theorem-lean`. Neither repository was read.
- **Not tested.** The manuscript, the source of most of the roadmap, could not be read: wording and arrangement were not compared with it.
