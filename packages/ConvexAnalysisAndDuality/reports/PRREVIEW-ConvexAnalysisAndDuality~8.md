# Review of ConvexAnalysisAndDuality (pull request #8496 at 2c424ca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `7fa35c9`. The change is one supplier addition, §1.5 *Alternatives for convex sets* at the end of Layer 1; both statements are true as stated, both proof routes go through against the pinned Mathlib separation theorems, and the five Checks recompute to the values they give. The previous review had no finding, and the head is unchanged since. Accepted: three small corrections (the description does not name the section; two other open pull requests add a §1.5 to this roadmap, one of them the same statements; the section has no signature in `Suggested.lean` although both statements elaborate) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description's line on the supplier addition does not say which section it adds, and calls the one section "new sections"

A reader of this revision of a roadmap on main has to open the diff to learn what changes there. The description says "Supplier additions: `TauCetiRoadmap/ConvexAnalysisAndDuality` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds exactly one section, §1.5 at the end of Layer 1, and nothing else in that folder. Text that would be right: "Supplier addition: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, a new section at the end of its Layer 1 (a convex set avoiding the open negative orthant is separated from it by a probability vector, with the strict form for compact sets), cited from 0.17 of this roadmap; nothing else in that folder changes."

## C02 — Two other open pull requests add a §1.5 to this roadmap; the second to merge renumbers its addition and its citations, and the description's prose does not say so

Pull request #8975 (SimultaneousFeasibilityOfPrices) adds `### 1.5 Alternatives for convex sets` at the same place with the same two statements, the same route and near-identical Checks, plus two signatures in `Suggested.lean` and a downstream-consumer entry. Pull request #8982 (ActivationOfProjectedProductsPartII) adds a different `### 1.5 Fourier–Motzkin elimination` and a `### 1.6 Cuts of a convex body by hyperplanes`. Both heads conflict with this one in `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md`. The description's generated paragraph on shared folders gives the order (this pull request, then #8975, then #8982), so the order is stated; what a reader is not told is what follows from it. A sentence after "Supplier additions" would do: "#8975 adds the same §1.5 (with its Lean statements): merging second, it keeps this §1.5 and adds only its signatures and its consumer entry. #8982 adds a different §1.5 and a §1.6, which become §1.6 and §1.7 when it is rebased, with its citations." Nothing in the roadmap folder needs to change for this.

## C03 — §1.5 has no signature in `Suggested.lean`, although each of the four earlier sections of Layer 1 has one and both statements elaborate at the pins

`Suggested.lean` states 1.1–1.4 under its Layer 1 header (the last is `exists_nonneg_mulVec_eq_iff` for Farkas' lemma of 1.4), so an implementer matching sections to formal statements finds none for 1.5. Both statements are statable with Mathlib alone: I elaborated them against the pinned Mathlib with binders `{ι : Type*} [Fintype ι] [Nonempty ι] {s : Set (ι → ℝ)} (hs : Convex ℝ s)` and conclusion `∃ p : ι → ℝ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ ∀ x ∈ s, 0 ≤ ∑ i, p i * x i` (and `IsCompact K`, `0 <` for the strict form), with `sorry` as the only warning. The smallest repair is the two theorems at the end of the file, each with its docstring, and their names in the two bullets of 1.5. Pull request #8975 already writes them, as `exists_simplex_dotProduct_nonneg` and `exists_simplex_dotProduct_pos`; taking those two declarations as they stand there keeps the later rebase trivial. If the omission is deliberate (the section is not a headline of this roadmap), nothing is wrong with the text as it is.

## N01 — Untouched text: `Suggested.lean`, the section header "Suppliers named in the README" (line 675) has only `#check` lines under it

The other section headers introduce declarations; this one introduces a block of `#check` lines pinning library declarations, which the file's form allows. The header could be dropped, in a separate pull request: this change does not touch the file.

## N02 — The downstream-consumer list could name the new user of §1.5

`## Downstream consumers` lists the roadmaps that use this one, by section, and does not show the roadmap §1.5 was added for. One entry would do: "**SimultaneousFeasibilityOfPricesPartII** uses the first statement of 1.5 in its 0.17(d)(i)."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5(i): `ι` finite nonempty, convex `s` missing the open negative orthant ⇒ probability `p`, `p·x ≥ 0` on `s` | `s = ∅`; `{(-1,0)}`; `{x₁ ≥ 0}`; `ι = ∅`; `ι` one point | ∅: any p; `{(-1,0)}`: `-p₁ ≥ 0` forces `p = (0,1)`, value 0; half-plane: `p = e₁`; ι = ∅: `∑p = 0 ≠ 1`; one point: s ⊆ [0,∞), p = 1 | true; nonemptiness assumed | none |
| §1.5(i), Gordan direction, `s = range A` | `A x = (x, −x)`; `A x = (x, x)` | first: no all-negative value, `p = (½,½)`, `Aᵀp = ½ − ½ = 0`; second: `x = −1` gives `(−1,−1)`, hypothesis fails, and `Aᵀp = 1` for all p | agrees with `TauCeti.exists_forall_dual_pos_iff` | none |
| §1.5(ii): compact convex `K` missing the closed negative orthant ⇒ `p·x > 0` on `K` | `K = ∅`; `{(1,−1)}`; segment `(1,−1)`–`(−1,2)` | ∅: any p; point: `2p₁ − 1 > 0`; segment: ends `2a−1`, `2−3a`, so `½ < a < ⅔` | true | none |
| Route (i) | `s = {(-1,0)}`: `f x = x₂`, `u = 0` | `f < 0` on N, `0 ≤ f` on s; `g = (0,1)`; if `gᵢ < 0`: `a = (u+1)/gᵢ < 0`, `f(a eᵢ) = u+1 > u`; `p·x = f x/∑g ≥ u/∑g ≥ 0` | each step holds; `u = 0` occurs | none |
| Route (ii) | `K = {(1,−1)}`: `f = −(¾,¼)·`, `u = −¼`, `v = −⅛` | `f = −½ < u`; `f ≥ 0 > v` on C; `h = (¾,¼)`, `∑h = 1`; `p·x = ½ > −u = ¼ > 0` | each step holds | none |
| Check 1 | `s = {(-1,0)}` | `p = (0,1)` gives 0; any p gives `−p₁ ≤ 0` | correct | none |
| Check 2 | `{(−2,1),(1,−2)}` | `p₂ ≥ 2p₁`, `p₁ ≥ 2p₂` ⇒ `p₂ ≥ 4p₂` ⇒ `p = 0`; midpoint `(−½,−½)` | correct | none |
| Check 3 | `ι = ∅` | one point, all-negative vacuously, so s = ∅; empty sum 0 ≠ 1 | correct | none |
| Check 4 | `x(t) = (1−2t, −1+3t)` | `x₁ ≤ 0 ⇔ t ≥ ½`; `x₂ ≤ 0 ⇔ t ≤ ⅓`; `(3/5,2/5)`: `1/5` and `1/5`; uniform: 0 at `(1,−1)` | correct | none |
| Check 5 | `{x₁ > 0} ∪ {x₁ = 0, x₂ > 0}` | convex; `(0,1)`: `1−a > 0`; `(1,x₂)` for all x₂: `a + (1−a)x₂ > 0` forces `a = 1`; `(1,0)` gives `x₁ ≥ 0` | correct | none |
| Use by SimultaneousFeasibilityOfPricesPartII 0.17 | ι = trades (nonempty), s = excess vectors | *Needs* line of 0.17 cites §1.5; convex s and open orthant are the hypotheses of (i) | hypotheses cover the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | (no other roadmap; Mathlib only) | — | — | consumer side: SimultaneousFeasibilityOfPricesPartII 0.17 cites ConvexAnalysisAndDuality §1.5, found at this head, first statement covers the use |

Downstream use: SimultaneousFeasibilityOfPricesPartII 0.17(d)(i), 4 clauses: finite nonempty index type → the trades of a book there; convexity of s → its 0.17(b); s misses the open negative orthant → the book is not Solved; probability weights with nonnegative average → §1.5(i).

- Previous review: no finding to recheck; its small correction on the description is unrepaired (C01), its two format notes stand (N01, N02); the head is the one it read.
- Source locators: the change adds none; §1.5 has no source line and derives both statements from its *Needs:* line, each step visible in the route. Sampled targets outside the change were not re-verified (review of the change).
- Library declarations opened at the pins: Mathlib `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` (`Mathlib/Analysis/LocallyConvex/Separation.lean`; conclusions `f a < u ∧ u ≤ f b`, and `f a < u`, `u < v`, `v < f b`, as the route uses them); Tau Ceti `exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean`).
- Duplication by object: the pinned Mathlib and Tau Ceti searched for the negative orthant, Gordan and Stiemke forms and users of the two separation theorems; roadmaps on main and open searched for the orthant and Gordan. No statement of §1.5 found outside pull request #8975's copy of the same section (C02).
- Cross-roadmap citations resolved: SimultaneousFeasibilityOfPricesPartII cites §1.5 in its *Needs* line of 0.17, its Scope and its supplier contracts; all resolve at this head. #5447 and #7833 merge cleanly with this head; #8975 and #8982 conflict in this README (C02).
- Automatic checks, run again at this head: the dependency check prints `depcheck: 143 roadmaps, 738 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against 7fa35c9a5930 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; one form check failed (N01). The full run also lists the three files of SimultaneousFeasibilityOfPricesPartII as outside the folder: that is the pull request's own roadmap; nothing else is changed outside the two folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean`: 0 errors, 48 warnings, all `sorry`. Probe of the two statements of §1.5 against Mathlib: elaborates, `sorry` only (C03).
- Placement: §1.5 follows 1.4, the last unit of Layer 1, before `### Examples`, same heading level; main ends Layer 1 at 1.4 and no bare `§1.5` occurs there; no old line changed, no list line added, no record line, no hidden text in the added lines; no fingerprint of an existing unit changes.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main), IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization (open); nothing shared. IntegerHullsAndChvatalGomoryCuts cites Tau Ceti's Gordan theorem and states no convex-set alternative; the owner of the separation from the orthant is ConvexAnalysisAndDuality §1.5.

Source independence: changed passages only; 4 passages compared (the two statements and the two routes) with 1 text (the Mathlib docstrings of the two separation theorems), none shared beyond declaration names; the change cites no source; largest share of the README's locators Bauschke–Combettes, about 21 of about 83; contents not compared, no layer being added, removed or reordered.

Research link: §1.5 is a theorem of the alternative for convex sets, the coordinate case of the Fan–Glicksberg–Hoffman theorem on convex inequality systems (Proc. Amer. Math. Soc. 8, 1957; text not read). The roadmap is the graduate core of convex analysis in Bauschke–Combettes 2017, Borwein–Lewis 2006 and Rockafellar–Wets 1998 (README references).

Scope: mainstream mathematics — headlines carried by Bauschke–Combettes (Springer CMS Books, 2017), Borwein–Lewis (Springer CMS Books, 2006), Rockafellar–Wets (Springer Grundlehren 317, 1998), venues from the README's references; §1.5 is the Fan–Glicksberg–Hoffman alternative's coordinate case (Proc. AMS 8, 1957, per the AMS index). No cited source is the pull request author's.

## Not verifiable

- Fan, Glicksberg, Hoffman, *Systems of inequalities involving convex functions*, Proc. Amer. Math. Soc. 8 (1957): not read (the publisher's page refused access at the previous review, and I looked nowhere else); used only for the research and scope lines, for no remark.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
