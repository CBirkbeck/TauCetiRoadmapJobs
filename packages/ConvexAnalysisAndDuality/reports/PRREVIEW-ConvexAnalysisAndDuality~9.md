# Review of ConvexAnalysisAndDuality (pull request #8975 at 4f70ccd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 73 changed lines since `eb438f8`. The change is one supplier addition, §1.5 *Alternatives for convex sets* at the end of Layer 1, with its two theorems in `Suggested.lean`. Both statements are true with the hypotheses given, both proof routes work against the pinned Mathlib separation theorems, the Lean signatures match the prose, and all five Checks give the values they claim. There is no finding. There are three small corrections: two other open pull requests also add a section numbered 1.5 here, one of them with the same two theorems; the description does not name the addition; one pronoun in §1.5 is ambiguous. There are also two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Two other open pull requests also add a section 1.5 to this roadmap, and one of them states the same two theorems

The second of these pull requests to merge renumbers its addition and its citations. Three open pull requests each add a section numbered 1.5 at the end of Layer 1:
- this one;
- #8496 (SimultaneousFeasibilityOfPricesPartII), whose §1.5 states the same two theorems in other words and without Lean names;
- #8982 (ActivationOfProjectedProductsPartII), whose §1.5 is *Fourier–Motzkin elimination*, followed by a §1.6.

Their heads conflict in `README.md`, and with #8982 also in `Suggested.lean`.

Between this pull request and #8496, renumbering would make the roadmap state each theorem twice. Whichever of the two merges second would do better to drop its own copy and keep citing §1.5: both consumers cite §1.5 for exactly these statements, so their citations stay valid unchanged. With #8982 the statements differ, and the second to merge renumbers.

The description's merge-order paragraph says that #8496 must merge first. This head defines §1.5 itself and does not need #8496. The project's merge order puts SimultaneousFeasibilityOfPrices before both ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPricesPartII.

## C02 — The description's line on the supplier addition does not say what it adds

A reader of a revision of a roadmap on main has to open the diff to learn what changes there. The description says "Supplier additions: `TauCetiRoadmap/ConvexAnalysisAndDuality` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds exactly one section, §1.5, and two theorems at the end of `Suggested.lean`.

Suggested text: "Supplier addition: ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, a new section at the end of its Layer 1: a convex set avoiding the open negative orthant is separated from it by a probability vector, with the strict form for compact sets. Its two theorems `exists_simplex_dotProduct_nonneg` and `exists_simplex_dotProduct_pos` are added at the end of that roadmap's `Suggested.lean`. The section is cited from 4.16 and 4.17(d)(i) of this roadmap; nothing else in that folder changes."

## C03 — In §1.5, "its strict form" reads as the strict form of Gordan's alternative

The sentence in question, in the third bullet of §1.5 (line 249), is "This is one direction of Gordan's alternative of 1.4, and the second headline is its strict form for compact sets". The nearest antecedent of "its" is Gordan's alternative, which concerns linear images and has no compact case. The intended object is the first headline. Suggested wording: "…, and the second headline is the strict form of the first for compact sets."

## N01 — In `Suggested.lean` the two §1.5 theorems sit under the header for library declarations

The theorems follow the `#check` block under `/-! ## Suppliers named in the README -/` (line 675), so a reader of the file finds two of this roadmap's own targets under a heading for library declarations. The rule for additions also allows the end of a section body. Placing them at the end of the Layer 1 section, before `end Geometry`, would keep them with Layer 1. Form only.

## N02 — The downstream-consumer list could name the new user of §1.5

The supplier-addition rule allows one line in `## Downstream consumers`, for example: "SimultaneousFeasibilityOfPrices 4.16 and 4.17(d)(i) use the first headline of §1.5, with ι the trades of a book."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5(i), README and `exists_simplex_dotProduct_nonneg` | `s = ∅`; ι one point; `s = {(-1,0)}`; `s = {(t,−t)}`; `s = {x₁+x₂>0}`; ι empty | ∅: any p; one point: `s ⊆ [0,∞)`, p = 1; `{(-1,0)}`: `−p₁ ≥ 0` forces p = (0,1), value 0; line: p = (½,½), value 0; half-plane: (½,½) > 0; empty ι: Σp = 0 ≠ 1 (Lean) | true; `Nonempty ι` needed and assumed | none |
| §1.5(ii), README and `exists_simplex_dotProduct_pos` | `K = ∅`; ι one point; `K = {(1,−1)}`; segment (2,−1)–(−1,2); `K = {(−1,0)}` | ∅: any p; one point: `K ⊆ (0,∞)`, p = 1; `{(1,−1)}`: p₁ > ½; segment: a ∈ (⅓, ⅔); `{(−1,0)}` meets the closed orthant, hypothesis fails | true | none |
| Lean against README | elaborated types of both theorems | `Disjoint s {x \| ∀ i, x i < 0}` is "no x with every x i < 0"; Fintype, Nonempty, Convex, IsCompact as in prose; declared after the namespace closes, so no section binder | same generality | none |
| Gordan bullet (from (i), at x and −x) | `A x = (x, −x)`; `A = (1; 1)` | first: range `{(t,−t)}`, no all-negative point; p = (½,½), `Aᵀp = 0`; second: x = −1 gives (−1,−1), and `Aᵀp = 1 ≠ 0` for every p | agrees with `TauCeti.exists_forall_dual_pos_iff` (contrapositive of ←) | C03 (wording) |
| Route (i): `geometric_hahn_banach_open` | `s = {(-1,0)}`: f = x₂, u = 0 | f < 0 on N, f ≥ 0 on s; u ≥ 0 from the closure; `g = (0,1)`, Σg = 1; `g_i < 0` gives f = u + 1 at a·e_i, contradiction | each step holds; N open and convex, instances on `ι → ℝ` (Lean) | none |
| Route (ii): `geometric_hahn_banach_compact_closed` | `K = {(1,−1)}`, f = −(¾x₁+¼x₂), u = −¼, v = −⅛ | f(1,−1) = −½ < u; f ≥ 0 > v on Q; h = (¾,¼), h·(1,−1) = ½ > 0; scaling gives h ≤ 0 on Q | each step holds; Q closed and convex (Lean) | none |
| Check 1 (boundary point) | `{(-1,0)}` | only p = (0,1), value 0; any p gives −p₁ ≤ 0; (−1,0) lies in the closed orthant | correct | none |
| Check 2 (convexity) | `{(−2,1),(1,−2)}` | sum of the two inequalities gives −(p₁+p₂) ≥ 0, against Σp = 1 (Lean); midpoint (−½,−½) | correct | none |
| Check 3 (empty ι) | ι = Fin 0 | space is one point, all-negative vacuously, s = ∅; Σp = 0 (Lean) | correct | none |
| Check 4 (strict form) | x(t) = (2−3t, −1+3t) | x₁ ≤ 0 ⇔ t ≥ ⅔; x₂ ≤ 0 ⇔ t ≤ ⅓; ends 3a−1, 2−3a (Lean); a = ⅓ gives 0 and 1 | correct | none |
| Check 5 (compactness) | `{x₁>0} ∪ {(0,x₂): x₂ ≥ 1}` | convex, misses the closed orthant; (0,1) needs a < 1; every (1,x₂) needs a = 1; (1,0) gives x₁ ≥ 0 | correct | none |
| Use by SimultaneousFeasibilityOfPrices 4.16, 4.17(d)(i) | ι = trades (nonempty), s = excess vectors | s convex by its 4.17(b); an all-negative point would solve the book; (i) gives the weights | hypotheses cover the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SimultaneousFeasibilityOfPrices 4.16 (consumer) | ConvexAnalysisAndDuality §1.5 | yes, at this head, end of Layer 1 | yes: first headline, finite nonempty ι, convex s, open orthant | §1.5 itself cites only Mathlib |
| SimultaneousFeasibilityOfPrices 4.17(d)(i) (consumer, through 4.16) | ConvexAnalysisAndDuality §1.5 | yes | yes, as above | the second headline is not used there |

Downstream use: SimultaneousFeasibilityOfPrices 4.16, 4 clauses: finite nonempty ι → "the set of trades is nonempty" in its 4.17(d)(i); convexity of s → its 4.17(b); s misses the open negative orthant → the book is not Solved; probability weights with nonnegative excess → §1.5(i) (`exists_simplex_dotProduct_nonneg`).

- Source locators: the change adds none, and §1.5 derives both statements from its *Needs:* line, with every step visible in the route. Both statements are special cases of Boyd–Vandenberghe §5.8.2, pp. 260–261, strict and nonstrict inequalities with domain the convex set, read in the authors' copy. Of the seeded sample only §1.5 falls in changed text; the other sampled targets are untouched and were not re-verified.
- Library declarations opened at the pins:
  - Mathlib `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`, in `Mathlib/Analysis/LocallyConvex/Separation.lean`; their hypotheses are as the routes use them, and the `LocallyConvexSpace`, `IsTopologicalAddGroup` and `ContinuousSMul` instances on `ι → ℝ` were checked in Lean.
  - Tau Ceti `TauCeti.exists_forall_dual_pos_iff`, in `TauCeti/Geometry/Convex/Cone/Alternative.lean`.
  - Tau Ceti `TauCeti.exists_admissible_bayes_risk_le_of_closed_convex` and the private `exists_supporting_risk_weights`, in `TauCeti/Statistics/Decision/CompleteClass.lean`. These cover closed, bounded-below sets with support at an admissible point, so they do not duplicate §1.5.
- Duplication by object:
  - Mathlib and Tau Ceti were searched for the orthant, Gordan, Stiemke and Motzkin forms, and probability vectors with sum 1; nothing states §1.5.
  - Roadmaps on main and open were searched for the orthant, Fan–Glicksberg, theorems of the alternative and the two Lean names. Only #8496's §1.5 has the same theorems (C01). ParetoEfficiencyAndScalarization 2.3 reproves the first inside a route, not as a target.
  - Neither Lean name is declared anywhere else.
- Cross-roadmap citations resolved: SimultaneousFeasibilityOfPrices cites §1.5 in 4.16, 4.17, its scope section, its supplier contracts and its `Suggested.lean` docstring, and all of them resolve at this head.
- Automatic checks:
  - The worker's checks all passed.
  - My runs: the dependency check gives 0 problems (133 roadmaps, 643 edges), the section check 0 findings against `eb438f8`, and the supplier-gap check no gap.
  - My full gate run flagged the three files of SimultaneousFeasibilityOfPrices as outside the folder. That folder is the pull request's own, so this is not a defect.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean` gives 0 errors and 50 warnings, all `sorry` (48 at the base plus the 2 new theorems). In the one-tactic probe, `simp` and `aesop` close neither new theorem.
- Placement:
  - §1.5 follows 1.4, the last unit of Layer 1, before `### Examples`, at the same level.
  - The id 1.5 was free at the base, and no bare `§1.5` occurs there.
  - No old line changed or was removed; no list line, record line or hidden text was added.
  - The Lean additions are whole theorems at the end of the file, with no other command.
  - No existing unit's fingerprint changed.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main), and IntegerHullsAndChvatalGomoryCuts, VariationalInequalities, LargeDeviations, HamiltonJacobiAndConservationLaws, ParetoEfficiencyAndScalarization (open). Nothing in them is shared with §1.5: they use Tau Ceti's Gordan theorem or this roadmap's Layers 3–4, and ParetoEfficiencyAndScalarization repeats the argument only inside a route. Within this roadmap, #8496 adds the same §1.5 and #8982 another §1.5 (C01).

Source independence: changed passages only; 6 passages compared (the two statements, the Gordan bullet, the two routes, the Checks) with 2 texts (Boyd–Vandenberghe §5.8.2, pp. 260–261, and the Mathlib docstrings of the two separation theorems). No wording is shared beyond standard names: Boyd–Vandenberghe argue through the dual of an auxiliary minimization, the README through Hahn–Banach. The change cites no source. Largest share of the README's locators: Bauschke–Combettes, 21 of about 82. Contents were not compared, since no layer was added, removed or reordered.

Research link: §1.5 is the coordinate case of the strong alternatives for convex inequality systems: Boyd–Vandenberghe 2004, §5.8.2, read; Fan–Glicksberg–Hoffman 1957, Proc. Amer. Math. Soc. 8, text not read. These are the separation steps of minimax and weighted-sum arguments. The roadmap is the graduate core of convex analysis in the README's references (Bauschke–Combettes 2017, Borwein–Lewis 2006, Rockafellar–Wets 1998).

Scope: mainstream mathematics — the roadmap's headlines rest on Springer and Cambridge monographs in its references. §1.5 is stated in general form by Boyd–Vandenberghe (Cambridge University Press, 2004, copyright page read) and by Fan–Glicksberg–Hoffman (Proc. AMS 8, 1957, from the AMS record). No cited source is the author's.

## Not verifiable

- Fan, Glicksberg, Hoffman, *Systems of inequalities involving convex functions*, Proc. Amer. Math. Soc. 8 (1957), 617–622. The AMS article page refused access (HTTP 403), and I looked nowhere else. It is used only for the research and scope lines.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
