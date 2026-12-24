# FIX-PKG-PressureLawsAndTaggedPacketsPartIV~2

Repair of the review REV-PKG-PressureLawsAndTaggedPacketsPartIV (one finding F01, three small
corrections C01–C03, one format note N01). Files changed: `packages/PressureLawsAndTaggedPacketsPartIV/README.md`
only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and
`additions/` are unchanged.

## F01 (P2) — applied differently

Verified at the head of the roadmap pull request of PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f;
merge order line 64, this roadmap line 537): §0.15(a) is 1.1(c) word for word; §0.15(c) holds the
composition, injective, constant, pair and product clauses of 1.1(f); §0.15(d) is the triangular law;
§0.15 is stated for every flow with the flow laws, the generality of 1.1. Part XI's needs and contracts
name only PressureLawsAndTaggedPackets and Mathlib, so the new edge is downward.

Old → new: 1.1(c) and those clauses of 1.1(f) are now marked "(PressureLawsAndTaggedPacketsPartXI §0.15(a)/(c)/(d), cited)";
their routes (and the convexity fact only (c) used) are replaced by "cited"; Needs, Layer 1
Dependencies, Status, the Layer 1 opening, Scope and a new `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`
contract follow. The false consumer clause on Part XI is deleted.

Applied differently in one point: the third clause of 1.1(d) stays in its filed, general form
(every u ≤ exact(d, f), all starts). Part XI §0.15(b) is only its case u = exact(d, f), x = d with every
s_i ≥ 0 (then exact(0, f) ≤ reveals(s)). Replacing the clause by §0.15(b) would cover less than the
filed §1(d). The clause follows from the second clause of (d), which Part XI does not state, and the
route and Scope now say that §0.15(b) is its special case. Witness: with one desk of entropy e and
s = −1, u = exact(1, id), x = 2, the clause gives Q(v, −1, exact(1, id)) ≤ 2e, which the ready law
confirms with equality; §0.15(b) does not apply, because its start is negative.

Pattern repaired:
- PressureLawsAndTaggedPacketsPartXII (#8367 at 579253b, merge order line 63) §0.4(b) states the box bounds of
  4.8(c) verbatim (same box(c, s), same two hypotheses, any number field K, r_K of
  PressureLawsAndTaggedPackets §2.12). 4.8(c) now cites it, keeping the determinant identity and the
  tilings of O_K. Needs, Dependencies (marked as clause (c)'s), Status, Scope and a new
  `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII` contract are updated. Part XII names
  this roadmap only in prose.
- PressureLawsAndTaggedPacketsPartXII §0.2(e) restates parts of 1.1, but under "Assume Grading" (the
  opening of its §0.2), so only for the flow of a setup with Grading. 1.1 states them for every flow
  and keeps them; Scope says how the two differ.
- The consumer clause "PressureLawsAndTaggedPacketsPartXII on 2.2, 2.3, 2.12, 3.6, 3.7, 4.8 and 4.9"
  was false in the same way: Part XII cites no section of this roadmap on any needs line or contract. It
  is deleted.
- No other roadmap, open or on main, states these objects. Checked with `roadmaps grep` for "triangular
  law", "box(c, s)" and the shift identity; the only other hits are unrelated triangular distributions
  (StandardDistributions, DifferentialEntropyAndEntropyPower).

## C01 (small correction) — not actionable in this package: PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII are board designs, not roadmaps of the repository or of an open roadmap pull request

The review itself makes the correction conditional ("When Parts II and III are in the repository").
`roadmaps list` (2026-12-23) shows no pull request for either. On a scratch copy, signing one id
(`PressureLawsAndTaggedPacketsPartIII §3.6` on the needs line of 3.6) makes the section check report
19 blocking `UNRESOLVED … no roadmap has that name` lines. The bare "Name id" form stays until the two
parts are content pull requests.

## C02 (small correction) — not actionable in this package: the two supplier sections are this package's additions, not yet on the suppliers' main

The review again makes this conditional ("once they stand there"). On a scratch copy, narrowing the
needs lines of 4.8 and 5.10 to `SieveMethodsAndPrimePatterns §0.12` and
`LowRankRandomizedAndTensorApproximation §§3.1 and 3.6` gives two blocking
`UNRESOLVED … not in the README` lines. The exact ids stay in the Dependencies paragraphs, the routes,
Scope and the contracts, as before. The ids are still free on main: SieveMethodsAndPrimePatterns
Layer 0 ends at `### 0.11a`, and LowRankRandomizedAndTensorApproximation Layer 3 ends at `### 3.5`.

## Small corrections and notes applied

- C03: in the route of 3.5(e), "balls" → "open balls", and "within δ/4 of y_j" → "at distance less
  than δ/4 from y_j" (recomputed below).
- N01: Conventions and Downstream consumers now say that a family citation "§n" means minor id n
  "for n from 1 to 11".

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) = Part XI §0.15(a) | one desk of entropy e, s = 0, t = exact(1, id), x = 2 | left Q(v, 2, reveals(3)) = Q(v, 3, 0) + e = e; right Q(v, 0, reveals(1)) = e | equal; same text in both roadmaps | cited |
| 1.1(d) third clause against Part XI §0.15(b) | one desk, s = 0, t = 0, u = exact(2, id), x = 2; s = −1, u = exact(0, id), x = 0; s = −1, u = exact(1, id), x = 2 | 2e ≤ 0 + 2e (equality); hypothesis exact(0, id) ≤ reveals(−1) fails, so no claim (§0.15(b) excludes it by s ≥ 0, its own Check gives e > 0); 2e ≤ 0 + 2e, true by the ready law, outside §0.15(b) | the clause here is strictly more general | kept, special case named |
| 1.1(f) cited clauses | two one-desk contexts; fresh desk on A twice, f = g = u = id | ent(id × id) = e₁ + e₂; triangular 2 log#A ≤ ent((y + y′, y′)) = 2 log#A | same statements as Part XI §0.15(c), (d) | cited |
| 1.1(f) kept clauses, new route "(b) at s = 0, d = 1" | f injective; f arbitrary, one desk | ent(f) = Σ(1 − 0)e_i; exact(1, f) bounded by 1 gives ent(f) ≤ e; f = g gives equality in the factoring bound | true | route sentence |
| 4.8(c) box bounds = Part XII §0.4(b) | K = ℚ, c = 0, s = 100, r_ℚ = 1 and 2 | #box = 101; upper: log 101 = 4.61512 ≤ log 102 = 4.62497 (r = 1), ≤ log 104 = 4.64439 (r = 2); lower: log 98 = 4.58497, log 96 = 4.56435 ≤ 4.61512 | true; identical hypotheses in both roadmaps | cited |
| 3.5(e) route with open balls | p_a = 1, δ = 0.4, y_j = 0.1, x′ = 0.2, z = 5, e = −0.1, f_j = 4.8 | closed ball: translate 5.2 is the endpoint of (4.8, 5.2), excluded; open: \|x′ − y_j\| + \|e\| < δ/4 + δ/4 = δ/2, strict | the statement holds; the route needed open balls | C03 applied |
| Scope: Part XII §0.2(e) is for Grading flows | the opening of Part XII §0.2 | "Assume Grading (PressureLawsAndTaggedPackets §2.3)" | true | sentence added |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes, head of #8338 (820666f) | yes | (a) shift invariance; (c) composition, injective, constant, pair, product; (d) triangular law; every flow with the flow laws |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes, head of #8367 (579253b) | yes | (b): the same box(c, s), the same two hypotheses, any number field, r_K of PressureLawsAndTaggedPackets §2.12 |

## Checks

Elaboration, run from the content checkout:
`lake env lean packages/PressureLawsAndTaggedPacketsPartIV/Suggested.lean`. The output is five warnings,
all `declaration uses 'sorry'` (lines 77, 87, 129, 138, 148), and no error. The file is unchanged, so the
twelve elaborated signatures compared at the package stand and no `#check @name` comparison was
needed. No
Lean name was added to or removed from the README.

Dependency check:

    depcheck: 96 roadmaps, 415 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line. A control copy with a needs item on a roadmap later in the
order printed a `moved:` line, so the check reads needs-line edges; the edges to Parts XI and XII are
downward.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 579253b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 5aa91f90c1c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` reports only the two addition units, SieveMethodsAndPrimePatterns §0.12 and
LowRankRandomizedAndTensorApproximation §3.6, both written by this package. Ownership against open
pull requests was checked with `roadmaps grep` and `roadmaps show` over main and the open heads.

## For the maintainer

- No section id of this roadmap changed. Consumers that cite 1.1(c), 1.1(f) or 4.8(c)
  (ActivationOfProjectedProducts, InterpolationAtRetainedPlaces, GlobalAndLocalRegisters, Parts V and
  X) still find those clauses, now marked as cited.
- This roadmap now depends on the open pull requests of PressureLawsAndTaggedPacketsPartXI (#8338) and
  PressureLawsAndTaggedPacketsPartXII (#8367). Both are earlier in the merge order (lines 64 and 63).
- Part XI §0.15 and §1.4(b) overlap Part XII §0.2(e) and §0.4(b), and Part XII is earlier (63 against
  64). Part XII's §0.2(e) is under Grading and Part XI's §0.15 under the flow laws alone. Settling that
  overlap is for those two roadmaps, not this package. This roadmap cites each statement from the one
  that states it at its generality.
- The review's question for the author is not a finding and changes nothing here. It concerns the
  sentence of PressureLawsAndTaggedPackets that places the instances in a planned
  PressureLawsAndTaggedPacketsPartII; correcting it is that roadmap's job.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| §1(c) | 1.1(c) | cited: PressureLawsAndTaggedPacketsPartXI §0.15(a), the same statement |
| §1(d) | 1.1(d) | same; its third clause is kept and contains PressureLawsAndTaggedPacketsPartXI §0.15(b) as the case u = exact(d, f), x = d, starts ≥ 0 |
| §1(f) | 1.1(f) | composition, injective, constant, pair and product clauses cited: PressureLawsAndTaggedPacketsPartXI §0.15(c); triangular law cited: PressureLawsAndTaggedPacketsPartXI §0.15(d), the same statements; the other clauses as before (nonnegativity cited from PressureLawsAndTaggedPackets §1.8) |
| §8(c) | 4.8(c) | box bounds cited: PressureLawsAndTaggedPacketsPartXII §0.4(b), the same statement; the determinant identity and the tilings reworded as before |
| §5(e) | 3.5(e) | same statement; route corrected to open balls (C03) |

No filed statement is corrected: every change is a citation of an identical statement or a route fix.

## Beyond the filed text

- The Scope sentences comparing 1.1 with PressureLawsAndTaggedPacketsPartXII §0.2(e), and the third
  clause of 1.1(d) with PressureLawsAndTaggedPacketsPartXI §0.15(b).
- The contract subsections `From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI` and
  `From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII`.

## Doubts about the filed text

None new.
