# Review of CFSGBasicProperties (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `b09145d`, with the pull request's title and description read against this head. The *Needs:* line of §8.5 now names the two library theorems that turn the average characteristic polynomial of `Co0` into dimensions of invariants; both exist at the pins and state what the derivation uses, and the title and description agree with the folder's change. Accepted: no finding; one small correction and one format note, both in untouched text and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README §4.2 (lines 613 and 639) cites `TauCeti.CosetTable.index_eq_of_check`, which the pinned Tau Ceti does not declare

A reader who searches for the equality case of the coset-table bound finds nothing. At the pin, `GroupTheory/Coset/Table.lean` declares `TauCeti.CosetTable.index_eq_iff_injective` (a certified table on `k` points gives index exactly `k` iff the named cosets are distinct) and `index_eq_iff_injective_of_edges`; `index_eq_of_check` occurs nowhere in the pinned sources. Replace the name in both places; a separate pull request would do.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## Previous findings

The previous report (of `b09145d`) had no finding; its remarks were two small corrections and one format note.

- C01 (previous) — repaired: "*Needs:* §§4.5, 8.2; Tau Ceti `TauCeti.ClassData`, `LinearMap.trace_exteriorPower_map`; Mathlib `Matrix.charpoly`, `FDRep.average_char_eq_finrank_invariants`." The single Tau Ceti theorem packages the three declarations named before; no new problem.
- C02 (previous) — not repaired: lines 613 and 639 still read `TauCeti.CosetTable.index_eq_of_check`; untouched text, repeated above as C01.
- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 trace identity against Tau Ceti `LinearMap.trace_exteriorPower_map` | `γ = −1` on `ℚ²⁴`; `n = 1`, `γ = 1` | pin: `tr(⋀ʳf) = (−1)^r · charpoly.reverse.coeff r`. `γ = −1`: reverse of `(t+1)²⁴` has coefficient `C(24,r)`; trace `(−1)^r C(24,r)`. `n = 1`: `t − 1`, reverse `1 − t`, `r = 1`: `1 = (−1)(−1)` | README's `t^{n−j}` coefficient is the reverse's `t^j` coefficient; same sign | none |
| §8.5 averaging against Mathlib `FDRep.average_char_eq_finrank_invariants` | trivial group, `n = 1`; `{±1}` on `ℚ` by sign; `k = ℚ`, `G = Co0` | pin: `(card G)⁻¹ Σ χ(g) = finrank invariants`, needs `card G` invertible in `k`. Trivial: `1 = 1`. Sign: `(1 − 1)/2 = 0 = dim` | hypothesis holds over `ℚ`; applied to `⋀^j W` gives the README's `dim (⋀^j W)^G` | none |
| §8.5 *Needs:* line (changed) | each of its six items | §4.5 line 716, §8.2 line 1150 present; `TauCeti.ClassData` present; the two new names present at the pins; `Matrix.charpoly` present | every item resolves and is used by the statement | none |
| §4.2 coset-table name (untouched) | pin `GroupTheory/Coset/Table.lean` | `index_eq_iff_injective` at the pin; `index_eq_of_check` absent | wrong name | C01 |
| §1.2 sources (untouched) | References list | Bourbaki cited at lines 325, 341; no entry | missing entry | N01 |

The rows for untouched statements stand as in the previous review, of `b09145d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | CFSGBasicProperties §4.5 | yes | yes: complete conjugacy data as `ClassData` | own roadmap, earlier layer |
| §8.5 | CFSGBasicProperties §8.2 | yes | yes: `Co0 = Aut(Λ)`, its Conway generators and order | own layer |
| §8.5 | Tau Ceti `LinearMap.trace_exteriorPower_map` | yes (`LinearAlgebra/ExteriorPower/Trace.lean`) | yes: finite free module over a commutative ring, so `ℚ²⁴` | new in this head |
| §8.5 | Mathlib `FDRep.average_char_eq_finrank_invariants` | yes (`RepresentationTheory/Character.lean`) | yes: `Nat.card G` invertible in the field | new in this head |
| LevelOneAutomorphicFormsForClassicalGroups §8.5 and its contract | CFSGBasicProperties §8.5 | yes | yes | consumer, unchanged |

- Library declarations opened at the pins: 5 (`LinearMap.trace_exteriorPower_map` and `LinearMap.neg_one_pow_mul_trace_exteriorPower_map`, `FDRep.average_char_eq_finrank_invariants`, `TauCeti.CosetTable.index_eq_iff_injective`, `TauCeti.CosetTable.index_eq_iff_injective_of_edges`); Mathlib has no `trace_exteriorPower_map`, so the Tau Ceti attribution is right.
- Source locators: none in the changed lines; the locator of §8.5 (Chenevier–Taïbi, formula (1)) is unchanged and was checked in the previous review. The seeded sample falls wholly in untouched text.
- Record against the merge base: 25 lines added, 0 removed; 1 heading added (§8.5), none removed or retitled; 0 Lean declarations changed.
- Pull request text against this head: the title; the count "82 new units in 23 supplier roadmaps" (the table of new units has 23 rows summing to 82, with the row "CFSGBasicProperties | §8.5"); "README files (48) and six Lean files" (the change has 48 README files and 6 Lean files); the LevelOne paragraph's "CFSGBasicProperties §8.5 (the conjugacy classes of `Co0` and its average characteristic polynomial, CT19a formula (1))"; and that suppliers otherwise gain only list and reference entries (here one References entry). All agree with the head; the part of the description past the quoted cut was not read.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass for this folder (see the line on checks set aside). Dependency check output: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the seven open pull requests it lists conflict with this one only in other roadmap folders.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the change touches no object).

Source independence: changed passages only: 1 passage (the *Needs:* line of §8.5, a list of section numbers and library names) compared with 1 source (Chenevier–Taïbi, p. 1), none shared; largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample (§§3.3, 4.3, 4.5, 5.3, 6.3, 7.2, 7.3, 7.9, 7.10, 8.1, 8.4, 10.3, 10.5, 11.2, 11.4) lies in text the change does not touch and was not reread in this incremental round.
- The description is quoted with a cut; what follows the cut was not checked.

Automatic checks set aside as false positives: my own run of the full check reported, as changes outside the folder, the other roadmap folders that this same pull request changes; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
