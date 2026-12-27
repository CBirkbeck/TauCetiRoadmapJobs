# FIX-RT-ExtractionOfGaussianFlagsPartV~2

Both red-team passes of round 2 accept the roadmap. Neither raises a finding (no R or F items). Each lists one small correction and two format notes: a/C01, a/N01, a/N02 and b/C01, b/N01, b/N02. I checked all six against the pinned Mathlib, the accepted board design of HyperfiniteLengthCategoriesPartVI (the "[Design] HyperfiniteLengthCategoriesPartVI: submission" commit of the board), RandomMatrices on main and the filed text. All six are right and all are applied. Each has its own section below. Where an item touched a wider pattern, the pattern was repaired too; those places are named under each item.

## RT-ExtractionOfGaussianFlagsPartV~2a/C01 (small correction) — applied

Module docstring of `Suggested.lean`. Verified. 3.12(c) and the first sentence of 3.20(c) are lattice theory on Mathlib's `Lattice`, `IsModularLattice` and `IsCompl`, not statements at a scale. The old docstring called every statement of Layer 3 unstatable. Changed: "with every statement of README 1.4, Layer 2 at a scale and Layer 3" → "with every statement of README 1.4 and of Layers 2 and 3 at a scale". This is the wording the README's Conventions ("Formal statements") already use. No declaration changed.

## RT-ExtractionOfGaussianFlagsPartV~2a/N01 (note) — applied

Labels with no counterpart in the family's numbering. Verified by comparing the clause letters of each filed §N with those of README k.N. Only three sections differ. Filed §4 has no letters, while README 1.4 has (a)–(c). Filed §5 has none, while 2.5 has (a)–(b). Filed §7 has (a)–(c), while 2.7 adds (d). The filed §6(a) also lacks the clause through(X, 0) = 0. Changed in Conventions, "Numbering": "Four clauses have no counterpart … and the label 2.5(a) of the profile lemma itself" → "These clauses and labels have no counterpart …; the clause prof(X, 0) = 0 of 2.6(a); and the labels 1.4(a) and 1.4(b) of the scripts theorem and of the transfer of 1.2(b), and 2.5(a) of the profile lemma itself, which the family cites as §4 and §5 without a letter."

## RT-ExtractionOfGaussianFlagsPartV~2a/N02 (note) — applied

Route of 1.3. The 1.2(b) word has hlength(m, |I|) letters. The sequence of ControlledPermutationNetworks §7.4 has (2|I| − 1)(m + 1)(2m + 1) letters. That is at most hlength, and padding by the letter 1 brings it to hlength (ControlledPermutationNetworks §6.1). Changed: "ControlledPermutationNetworks §7.4 states this fixed sequence" → "… states a fixed sequence of this kind".

## RT-ExtractionOfGaussianFlagsPartV~2b/C01 (small correction) — applied

Route of 3.11(e). Verified in the accepted design of HyperfiniteLengthCategoriesPartVI. Its §2.6 is routed "for the pair-law cone Pt(V)", and §2.6(c) states d(X + Z, Y + Z) ≤ d(X, Y) for points. The distance of flags is defined in its §3.10 as that of their fine points. Its §4.13(a) states, for flags, d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W) and d(X, X) = 0. The filed §11(e) cites "HLC Part VI §13(a)", which is §4.13(a). Changed: "(HyperfiniteLengthCategoriesPartVI §2.6(c))" → "(HyperfiniteLengthCategoriesPartVI §4.13(a) at W = Z, as d(Z, Z) = 0)". This is the citation as filed.

Pattern repaired in two more places:

- After the change, no clause of 3.11 cites HyperfiniteLengthCategoriesPartVI 2.6. That item leaves the *Needs:* line of 3.11 and its bullet in the Dependencies of Layer 3. The line now matches the filed needs of §11 ("Part VI §§7, 10, 13").
- Two other citations quote point laws of §§2.5–2.7 for flags: §2.7(c) in the route of 3.11(g), as filed (§7(c)), and §2.5(c) in the Check "Opposed constants" of 3.13. Both stay. The Conventions bullet "Notation from the suppliers" gains one sentence: "Its §§2.5–2.7 state their laws for points of a pair-law cone, and they hold for flags through the fine points of its §3.10(a)–(b)."

## RT-ExtractionOfGaussianFlagsPartV~2b/N01 (note) — applied

RandomMatrices contract. Verified. The Comparison of 4.24 names RandomMatrices §2.7 and `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`, never RandomMatrices §2.5. Both lists "Compared only" (Scope and ownership; Exact supplier contracts) have only §§2.7 and 10.1. I took the review's second option, dropping the clause, because it keeps the three lists in agreement with a single edit. Changed: "Its §2.5 (the Lindeberg replacement for independent coordinates) and §10.1 (least singular values) are compared at 4.24 and 2.7." → "Its §10.1 (least singular values) is compared at 2.7." The earlier sentence of that contract, saying the unit rests on RandomMatrices §§0.1 and 2.5, stays: it is true of the unit.

## RT-ExtractionOfGaussianFlagsPartV~2b/N02 (note) — applied

`IsCompl`. Verified at the pin. `structure IsCompl [PartialOrder α] [BoundedOrder α] (x y : α)` is declared in `Mathlib/Order/Disjoint.lean` (line 312), not in `Mathlib/Order/ModularLattice.lean`. Changed, in the Mathlib contract: "…for x ≤ z; `IsCompl` (3.12, 3.20(c))" → "…for x ≤ z (3.12, 3.20(c)); `Mathlib/Order/Disjoint.lean`: `IsCompl`, complements in a bounded order (3.12, 3.20(c))."

## Adversarial pass (changed statements)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.11(e), route step d(X + Z, Y + Z) ≤ d(X, Y) via HyperfiniteLengthCategoriesPartVI §4.13(a) | X = 1_ℓ₁, Y = 1_ℓ₂, Z = 1_ℓ₃ for three lines in a plane (the Check of that §4.13) | X + Z = const_1 = Y + Z (ℓ₁ ⊔ ℓ₃ = ℓ₂ ⊔ ℓ₃ = ⊤, the meets ⊥), so left 0; right d(X, Y) = √2; §4.13(a) at W = Z gives ≤ √2 + d(Z, Z) = √2 | true, strict here | citation as filed |
| same, W = Z specialisation | Z = 0 | d(X, Y) ≤ d(X, Y) + d(0, 0) = d(X, Y) | equality, as it must be | none |
| Conventions, §§2.5–2.7 on flags through fine points | π(X, const_a); tail of flags in 3.11(g) | pair(X, const_a) = π(fine X, fine const_a) = π(fine X, c(res a)) = res a·tr(fine X) = res a·tr X (that roadmap's §3.10(a)–(b), §2.5(c)); tail(X, Y, a) of flags is by definition that of the fine points, so §2.7(c)'s \|tail(X, Y, a) − tail(Z, W, a)\| ≤ d(X, Z) + d(Y, W) carries over unchanged | true | sentence added |
| 3.11 needs without HyperfiniteLengthCategoriesPartVI 2.6 | every clause of the route | (a) cites §§3.10, 4.13(a); (b) §4.13(a); (c) the triangle inequality of d, which §4.13(a) gives for flags; (e) §4.13(a); (g) §2.7(c) and §3.10 | no clause cites §2.6 | item dropped |
| Conventions, numbering list | filed §§1–24 against README 1.1–4.24, clause letters of the statements | only §4 (none against (a)–(c)), §5 (none against (a)–(b)), §7 ((a)–(c) against (a)–(d)) differ; filed §6(a) reads "through(X, i + 1) − through(X, i) = dim line(X, i); through(X, m) = dim X; …", with no through(X, 0) | list now complete | sentence extended |
| 1.3 route wording | \|I\| = 1, m = 1; \|I\| = 2, m = 2 | (2·1 − 1)·2·3 = 6 ≤ hlength(1, 1) = 24; 3·3·5 = 45 ≤ hlength(2, 2) = 4·2·3·5 = 120 | the §7.4 sequence is at most L long and is padded to L | wording |
| `Suggested.lean` docstring | 3.12(c), 3.20(c) first sentence; 3.12(a), 2.7(b), 1.4(a) | the first two hold in any (bounded modular) lattice, e.g. the three lines of k²; the last three need R_G, scales and internal types | the new wording excludes exactly the first two | wording |
| Mathlib contract, `IsCompl` | the pinned file | `Mathlib/Order/Disjoint.lean:312`, fields `disjoint` and `codisjoint`, for a bounded partial order | as now written | file named |
| RandomMatrices contract | the 4.24 Comparison and the two "Compared only" lists | they name RandomMatrices §§2.7 and 10.1 only, §10.1 at 2.7 | consistent after the drop | clause dropped |

No theorem of the README changed, and no Lean statement or binder changed. The Checks on the changed objects were recomputed above: the three-lines instance of 3.11(e), and the 3.13 Check, whose identity π(X, const_a) = a·tr X still holds through fine points.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | HyperfiniteLengthCategoriesPartVI §4.13(a) (route of (e)) | accepted board design | yes | for flags: pseudometric with d(X, X) = 0, and d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W); already on the needs line as HyperfiniteLengthCategoriesPartVI 4.13 |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.6 (needs line) | accepted board design | not used any more | item dropped; filed §11 does not list it |
| Conventions | HyperfiniteLengthCategoriesPartVI §§2.5–2.7, §3.10(a)–(b) | accepted board design | yes | §3.10: fine points commute with ⊓, ⊔, +, scale and shift, and send const_a to c(res a); π(fine X, fine Y) = pair(X, Y); d, owe and tail of flags are those of the fine points |

## Checks

- `lake env lean packages/ExtractionOfGaussianFlagsPartV/Suggested.lean`, run from the content checkout: exit 0, with six warnings "declaration uses `sorry`" (lines 80, 125, 137, 165, 172, 178) and no error. Only the module docstring changed. Every declaration, binder and docstring of a declaration is as in the elaborated signatures the worker supplied, so a new `#check` comparison would show nothing new; none was run.
- Dependency check: `depcheck: 172 roadmaps, 1001 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line. The README before this round gives the same line (1001 edges), so dropping one section item lost no roadmap edge.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)` and `sections: 0 finding(s) against cc91a594e032 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- No gate failures were listed for this round.

## Notes for the maintainer

- No section id, Lean name or supplier unit changed. The unit RandomMatrices §2.7 (`additions/martingale-difference-replacement.md`) and `additions.json` are untouched.
- HyperfiniteLengthCategories and its Parts II, III, IV and VI are still board-only: the job's list of open pull requests names none of them, and the citation scan finds none. Their ids stay in the bare form that the Conventions describe.
- Sources: none added or reread beyond the pinned Mathlib file and the board design named above. `sources.toml` is unchanged.
- Ownership against open work: no construction was added, so nothing new to check.

## Beyond the filed text

- Conventions, "Notation from the suppliers": the sentence saying that the point laws of HyperfiniteLengthCategoriesPartVI §§2.5–2.7 hold for flags through the fine points of its §3.10(a)–(b).
- Conventions, "Numbering": the labels 1.4(a), 1.4(b) and the clause prof(X, 0) = 0 added to the list of what the family's numbering lacks.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §3 | 1.3 | same (route wording only: "a fixed sequence of this kind") |
| §11 | 3.11 | same; the route of (e) now cites HyperfiniteLengthCategoriesPartVI §4.13(a), as the filed "HLC Part VI §13(a)" does, and the needs line drops HyperfiniteLengthCategoriesPartVI 2.6, as the filed needs ("Part VI §§7, 10, 13") do |
