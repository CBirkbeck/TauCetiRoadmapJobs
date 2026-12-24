# Review of ConvexAnalysisAndDuality (pull request #8496 at 2c424ca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `7fa35c9`. The change is one supplier addition, §1.5 *Alternatives for convex sets* at the end of Layer 1. Both of its statements are true with the hypotheses given, both proof routes go through against the pinned Mathlib separation theorems, and all five Checks give the values they claim when recomputed. No finding: one small correction (the pull request's description does not name the added section) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description's line on the supplier addition does not say which section it adds, and calls the one section "new sections"

A reader of the revision of ConvexAnalysisAndDuality, a roadmap on main, has to open the diff to learn what changes there. The description says "Supplier additions: `TauCetiRoadmap/ConvexAnalysisAndDuality` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds exactly one section, §1.5 at the end of Layer 1, and changes nothing else in that folder. Suggested text: "Supplier addition: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, a new section at the end of its Layer 1 (a convex set avoiding the open negative orthant is separated from it by a probability vector, with the strict form for compact sets), cited from 0.17 of this roadmap; nothing else in that folder changes."

## N01 — Untouched text: `Suggested.lean`, the section header "Suppliers named in the README" (line 675) has only `#check` lines under it

The other section headers each introduce declarations. This one introduces a block of `#check` lines that pin library declarations, which the file's form allows. The header could be dropped, or the block could follow the last layer without a header of its own. This is for a separate pull request: the present change does not touch the file.

## N02 — The downstream-consumer list could name the new user of §1.5

`## Downstream consumers` lists the roadmaps that use this one, by section. Once SimultaneousFeasibilityOfPricesPartII merges, its 0.17(d)(i) uses §1.5's first statement, and the list would not show it. The supplier-addition rule allows one line there, for example: "SimultaneousFeasibilityOfPricesPartII 0.17(d)(i) uses the first statement of §1.5, with ι the trades of a book."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5(i): convex `s ⊆ ι → ℝ`, `ι` finite nonempty, missing the open negative orthant ⇒ probability `p` with `p·x ≥ 0` on `s` | `s = ∅`; `s = {(-1,0)}`; `s = {x₁ ≥ 0}`; empty `ι` | ∅: every p works; `{(-1,0)}`: `-p₁ ≥ 0` forces `p = (0,1)`, value 0; `{x₁ ≥ 0}`: `p = e₁`; empty ι: s = ∅, `∑p = 0 ≠ 1` | true; nonemptiness needed and assumed | none |
| §1.5(i), Gordan direction for `s = range A` | `A x = (x, −x)`; `A x = (x, x)` | first: no all-negative `Ax`, `p = (½,½)`, `Aᵀp = 0`; second: `x = −1` gives `(−1,−1)`, and `Aᵀp = 1 ≠ 0` for every p | consistent with `TauCeti.exists_forall_dual_pos_iff` (← direction, contrapositive) | none |
| §1.5(ii): compact convex `K` missing the closed negative orthant ⇒ probability `p` with `p·x > 0` on `K` | `K = {(1,−1)}`; segment `(1,−1)`–`(−1,2)`; `K = ∅` | `{(1,−1)}`: `p₁ > ½`; segment: `p₁ ∈ (½, ⅔)`; `(3/5,2/5)` gives `1/5, 1/5`; ∅: any p | true | none |
| Route (i): `geometric_hahn_banach_open` with `N` open, `s` convex | `s = {(-1,0)}`, `f x = x₂`, `u = 0` | `f < 0` on N, `0 ≤ f` on s; `u ≥ 0` holds as `0 = u`; `g = (0,1)`, `∑g = 1`, p = (0,1) | each step checked; `u = 0` allowed | none |
| Route (ii): `geometric_hahn_banach_compact_closed`, `K` compact, `C` closed | `K = {(1,−1)}`, `f = −(¾,¼)·`, `u = −¼`, `v = −⅛` | `f = −½ < u` on K; `f ≥ 0 > v` on C; `h = (¾,¼)`; `p·(1,−1) = ½ > 0` | each step checked | none |
| Check 1 (boundary point) | `s = {(-1,0)}` | `p = (0,1)` gives 0; for any p the value is `−p₁ ≤ 0`, so no strict separation | correct | none |
| Check 2 (convexity needed) | `{(−2,1),(1,−2)}` | `p₂ ≥ 2p₁ ≥ 4p₂` ⇒ p = 0; grid search over p₁ ∈ [0,1] finds no p; midpoint `(−½,−½)` | correct | none |
| Check 3 (empty ι) | ι = ∅ | space = one point, all-negative vacuously; s = ∅; `∑ p = 0` | correct | none |
| Check 4 (strict form) | `x(t) = (1−2t, −1+3t)` | `x₁ ≤ 0 ⇔ t ≥ ½`, `x₂ ≤ 0 ⇔ t ≤ ⅓`; endpoints `2a−1`, `2−3a`; uniform gives 0 at `(1,−1)` | correct (exact arithmetic) | none |
| Check 5 (compactness needed) | `{x₁ > 0} ∪ {x₁ = 0, x₂ > 0}` | convex, misses `{x ≤ 0}`; `(0,1)` needs a < 1, `(1, x₂)` for all x₂ needs a = 1; `(1,0)` gives `x₁ ≥ 0` | correct | none |
| Use by SimultaneousFeasibilityOfPricesPartII 0.17(d)(i) | ι = trades (nonempty), s = excess vectors | s convex by its 0.17(b); an all-negative point would make every trade Honest; §1.5(i) gives `w` | hypotheses cover the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SimultaneousFeasibilityOfPricesPartII 0.17(d)(i) (consumer) | ConvexAnalysisAndDuality §1.5 | yes, at this head, Layer 1 | yes: first statement, finite nonempty ι, convex s, open orthant | §1.5 itself cites only Mathlib |

Downstream use: SimultaneousFeasibilityOfPricesPartII 0.17(d)(i), 4 clauses: finite nonempty index type → "the set of trades is nonempty" there; convexity of s → its 0.17(b); s misses the open negative orthant → not Solved there; probability weights with nonnegative average excess → §1.5(i).

- Source locators: the change adds none, so none were checked. §1.5 has no source line and derives both statements from its *Needs:* line, with each step visible in the route. Seeded-sample targets outside the change were not re-verified (review of the change).
- Library declarations opened at the pins: Mathlib `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` (`Mathlib/Analysis/LocallyConvex/Separation.lean`, hypotheses as the route uses them); Tau Ceti `TauCeti.exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean`); Tau Ceti `exists_supporting_risk_weights` (`TauCeti/Statistics/Decision/CompleteClass.lean`) is private and specific to admissible risks, so it does not duplicate §1.5.
- Duplication by object: Mathlib and the pinned Tau Ceti were searched for separation from the negative orthant, Gordan, Stiemke and Tucker forms, simplex weights and Hahn–Banach users. Roadmaps on main and open roadmaps were searched for the orthant, Gordan, Fan–Glicksberg and theorem-of-the-alternative wording. No statement of §1.5 was found.
- Cross-roadmap citations resolved: the six places where SimultaneousFeasibilityOfPricesPartII cites §1.5 (README lines 20, 348, 422, 893, 930, 969) all point at the section at this head. Pull request #7833 adds 3.9 to this roadmap and #5447 bumps its pin. Both merge cleanly with this one, and neither adds or drops §1.5.
- Automatic checks at this head: the dependency check gives 0 problems, the section check 0 findings, and the supplier-gap check finds no gap. Of the remaining checks, one form check failed: a section header in `Suggested.lean` with no declaration under it, in untouched text (N01). My own run of the full gate also flagged the three files of SimultaneousFeasibilityOfPricesPartII as outside the folder. That is the pull request's own roadmap, so it is no defect. Nothing else changed outside the two folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean` gives 0 errors and 48 warnings, all `sorry`. The change adds and alters no declaration, and §1.5 carries no Lean name.
- Placement: §1.5 follows 1.4, the last unit of Layer 1, before `### Examples`, at the same heading level. The id 1.5 was unused, and no bare `§1.5` occurs in the README at the merge base. No old line changed, no list line was added, there is no record line, and the added lines hold no hidden text. The fingerprints of existing units are unchanged.
- Filed text: none found.

Overlap check: read IntegerHullsAndChvatalGomoryCuts, VariationalInequalities, ParetoEfficiencyAndScalarization, HellyTypeTheoremsAndPiercing, InventoryTheory (open), VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main). Nothing is shared. ParetoEfficiencyAndScalarization 2.3 reproves the open-orthant separation inside the route of its weak-efficiency theorem without stating it as a target. The general statement's owner is ConvexAnalysisAndDuality §1.5, which is on main and so earlier.

Source independence: changed passages only; 4 passages compared (the two statements and the two routes) with 1 text (the Mathlib docstrings of the two separation theorems), with no wording shared beyond declaration names. The change cites no source. Largest share of the README's locators: Bauschke–Combettes, about 21 of about 83. Contents not compared, since no layer was added, removed or reordered.

Research link: §1.5 is a theorem of the alternative for convex sets, the coordinate case of the Fan–Glicksberg–Hoffman theorem on convex inequality systems (Proc. Amer. Math. Soc. 8, 1957, from the AMS index; text not read). The roadmap is the graduate core of convex analysis in Bauschke–Combettes 2017, Borwein–Lewis 2006 and Rockafellar–Wets 1998 (README references).

Scope: mainstream mathematics — headlines carried by Bauschke–Combettes (Springer CMS Books, 2017), Borwein–Lewis (Springer CMS Books, 2006), Rockafellar–Wets (Springer Grundlehren 317, 1998), venues from the README's references; §1.5 is the Fan–Glicksberg–Hoffman alternative's coordinate case (Proc. AMS 8, 1957, per the AMS index). No cited source is the pull request author's.

## Not verifiable

- Fan, Glicksberg, Hoffman, *Systems of inequalities involving convex functions*, Proc. Amer. Math. Soc. 8 (1957): the AMS article page and PDF both refused access, and I looked nowhere else. It is used only for the research and scope lines, not for any remark.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
