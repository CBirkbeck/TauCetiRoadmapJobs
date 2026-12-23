# FIX-DESIGN-ArithmeticTensorProductFormulaPartX~2

Repair of the design of ArithmeticTensorProductFormulaPartX after the review `REV-DESIGN-ArithmeticTensorProductFormulaPartX` (one finding, F01; three small corrections C01–C03; three format notes N01–N03). Files changed: `packages/ArithmeticTensorProductFormulaPartX/design/README.md`, `packages/ArithmeticTensorProductFormulaPartX/design/plan.json`, `packages/ArithmeticTensorProductFormulaPartX/sources.toml`. No section id, layer id, clause label or planned addition changed.

## F01 (P2) — applied

The review's source-independence line calls this R01, and its list calls it F01. It is one finding.

I verified the claim against OAI26RHE lines 8011–8015 (Definition 3.41) and 8024–8029 (Theorem 3.43). The old 4.4(a) shared the runs the review lists, and it kept the source's clauses in the source's order.

Old → new. 4.4(a) now reports the two results in the roadmap's own objects:
- Definition 3.41 becomes: the star of 3.1 on a finite ρ with at least two directions; the finite-support ℓ² product (3.2 with these stars in place of T); apartments as the images of the charts of 3.2.
- Theorem 3.43 becomes four numbered assertions:
  - (1) the Theorem 3.27 functionals (trivial valuation; laws on local functionals for every p and λ > 0) are defined on the whole product;
  - (2) the pair distance is the ℓ² distance;
  - (3) Gaussian widths and convexity under simultaneous geodesic motion;
  - (4) the Section 3.2.1.1 properties, listed in a different order.

I did not take the review's wording as it stood, for two reasons:
- Its clause (1) read Theorem 3.27 as "one functional". That theorem (OAI26RHE lines 6342–6350) gives a global functional *and* probability laws for every prime and every λ > 0, so the text now says both.
- Its clause (4) kept the source's order of the four properties, which the review itself objected to.

Mechanical check: tokenised 4.4 against OAI26RHE lines 8005–8035, 6342–6365 and 8041–8140. The longest shared runs are:
- the locator "Section 3.2.1.1";
- four-word runs: "probability law on local", "at most countably many", "finite-dimensional Euclidean space", plus "rays at least two" and "on the whole product", which come from the older difference list (items 5 and 4).

Pattern repaired:
- I ran the same comparison over the whole README.
- ATG Definition 5.1 against 1.2: the longest shared run is 5 words, "set of at least two", which is ordinary wording.
- OAI26RHE Example 3.42 shared seven words ("although no apartment contains the three points") with the Check of 4.2, and six with the Check of 3.3. I reworded both ("… while the three points/groves lie in no common apartment").

## Small corrections and format notes (all applied)

- **C01.** True. The extraction's page 157 carries the running head 157 (OAI26RHE line 8038), and Section 3.3.2 begins there (line 8041). "… proves Theorem 3.43" closes Section 3.3.7 on the page with running head 172 (lines 8829, 8846), and Section 3.3.8 follows. "Proof on pp. 157–172 (Sections 3.3.2–3.3.7)" now appears in four places: 4.4(a), the Locators line of 4.4, the manifest locator of OAI26RHE (whose version note now also records p. 172 as checked), and the plan's 4.4 locator.
- **C02.**
  - 1.6, step 2: the case W(S) = 0 now cites the bound 0 ≤ P/ln 2 ≤ W(S)·log₂ of the tensor rank. That bound is ArithmeticTensorPrices §9.3(a), opened on main, read through ArithmeticTensorProductFormulaPartII §3.2(b), opened at its pull-request head: P/ln 2 is a local price there.
  - The case W(S) > 0 is now written out: P(t) ≤ P(u) = P(w) − W(S)·ln 2 < ln 2.
  - The *Needs:* line, the Dependencies paragraph and the plan prerequisites of 1.6 add ArithmeticTensorPrices §9.3 and ArithmeticTensorProductFormulaPartII §3.2 (the dictionary the step reads through).
  - 4.2: the route names 3.4 ("richness at E = ℝ (3.4)"), and the *Needs:* line, the Dependencies paragraph and the plan add 3.4.
- **C03.**
  - 2.6, step 1, now carries the filed pointer: "as in the route of ArithmeticTensorProductFormulaPartIII §2.1(i), here along any map of sites". I opened that route; it is the citation of PlanarPricesInPositiveCharacteristic §1.2.
  - 1.6, step 1, now names the monoid as "the monoid used in step 2 of the route of ArithmeticTensorProductFormulaPartIII §10.1". I opened that step; it applies Part III §8.1 to the monoid of objects.
  - The Scope list for ArithmeticTensorProductFormulaPartIII now also has "the monoid of objects, in the route of §10.1", as the filed list of what is owned elsewhere does.
  - Both pointers are in prose, outside the *Needs:* lines. The filed-text rows for §3 and §6 are below.
- **N01.**
  - The Conventions now say that the other parts cite this roadmap "in a numbering of their own, §1–§13 with lettered clauses, which is not the numbering of the sections here".
  - In 1.3, "The tree has" became "The roadmap repository has".
- **N02.** True: PressureLawsAndTaggedPackets §1.1 (at its pull-request head) defines a frame as an apartment a : E → Y. The second clause of 4.3 now reads "a frame G : E → Y of Y (PressureLawsAndTaggedPackets §1.1), that is an apartment from a finite-dimensional real inner product space E, and nonzero x, y ∈ E". The plan's 4.3 statement follows.
- **N03.** Applied as an added clause. The filed §3 states (i) for finite nonempty S, and the filed statement stays a target, as the filed-text rules require.
  - New 1.5(i′): on every set S, finite or not and possibly empty, the same function is a price at width 0, and the first half of (i) is its case of finite nonempty S. The route says why: nothing uses finiteness, and law (5) asks nothing on ∅. Status (i), (i′) T1.
  - Two Checks used the price beyond finite nonempty S, so they now cite (i′): the zero table of 2.1, on every set S (with the empty I handled by transport to a point, as in 2.6 step 3), and the capacity Check of 3.5 (price on any S).
  - The plan's 1.5 entry follows.

## Checks

Dependency check (last run):

```
candidate: ArithmeticTensorProductFormulaPartX is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 89 roadmaps, 372 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The totals varied between identical runs in this session (90/373, 88/365, 89/372) with no change to a citation in between, so the variation comes from the set of roadmaps the tool reads, not from this README. Every run reported 0 problems.

Section check:

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartX/README.md:361: ArithmeticTensorProductFormulaPartIX §2.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 1 finding(s) against c26465f17f58 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- The one UNRESOLVED line predates this round and was set aside by the review as a false positive. It is the citation in 2.8 of ArithmeticTensorProductFormulaPartIX §2.2, a board package whose design is not on main and has no pull request.
- I read §2.2 in that design's submission commit on the board: clause (c) states flats over ℚ on every ℝ^k, which is what 2.8 uses.
- No finding asked for a change, so the citation keeps its sign. The line will resolve once that roadmap is readable.
- `roadmaps resolve` gives the same four leads as before this round: that citation, and CATZeroSpaces §§5.3, 6.4 and 6.5. The last three are the planned additions, which are no defect at the design stage.

Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check` pass applies.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5(i′), price at width 0 on any S | S = ∅; S = ℕ with s = {0, 1}; c = 3 in law (3) | ∅: layouts of sets with at most one element, tensors are scalars, law (5) has no nonempty s ⊆ ∅; ℕ: Δ_s(2) = e₀₀ + e₁₁ is a block family, P = soft₀(0, 0) = 0 = 0·ln 2; P(3t) = ln 1 + 0 = 0 | holds; agrees with the entry-size Check of ArithmeticTensorProductFormulaPartII §3.2 | added |
| 2.1 Check, zero table, I = ∅ | t = 2, u = 0 scalars on ∅ | c = 1: 2^n is n-close to 2^n·ℤ (z = 1); c = 2: z = 0 leaves 2^n, z = 1 leaves 4^n − 2^n ≥ 2, both > 4^(−n); so (∅, 2) ⋠ (∅, 0) | respecting holds on ∅; route by transport to a point and 1.4(vi) | reworded |
| 1.6 step 2 | W(S) = 0; W(S) = 1/2 with P(w) ≤ ln 2 | 0 ≤ P/ln 2 ≤ 0·log₂ R gives P(t) = 0 < ln 2; P(β) = soft_W(0, 0) = W·ln 2, so P(u) ≤ ln 2 − (ln 2)/2, P(t) ≤ (ln 2)/2 < ln 2 | holds in both cases | citation added |
| 3.5 Check with 1.5(i′) | D = 0, D = −1; b = 1, v ≠ 0 | P(λ_a) = 0, P(cv(v)) ∈ {0, −∞}; D = 0: 0 < 0 false; D = −1: −ln 2 < 0 true | "D ≥ 0" in the Check is needed and present | reference updated |
| 4.2 *Needs:* adds 3.4 | — | the route's "richness at E = ℝ" is the definition of 3.4; 3.12 already needs 3.4, so scheduling is unchanged | consistent | added |
| 4.3, frame G : E → Y | E = ℝ², axes i ≠ j, r = 0, s = 1, r′ = 0, s′ = 2, x = (1, 0), y = (0, 1) | G(±x) = tip_i(0), tip_i(1); G(±y) = tip_j(0), tip_j(2); gap(G(x), G(y)) = 1 + 1 = 2 = ‖x − y‖²; with e(i) = e(j), G(x) = G(y) gives ‖x − y‖ = 0 | datum holds; the injection Check unchanged | reworded |
| 4.4(a) report | ρ with 2, 3, 4 directions | two directions: the star is ℝ and the product is finitely supported ℓ² sequences, (2) is 2.8's distance; three: tripods, as in 4.2; four: 4.1 Check excludes an embedding into lines and tripods, and difference 5 says this route does not reach it | the report agrees with 4.1, 4.2 and the differences | reworded |
| 3.3 Check, three tips (reworded) | unit vectors v₀, v₁, v₂ pairwise at distance 2 | ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1, so v₁ = −v₀ = v₂, against ‖v₁ − v₂‖ = 2 | no common apartment | reworded |
| C01 locator | running heads | p. 157 at OAI26RHE line 8038 with Section 3.3.2 at 8041; p. 172 at 8829 with "proves Theorem 3.43" at 8846 and Section 3.3.8 at 8847 | pp. 157–172 | corrected |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §3 (a), (i), (ii) | 1.5(a), 1.5(i), 1.6(ii) | (a), (i), (ii) same. (i′) added beside (i) (N03), with (i) said to follow from it. The filed route's pointer "as in the route of Part III §10" is now carried in prose in step 1 of 1.6 as ArithmeticTensorProductFormulaPartIII §10.1, route step 2 (C03). The filed "by the entry bound" is now cited as ArithmeticTensorPrices §9.3(a) through ArithmeticTensorProductFormulaPartII §3.2(b) (C02) |
| §6 (a) | 2.6 | reworded. The filed pointer "Part III §2(i), route" is carried in step 1 as "as in the route of ArithmeticTensorProductFormulaPartIII §2.1(i)", beside PlanarPricesInPositiveCharacteristic §1.2, the statement used for arbitrary maps of sites (C03) |
| §12 (a) | 4.2 | same statement; the *Needs:* line adds 3.4 (C02) |
| §12 (b) | 4.3 | reworded (N02). Filed: "a frame G … and nonzero x, y in its space"; now "a frame G : E → Y …, that is an apartment from a finite-dimensional real inner product space E, and nonzero x, y ∈ E", as PressureLawsAndTaggedPackets §1.1 defines a frame |
| §13 (a) | 4.4(a) | reworded (F01): the filed report of Definition 3.41 and Theorem 3.43 is now in the roadmap's own objects, with the same content; the 13 differences are unchanged. The proof locator is corrected to Sections 3.3.2–3.3.7, pp. 157–172 (C01, a page slip of the design, not of the filed text, which cites main.tex lines) |

## Beyond the filed text

- 1.5(i′): the zero-width price is a price on every set of sites. It is the entry-size Check of ArithmeticTensorProductFormulaPartII §3.2 at the trivial absolute value, stated here because two Checks of this roadmap use it.

## Ownership and sources

- No new construction or supplier citation beyond those listed. ArithmeticTensorPrices §9.3 (main) and ArithmeticTensorProductFormulaPartII §3.2 (open #7877) were already suppliers of this roadmap. ArithmeticTensorProductFormulaPartIII §10.1 is cited in prose only, and that roadmap is earlier in the merge order.
- No source was fetched or added. The three manifest keys are unchanged except for the OAI26RHE locator and its version note.

## For the maintainer

- No id that other roadmaps cite changed. The section numbers, the clause-label table and the planned additions CATZeroSpaces §§5.3, 6.4 and 6.5 are as before. The new clause label (i′) lies inside 1.5.
- The section check keeps one UNRESOLVED line until ArithmeticTensorProductFormulaPartIX is readable on main or in a pull request. This roadmap belongs right after it in the merge order.
