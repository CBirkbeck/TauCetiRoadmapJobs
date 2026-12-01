# Review of TermRewritingAndCompletion (pull request #3377 at 23a1fb2)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. Target 3.3 and the first two API facts of 1.1 now cite the API of WellQuasiOrdersAndKruskal §4.1 and §3.1 (both resolved at that roadmap's head), the theorem of 3.3 and the two unused copied definitions have left `Suggested.lean`, and the three corrected sentences (1.3, 2.1, 4.2) were recomputed and hold. There is one small correction, to the description, and no format note; the questions for the human reviewers stand as before.

## C01 — The description still lists slides 17 and 84 of the ISR slides, which the README no longer cites

Under "Prior work" the description says "slide 7 for the definition; slides 17 and 84 for what they assert about the iterative path order". Slide 5 is gone, as asked, but the rewrite of 3.3 removed the only passage that cited slides 17 and 84: at this head the README cites slide 7 alone (3.1, line 274, and 3.2, line 301). Write "slide 7 for the definition" and drop the second clause.

## Previous findings

- R01 — repaired: 3.3 reads "WellQuasiOrdersAndKruskal §4.1 states in the API of `LpoLT prec` that it is monotone … and stable"; 1.1 attributes closure under substitution and contexts to §3.1; the theorem and the two copied properties are removed from `Suggested.lean`.
- C01 — repaired: "the relation `a → b → b' → d`, `a → c → c' → d` on six points" (1.3).
- C02 — repaired: "the critical pairs of a single rule can form an infinite set (for instance `f(x) → x` …)" (2.1).
- C03 — repaired: the Check of 4.2 now gives the failing step itself, "which needs the lexicographic clause with `y⁻¹ <lpo x`, or with `y⁻¹ = x` and `x⁻¹ <lpo y`, and neither holds".
- C04 — partly repaired: the description no longer names slide 5, but names slides 17 and 84, which the README no longer cites (C01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 API, closure under substitution and contexts | supplier §3.1 API at its head (README line 216); its definitions of monotone and stable read for `Rewrites R` | stable: `a → b` gives `aθ → bθ`; monotone is the `arg` constructor, one application per symbol above the hole | supplier states both; citation exact | none |
| 1.3 Check | the relation `a → b → b' → d`, `a → c → c' → d` | points `a, b, b', c, c', d`: six | true | none |
| 2.1 infinite set of critical pairs | rule `f(x) → x`, root self-overlap, `σ x = τ x = u`, against `OverlapReplace.root` and `CriticalPair` | `l₁σ = l₂τ = f(u)`; first entry `r₂τ = u`, second `r₁σ = u`; terms `x, f(x), f(f(x)), …` infinite | true | none |
| 3.2 `lpoLT_isStrictOrder` (cited by the scope sentence changed) | supplier §4.1, "Transitivity … is not a target" (line 387) | no second owner | owned here | none |
| 3.3 citation | supplier §4.1 API (line 375), §4.4 and §4.5 routes (lines 480–494) | "monotone and stable (3.1), and has the subterm property"; 4.5 route "as in 4.4", which uses stability at the root and monotonicity inside an argument | citation exact | none |
| 3.1 parenthesis on Gallier | supplier README line 361 | cites Gallier (1991), Definition 11.26, clause (i'), for `LpoLT prec` | true | none |
| 4.2 Check, orders with `⁻¹` below `·` | `y⁻¹·x⁻¹ <lpo (x·y)⁻¹` under `1≺⁻¹≺·`, `⁻¹≺1≺·`, `⁻¹≺·≺1`, clause by clause | root: `·` not below `⁻¹`, so need `y⁻¹·x⁻¹ <lpo x·y`; not an argument, nothing below a variable, `·≺·` false; `lex` at 0 needs `y⁻¹ <lpo x` (false), at 1 needs `y⁻¹ = x` (false) | fails as stated | none |

The rows for the untouched statements stand as in the previous review, of `ecee142`.

- Cross-roadmap citations resolved at the open head of WellQuasiOrdersAndKruskal: §3.1 (definitions and API), §4.1 (definition, API, transitivity not a target), §4.4, §4.5; `Rewrites` and `LpoLT` in `Suggested.lean` compared constructor by constructor with that roadmap's Lean file: identical.
- Source locators checked: none new in the changed passages except Gallier (1991), Definition 11.26, given as the supplier's citation and confirmed in the supplier's README.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else; one `import Mathlib` and one Tau Ceti module; no `set_option`, no sorry'd data. Seven theorems and five definitions, as the description says.
- The automatic checks passed on this head.
- Headline theorems: the seven the README owns are all stated; monotonicity and stability are no longer a headline of this roadmap (the summary says they are taken from the supplier).
- Changes outside the folder: none.
- Description read against the head: title, "What it asks for", "Builds on" and the count of declarations agree; one stale clause (C01).

Overlap check: read WellQuasiOrdersAndKruskal, SimplyTypedLambdaCalculus, VarietiesOfAlgebrasAndMalcevConditions; monotonicity and stability of `LpoLT` and of `Rewrites` are WellQuasiOrdersAndKruskal's (§4.1, §3.1) and are now cited, not stated; nothing else shared (as in the previous review for the other two).

Source independence: changed passages only; 5 passages compared (1.1 API, 2.1 paragraph, 3.1 parenthesis, 3.3, the Check of 4.2) with the supplier's README and with no new source, none shared; largest share klop1990 (about 10 locators, as counted in the previous review; the change removed two slide locators and no Klop locator); no layer added, removed or reordered, so the contents comparison stands: independent. The ISR 2026 slides could not be read.

Research link: Layers 2 and 4 are the critical pair lemma of Huet (1980) and the criterion and group completion of Knuth and Bendix (1970), used to decide word problems of equational theories through Birkhoff's (1935) completeness theorem; README and klop1990 §2.1–2.2.

## Not verifiable

- ISR 2026 basic track, Part 6, slide 7 (3.1, 3.2): not read (the host failed the TLS handshake in the previous round; not sought elsewhere). The definition agrees with the supplier's Lean definition.
- Gallier (1991), Definition 11.26: not opened; the README gives it only as the supplier's citation, which is there.
- The prior formalizations named in 1.3 and the description (traat-lean, cslib and the others): not opened, as before.

## Source issues

- none

## For the human reviewers

- Scope/licence: the only source this README cites directly for the lexicographic path order (3.1, 3.2) is a set of summer-school slides (ISR 2026), unpublished and not read; the README now adds that the supplier cites Gallier (1991), Definition 11.26.
- Licence: the README credits five public Lean repositories as prior formalizations (traat-lean MIT, cslib Apache-2.0, three others); they were not opened, so independence of `Suggested.lean` from them was not tested.
- Scope: the two main sources (Klop 1990, Klop 1987) are CWI technical reports, read on the institute's repository.
