# Review of ConvexAnalysisAndDuality (pull request #8975 at 4c3750b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `eb438f8`. The change is one supplier addition, §1.5 *Alternatives for convex sets* at the end of Layer 1, its two theorems in `Suggested.lean`, and one line among the downstream consumers. Both statements are true as stated, both routes go through against the pinned Mathlib separation theorems, the Lean signatures say what the prose says, the five Checks give the values they claim, and the consumer line is true. There is no finding; there are two small corrections (a third open pull request adds a different section under the id 1.5; one ambiguous pronoun in §1.5) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — A third open pull request adds a different section under the id 1.5, and the description does not mention it

The second to merge renumbers its addition and its citations. Three open pull requests add a `### 1.5` at the end of Layer 1 of this roadmap: this one; #8496 (SimultaneousFeasibilityOfPricesPartII), whose §1.5 has the same title, the same two headlines and the same two Lean names; and #8982 (ActivationOfProjectedProductsPartII), whose §1.5 is *Fourier–Motzkin elimination*, followed by a §1.6 *Cuts of a convex body by hyperplanes*. The heads conflict in `README.md` (with #8982 also in `Suggested.lean`).

The description settles the clash with #8496 ("whichever of the two merges second is to cite the §1.5 then on main rather than add a second copy of it"), which is right. It says nothing of #8982, whose statements are different: a sentence saying that #8982 merges after this pull request and takes the next free ids for its two sections would complete it.

## C02 — In §1.5, "its strict form" reads as the strict form of Gordan's alternative

In the third bullet of §1.5 (lines 248–249): "This is one direction of Gordan's alternative of 1.4, and the second headline is its strict form for compact sets". The nearest antecedent of "its" is Gordan's alternative, which is about a linear image and has no compact case; what is meant is the first headline. Suggested: "…, and the second headline is the strict form of the first for compact sets."

## N01 — The two §1.5 theorems stand under the heading for library declarations in `Suggested.lean`

They follow the `#check` block under `/-! ## Suppliers named in the README -/`, after the namespace closes; the end of the Layer 1 section body would keep them with Layer 1. Form only: the end of the file is an allowed place for an addition.

## Verified sound

Earlier remarks (the review at `4f70ccd` had no finding): its C01 (three adders of §1.5) — partly: the description now states the rule for #8496, quoted above; #8982 is still unmentioned (C01). Its C02 (description does not name the addition) — repaired: "a new section at the end of its Layer 1, §1.5 Alternatives for convex sets, with its two Lean statements, cited from this roadmap in 4.16 and 4.17(d)(i), and an entry for this roadmap among its downstream consumers". Its C03 ("its strict form") — not repaired (C02). Its N01 — not repaired (N01). Its N02 (consumer line) — repaired, lines 1158–1159.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 first headline, README and `exists_simplex_dotProduct_nonneg` | `s = ∅`; ι a point; `s = {(-1,0)}`; `s = {(t,−t)}`; ι empty | ∅: any p, exists as ι nonempty; point: `s ⊆ [0,∞)`, p = 1; `{(-1,0)}`: `−p₁ ≥ 0` forces p = (0,1), value 0; line: p = (½,½), value 0; empty ι: Σp = 0 ≠ 1 | true; `Nonempty ι` needed and present | none |
| §1.5 second headline, README and `exists_simplex_dotProduct_pos` | `K = ∅`; `K = {(1,−1)}`; segment (2,−1)–(−1,2); `K = {(−1,0)}`; non-compact set of Check 5 | ∅: any p; `{(1,−1)}`: `2p₁ − 1 > 0`, p₁ > ½; segment: a ∈ (⅓,⅔); `{(−1,0)}` lies in the closed orthant, hypothesis fails; non-compact: no p | true; compactness needed and present | none |
| Lean against README | elaborated types of both | `Disjoint s {x \| ∀ i, x i < 0}` (resp. `≤`), `Fintype`, `Nonempty`, `Convex ℝ`, `IsCompact` all in the signature; declared outside any section, no binder to lose | same generality | none |
| Gordan bullet | range of `A = (1; −1)`; `A = (1; 1)` | first: range `{(t,−t)}` has no all-negative point, p = (½,½), `Aᵀp = 0`; second: x = −1 gives (−1,−1), and `Aᵀp = p₁+p₂ = 1 ≠ 0` for every p | consistent; p·Ax ≥ 0 at x and −x gives `Aᵀp = 0` | C02 (wording) |
| Route of the first headline | `geometric_hahn_banach_open` with the open set N; `s = ∅` | pinned statement: `f < u` on the open set, `u ≤ f` on the other, as used; `g_i < 0` gives `f(a e_i) = u+1 > u` in the closed orthant; for `s = ∅` Mathlib's proof returns `f = 0`, `u = 1`, so the separate empty case is needed | every step holds | none |
| Route of the second headline | `geometric_hahn_banach_compact_closed`; `K = {(1,−1)}` with f = −(¾x₁+¼x₂) | pinned statement: `f < u` on K, `u < v`, `v < f` on Q; `0 ∈ Q` gives v < 0; Q a cone gives `h ≤ 0` on Q; example: h(1,−1) = ½ > 0, h(e_i) = ¾, ¼ | every step holds | none |
| Check 1 | `{(-1,0)}` | p·x = −p₁ ≤ 0, equality only at p = (0,1) | true | none |
| Check 2 | `{(−2,1),(1,−2)}` | `p₂ ≥ 2p₁ ≥ 4p₂` with p ≥ 0 gives p = 0; midpoint (−½,−½) | true | none |
| Check 3 | ι empty | the one point is all-negative vacuously, so s = ∅; empty sum 0 ≠ 1 | true | none |
| Check 4 | x(t) = (2−3t, −1+3t) | x₁ ≤ 0 ⇔ t ≥ ⅔; x₂ ≤ 0 ⇔ t ≤ ⅓; end values 3a−1 and 2−3a; at a = ⅓: 0 and 1 | true | none |
| Check 5 | `{x₁>0} ∪ {(0,x₂) : x₂ ≥ 1}` | convex (a proper combination with a point of x₁ > 0 has x₁ > 0); (0,1) needs a < 1; (1,x₂), x₂ → −∞, needs a = 1; (1,0)·x = x₁ ≥ 0 | true | none |
| Consumer line, lines 1158–1159 | SimultaneousFeasibilityOfPrices 4.16, 4.17(d)(i) at this head | 4.16 restates the first headline and has `*Needs:* ConvexAnalysisAndDuality §1.5`; the route of 4.17(d)(i) applies 4.16 to the excess vectors; the second headline is not used there | true; names only the user and the sections | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | no other roadmap (Mathlib only; 1.4 of this roadmap in prose) | — | — | 1.4 names Gordan's alternative as `TauCeti.exists_forall_dual_pos_iff`, present at the pin |
| SimultaneousFeasibilityOfPrices 4.16 (consumer) | ConvexAnalysisAndDuality §1.5 | yes, at this head | yes: finite nonempty ι, convex s, open orthant, probability vector | — |

Downstream use: SimultaneousFeasibilityOfPrices 4.17(d)(i), 4 clauses: finite nonempty index set → "the set of trades is nonempty" in its route; convexity of the excess vectors → its 4.17(b); no all-negative point → the book is not Solved; weights `w ≥ 0`, `Σw = 1`, nonnegative weighted excess → §1.5 first headline.

- Library declarations opened at the pins: Mathlib `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` (`Mathlib/Analysis/LocallyConvex/Separation.lean`), the first also applied on `ι → ℝ` in a probe file; Tau Ceti `TauCeti.exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean`); Tau Ceti `exists_admissible_bayes_risk_le_of_closed_convex` and the private `exists_supporting_risk_weights` (`TauCeti/Statistics/Decision/CompleteClass.lean`): support at an admissible point of a convex set, a different statement and not a duplicate of §1.5.
- Duplication by object: no declaration of the pinned Mathlib or Tau Ceti separates a convex set from an orthant by a probability vector; among roadmaps on main and open, only the §1.5 of #8496 states the same theorems (C01); SimultaneousNearMinimizers and SimultaneousFeasibilityOfPrices cite §1.5 and do not restate it as their own.
- Sources: the change adds no locator; §1.5 derives both statements from its *Needs:* line, and the derivation is complete in the route. No target of the seeded sample lies in changed text; 1.4, which the new section cites, was read for what it says of Gordan's alternative.
- Automatic checks: the worker's checks all passed. My runs: the dependency check, 159 roadmaps, 835 edges, 0 problems; the section check, 0 findings against `eb438f8`; no supplier gap. My run of the whole gate lists the three files of SimultaneousFeasibilityOfPrices as changed outside the folder; that folder is the pull request's own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean`: 0 errors, 50 warnings, all `sorry`. One-tactic probe: `simp` makes no progress on either new theorem.
- Placement and record: §1.5 follows 1.4, the last unit of Layer 1, before `### Examples`, as a heading of the same level; 0 lines removed or altered against the merge base; no layer or item removed; no record line, no gap, no hidden text; the Lean addition is two whole theorems at the end of the file with no other command. `metadata.toml` unchanged (`core = true`).
- Pull request text: the description's sentences on this folder agree with the head (C01 for what it leaves out).
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main), IntegerHullsAndChvatalGomoryCuts, VariationalInequalities, ParetoEfficiencyAndScalarization (open); nothing shared with §1.5 (they use Tau Ceti's Gordan and Tucker theorems, Farkas' lemma of 1.4, or Layers 3–4). Within this roadmap, #8496 adds the same §1.5 and #8982 another (C01).

Source independence: changed passages only; 6 passages compared (the two statements, the Gordan bullet, the two routes, the Checks) with 1 text, the Mathlib module of the two separation theorems; none shared beyond standard names. The change cites no source. The share of locators was not recounted and contents were not compared: no layer is added, removed or reordered.

Research link: the roadmap is the graduate core of convex analysis and duality as in its references (Bauschke–Combettes 2017, Borwein–Lewis 2006, Rockafellar–Wets 1998, Boyd–Vandenberghe 2004); §1.5 is the separation step of minimax and weighted-sum arguments, beside the Farkas and Gordan alternatives of 1.4. Rests on the README.

Scope: mainstream mathematics — the roadmap's headlines rest on Springer and Cambridge monographs in its references. §1.5 is stated in general form by Boyd–Vandenberghe (Cambridge University Press, 2004, copyright page read) and by Fan–Glicksberg–Hoffman (Proc. AMS 8, 1957, from the AMS record). No cited source is the author's.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
