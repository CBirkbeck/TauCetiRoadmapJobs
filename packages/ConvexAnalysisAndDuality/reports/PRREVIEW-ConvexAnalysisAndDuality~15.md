# Review of ConvexAnalysisAndDuality (pull request #8496 at 8606d43)
**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `2c424ca`, and of the pull request's title and description against this head. The change names the two statements of §1.5 in the README and states them in `Suggested.lean`; both Lean statements say what the README says, elaborate at the pins and are not closed by one tactic. The previous review had no finding; its three small corrections are repaired, and the description now agrees with the head and with the heads of the two other pull requests that add a §1.5. Accepted: no small correction and two format notes, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `Suggested.lean`, the section header "Suppliers named in the README" (line 675) has only `#check` lines of its own

The other section headers introduce declarations; this one introduces a block of `#check` lines pinning library declarations, which the file's form allows. The two statements of §1.5 now follow that block, at the end of the file, each identified by the "1.5" that opens its docstring. The header could be dropped in a separate pull request; nothing is asked of this one.

## N02 — The downstream-consumer list could name the user §1.5 was added for

`## Downstream consumers` lists the roadmaps that use this one, by section, and has no entry for SimultaneousFeasibilityOfPricesPartII. One entry would do: "**SimultaneousFeasibilityOfPricesPartII** uses the first statement of 1.5 in its 0.17(d)(i)."

## Previous findings

- The previous review, of `2c424ca`, had no finding (no R item). Its remarks:
- C01 — repaired: the description now reads "Supplier addition: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, a new section at the end of its Layer 1 …; this roadmap uses the first statement in 0.17(d)(i). Nothing else in that folder changes."
- C02 — repaired: the description says that #8975 "keeps this §1.5 and adds only its downstream-consumer entry" and that the §1.5 and §1.6 of #8982 "become §§1.6 and 1.7 when it is rebased, with its citations of them"; both checked at those heads.
- C03 — repaired: `exists_simplex_dotProduct_nonneg` and `exists_simplex_dotProduct_pos` stand at the end of `Suggested.lean`, each with a docstring, and the two bullets of 1.5 name them.
- N01 — not repaired (untouched text; written again as N01).
- N02 — not repaired (written again as N02).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `exists_simplex_dotProduct_nonneg` against §1.5(i) | `p ⬝ᵥ x` against `∑ i, p i * x i`; `Disjoint s {x \| ∀ i, x i < 0}` against "no `x` with every `x i < 0`" | `p ⬝ᵥ x = ∑ i, p i * x i` closes by `rfl` on `Fin 2 → ℝ`; `Disjoint` of sets is empty intersection; binders `[Fintype ι] [Nonempty ι]`, `Convex ℝ s` all present in the elaborated type | Lean = README | none |
| same, degenerate | `s = ∅`; `s = {(-1,0)}`; `ι` one point; `ι = ∅` | ∅: uniform `p`, exists as `ι` nonempty; point: `-p₁ ≥ 0` forces `p = (0,1)`, value 0; one point: `s ⊆ [0,∞)`, `p = 1`; `ι = ∅` excluded by `[Nonempty ι]` (`∑ p = 0 ≠ 1`) | true | none |
| `exists_simplex_dotProduct_pos` against §1.5(ii) | `K = ∅`; `K = {(1,-1)}`; segment `(1,-1)`–`(-1,2)`; non-compact `{x₁>0} ∪ {x₁=0, x₂>0}` | ∅: uniform `p`; point: `2p₁ - 1 > 0`; segment ends `2a-1`, `2-3a`, so `½ < a < ⅔`; non-compact set needs `a < 1` and `a = 1`, so `IsCompact K` is needed and is a binder | Lean = README; true | none |
| One-tactic probe of both | `simp`, `exact?`, `aesop` | `simp` made no progress; `exact?` could not close the goal; `aesop` made no progress | not padding | none |
| Use by SimultaneousFeasibilityOfPricesPartII 0.17 | ι = trades of a book, s = excess vectors | its *Needs* line cites ConvexAnalysisAndDuality §1.5; its supplier contract restates (i) with the same hypotheses (finite nonempty ι, convex s, open orthant) | hypotheses cover the use | none |

The rows for the untouched statements (the two proof routes and the five Checks of §1.5) stand as in the previous review, of `2c424ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | (no other roadmap; Mathlib `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`) | both in `Mathlib/Analysis/LocallyConvex/Separation.lean` at the pin | yes: conclusions `f a < u ∧ u ≤ f b`, and `f a < u`, `u < v`, `v < f b` | consumer side: SimultaneousFeasibilityOfPricesPartII 0.17 cites §1.5, found at this head |

- Changed passages: 2 README bullets (labels and names only; the statements are word for word those the previous review read) and 2 Lean theorems; no section, target or source added.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean`: 0 errors, 50 warnings, all `sorry` (48 before the two new theorems). `#check` types of the two theorems compared with the README: every hypothesis is an explicit binder; nothing lost.
- Automatic checks, run again at this head: the dependency check prints `depcheck: 148 roadmaps, 775 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against 7fa35c9a5930 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; every check passed. Nothing is changed outside the two folders of the pull request.
- Duplication by object: the pinned Mathlib and Tau Ceti hold no `exists_simplex_dotProduct_*` and no statement on the negative orthant; among the roadmaps on main and the open heads the two names occur only here and in #8975's copy of this file, whose two declarations are identical to these, character for character.
- Other open pull requests on this folder, at their heads: #8975 has the same `Suggested.lean` as this head and a §1.5 with the same two statements, plus one downstream-consumer entry; #8982 has `### 1.5 Fourier–Motzkin elimination` and `### 1.6 Cuts of a convex body by hyperplanes`; #7833 adds §3.9 and appends its declaration at the end of `Suggested.lean`, and merges before this one by the order the description gives.
- Title and description against the head: one heading added (§1.5), two Lean declarations added, none removed, no layer changed; every sentence of the description about this folder checked and found true ("2 files", the two names, "the first statement in 0.17(d)(i)", the two paragraphs on #8975 and #8982).
- Placement: the two theorems are whole declarations after the last line of the file, with fully qualified names, no new command and no changed line; no fingerprint of an existing unit changes.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main), IntegerHullsAndChvatalGomoryCuts (open); nothing shared. The owner of the separation from the orthant is ConvexAnalysisAndDuality §1.5; #8975 carries the same section and merges after this pull request.

Source independence: changed passages only; 2 passages compared (the two docstrings) with 1 text (the Mathlib docstrings of the two separation theorems), none shared; the change cites no source; largest share of the README's locators Bauschke–Combettes, about 21 of about 83; contents not compared, no layer being added, removed or reordered.

Research link: §1.5 is a theorem of the alternative for convex sets, the coordinate case of the Fan–Glicksberg–Hoffman theorem on convex inequality systems (Proc. Amer. Math. Soc. 8, 1957; text not read). The roadmap is the graduate core of convex analysis in Bauschke–Combettes 2017, Borwein–Lewis 2006 and Rockafellar–Wets 1998 (README references).

Scope: mainstream mathematics — headlines carried by Bauschke–Combettes (Springer CMS Books, 2017), Borwein–Lewis (Springer CMS Books, 2006), Rockafellar–Wets (Springer Grundlehren 317, 1998), venues from the README's references; §1.5 is the Fan–Glicksberg–Hoffman alternative's coordinate case (Proc. AMS 8, 1957, per the AMS index). No cited source is the pull request author's.

## Not verifiable

- Fan, Glicksberg, Hoffman, *Systems of inequalities involving convex functions*, Proc. Amer. Math. Soc. 8 (1957): not read (as at the previous review); used only for the research and scope lines, for no remark.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
