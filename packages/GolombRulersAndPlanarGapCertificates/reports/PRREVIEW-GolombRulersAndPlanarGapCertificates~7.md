# Review of GolombRulersAndPlanarGapCertificates (pull request #5288 at cf4a8c3)

**Verdict:** accepted

**Summary.** Accepted. Since the head read last time the folder gained one line, the `*Needs:*` line of §4.7, and that line is correct: each declaration §4.7 lists belongs to one of the sections it names. No finding, old or new; `Suggested.lean` is unchanged and elaborates with 90 `sorry` warnings and nothing else. The seven small corrections and three format notes of the previous review are untouched by this change and are repeated below, none blocking; the scope and licence questions remain for the human reviewers.

## C01 — The description is written for an earlier head

The description says "Current head `9c75fc48`" and gives a SHA-256 of `Suggested.lean` beginning `a7311c4e`; the file at this head hashes to `5bb80b2d…`. It mentions neither the changes of the previous head (the paired-chain derivation of the six-order coefficient, `nextMark` by a least clockwise distance, `ordCompl[p]` in place of `primeRoot`, the dropped import) nor the dependency line this head adds to §4.7. Its sentence "The Fano example explains why the upper bound is needed" refers to an example the README does not contain (§4.3 has only the triangular-cap Fano bullet). Update the head, the hash and the list of changes, and drop or supply the Fano sentence.

## C02 — The implementation order contradicts several `*Needs:*` lines, and one target uses a later section

The opening says "no target needs a result proved later", but `planar_census_examples_scoped` stands in §2.1 and its step 2 uses the Hall–Ryser multiplier of §2.3; the Check of §3.3 concludes `G_max ≥ 52457` "for every cyclic planar set of this order", which needs the centred translate of §2.3, while §3.3 lists §§2.1–2.2 and §3.2 only. The numbered list also disagrees with the lines: item 3 calls §2.1–§2.2 "independent of Layer 1" although §2.2 needs §1.1; item 5 gives §3.1 "§2.1 only" against "§§2.1–2.2"; item 7 gives §4.1 a need for §1.1 that its line lacks; item 8 gives §4.3 "§4.1 and §4.2" against "§4.2"; item 9 gives §4.5 "§4.1 and §4.3" and §4.6 "§4.3" against "§4.3" and "§§3.1–3.2, §4.3", and has no entry for §4.7, which now carries a line of its own. Mark the census and the `q = 32768` floor as needing §2.3, and make the list and the lines agree.

## C03 — The floors 29 and 55 in the Checks of §4.6 are stated as consequences, but rest on staircase rows the roadmap only assumes

The third Check of §4.6 says "Thus the corresponding doubling-invariant lower floors are `29` at `q = 16` and `55` at `q = 32`". The maxima are right with the labelled rows, but at cap 28 the rows through rank 8 are active and at cap 54 those through rank 12, and the rows of rank 8 to 12 need exclusions that §4.5 and worked example 4 treat as hypotheses. Write "assuming the staircase rows through rank 8 (respectively 12)".

## C04 — Some paragraphs still describe computations and their records rather than hypotheses and conclusions

§4.6 has "Define separate LP-relaxation and integer-inventory predicates. Exact rational dual feasibility may certify the former"; §2.1 ends with a "Replay:" pointer into the source repository and "discharging it requires the enumeration as a certificate"; §4.5 and §4.6 speak of "source receipts"; the consumers are "certificate generators" and "Exact-cover solvers". State what is assumed and what follows, as §4.3 and §4.5 do, and keep the repository pointers in the References.

## C05 — Two targets still carry hypotheses they do not use

`eq_centeredPlanarSet_of_zero_sum_of_dilate` assumes `hp`, `hpq` and `hfix`, although `E = D + b` and `∑E = 0` alone force `b = −c(D)` because `q + 1` is invertible modulo `v`; `inventory_rankWeight_bound` needs neither `hJ` nor `hd`. Drop them or say what each is kept for.

## C06 — Layers 3 and 4 give no locator into the manuscript at their main claims

(3.3.1), (3.4.2), (3.5.1), (4.4.2) and (4.6.1) cite nothing, and the manuscript is cited only as a whole in the References. Give its section or theorem number at each.

## C07 — Five definitions of `Suggested.lean` are used by no statement, and one docstring calls hypotheses "checked"

`checkedStaircaseCaps`, `labelledRankThreshold`, `GenericHalvingInventory`, `LabelledHalvingInventory` and `relaxedCoverMaximum` (with `relaxedCoverMaximumMarks`, which §4.7 already names) occur in no theorem. The docstring of `checkedStaircaseCaps` says "The checked sharper staircase", while the README treats the rows from rank 8 on as hypotheses. Either remove the unused definitions or state the instance they are for, and reword the docstring to "recorded".

## N01 — Two Mathlib names in `*Needs:*` lines do not exist at the pin

`Fin.rotate` (§2.1) and `List.Sorted` (§4.3) occur nowhere in the pinned Mathlib; the pin has `finRotate` and `List.SortedLT`/`List.SortedLE`.

## N02 — Remaining process wording and two slips

"Adapted-corpus provenance", "The prototype", "for this draft", "The local PDF and `part1_v5.tex` … are the manuscript sources used" (Scope and References); §1.3 names `TheoremA.lean` where the provenance paragraph names `TheoremD.lean`; §4.7 lists the `611` comparison twice.

## N03 — The module docstring does not say which headline statements are not stated

The general floor (3.4.3) for arbitrary `p, t` and the integer envelope (4.4.2) have no Lean statement (only their specialisations do); the docstring could name them and say why.

## Previous findings

The previous review (of `2aafc6e`) had no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 (description for an earlier head) — not repaired: the description still says "Current head `9c75fc48`" (C01 here).
- C02 (implementation order against the `*Needs:*` lines) — not repaired: the list is unchanged; §4.7 now has a line the list does not reflect (C02 here).
- C03 (floors 29 and 55 stated unconditionally) — not repaired (C03 here).
- C04 (computations and records) — not repaired (C04 here).
- C05 (unused hypotheses) — not repaired (C05 here).
- C06 (no locators in Layers 3–4) — not repaired (C06 here).
- C07 (unused definitions, "checked" docstring) — not repaired (C07 here).
- N01, N02, N03 — not repaired (N01–N03 here).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.7 `*Needs:* §§1.2–1.3, 2.2, 3.1, 3.5, 4.1–4.2, 4.5` | each declaration §4.7 lists, located in the README and in the Lean file | `window_*_014` → 1.2–1.3; `cutAt_excess_identity` → 2.2; three division instances → 3.1; `binaryC2_exact`, `jointSixC_exact` → 3.5; run-cover items → 4.1; anchored example → 4.2; staircase witness, `relaxedCoverMaximumMarks` → 4.1, 4.5 | line complete, all sections earlier | none |
| `jointSixC_exact` (cited by §4.7) | exact rationals | `295507/2177280 − 1/1296 = 293827/2177280` | true | none |
| `atLeastOnce_not_exactOnce_example` (cited by §4.7) | `[[1,1]]`, cutoff 2; witness with `[61]` | supplier counts `{1: 2, 2: 1}`; 13 gaps, sum of the 12-gap run 133, `1..61` each supplied once | true | none |
| `rotationAnchoredSuppliers_not_all_infixes` (cited by §4.7) | Fano `{0,1,3}`, `d = 2` | one ordered pair with difference 2 | first conjunct true | none |
| the `611` comparison (cited by §4.7) | integers | `81·611³ = 18476029611 < 18561882564 = (8·131² − 8·131 + 2)²` | true | none |

The rows for all other statements stand as in the previous review, of `2aafc6e`; the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | no other roadmap (own sections only) | — | — | the changed line cites §§1.2–1.3, 2.2, 3.1, 3.5, 4.1–4.2, 4.5 of this README, all present |

- Source locators checked against the text: 0 (the changed passage has none; of the seeded sample only §4.7 falls in the change, and it cites no source).
- Library declarations opened at the pin: 0 new (the change names none).
- Cross-roadmap citations resolved: 0 new; the seven citations of SidonSetsAndLinearEquations are untouched.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration at the head: exit 0, 90 `sorry` warnings, no other diagnostic; `Suggested.lean` is byte-identical to the file read at `2aafc6e` (no `set_option`, no sorry'd data, imports of Mathlib and Tau Ceti modules only).
- Changes outside the folder against main: none. No other open pull request changes this roadmap; no cited id is dropped by one.
- Automatic checks: one form check failed (below); all others pass.

Overlap check: read SidonSetsAndLinearEquations (on main and at its open revision); nothing shared (it owns Sidon sets, Singer's sets and `sidonNumber`; this roadmap owns ordered rulers, general cyclic planar sets, the multiplier and the gap theorems).

Source independence: changed passages only; 1 passage compared (the added dependency line, which is section numbers and has no counterpart in any source), none shared; largest share Hall–Ryser, Theorem 3.1, 4 of about 12 locators, not readable, so its contents were not compared; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layer 2 states the multiplier theorem for cyclic planar difference sets (Hall 1947; Hall and Ryser 1951) with the zero-sum translate of Jones (2021, Example 2.7); Layers 1, 3 and 4 state results of an unpublished 2026 manuscript of Beasley and collaborators on Erdős's Sidon-set problem. Rests on the README's references and on Jones's text.

## Not verifiable

- The manuscript "Erdős #30: What the Ruler Must Keep" v5 and the records of its repository: the host is in no licence class; no claim of Layers 1, 3 or 4 was checked against them (the mathematics was recomputed in the previous review).
- Hall and Ryser 1951, Theorem 3.1, and Hall 1947: no readable copy.
- The RealGolomb preprint, the d0d1 repository, the `formal-conjectures` commit, Leech 1956, Golay 1972 and OEIS A003022: not read.
- The exclusions behind the staircase rows of rank 8 to 13, the maxima at `k = 129` and `k = 257`, the caps 211, 418 and 829, and the floor 107 at `q = 64`: not reproduced.

Automatic checks set aside as false positives: the scan for pull-request numbers flags the bibliographic identifier of a merged pull request of another project's repository, cited as prior art in the References beside its merge commit.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 1, 3 and 4 rest on one unpublished manuscript and repository of the pull request's author (Beasley et al., v5, 5 December 2026), which credits AI model runs with results; no refereed source states their headline theorems.
- **Scope.** `planar_census_examples_scoped` and the floors at `q = 32768`, 81, 625 are finite computations kept as Lean targets (§2.1 says the census "requires the enumeration as a certificate"). Whether such targets belong in a roadmap is yours to decide.
- **Licence.** The Scope section says Layer 1 adapts the source repository's `Foundation.lean` and `TheoremD.lean`, under a scoped Apache-2.0/CC BY 4.0 approval that "does not establish a repository-wide licence". The repository was not read.
- **Licence.** §2.2 names RealGolomb's `subCutGap_mem_intDiffSet` and `cutGap_not_mem_intDiffSet` (Apache-2.0) beside this file's `cutGap_not_mem_differences`; §2.1 overlaps the GPL-3.0-only `d0d1/singer-theorem-lean`. Neither repository was read.
- **Not tested.** Hall–Ryser and the manuscript could not be read: wording and arrangement were not compared with them.
