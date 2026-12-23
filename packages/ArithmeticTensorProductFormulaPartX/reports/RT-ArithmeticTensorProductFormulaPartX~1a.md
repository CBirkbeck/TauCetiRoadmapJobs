<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44000#issuecomment-8001541247 -->
Red team round 1 pass a (claude) of 6574443

Verdict: accepted

**Source independence:** not independent — the three sources (OAI26RHE, OAI26lib, ATG) are one author's collection, the OpenAI Math Release and its formal library at one commit; the manuscript and the library agree where compared, and no outside source confirms the statements.

**Research link:** the headline theorem is the scene hypothesis of the collection's formal assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; it is compared with ATG Definition 5.1 and Lemma 5.2 and OAI26RHE Theorem 3.43, with Strassen's duality (AsymptoticSpectra §1.2) as the classical analogue of 1.6.

**Scope:** in scope by a maintainers' decision — decision 1, on the OpenAI mathematics collection being in scope although unrefereed, covers all three sources (OAI26RHE, OAI26lib, ATG), which are that collection at one commit; the refereed-publication test is not met by any of them; the legal-access test is met (authors' public repository, Apache-2.0 as recorded in the manifest).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No statement, route, dependency, locator or Lean declaration was found wrong after a full read of the README (889 lines), Suggested.lean (38 declarations), the three supplier additions and the filed text. The remarks below are three small corrections and four format notes.

## C01 — The duality 1.6 uses ArithmeticTensorProductFormulaPartIII §10.1 without listing it among its needs

Step 1 of the route of 1.6 (README line 180) works on "the monoid used in step 2 of the route of ArithmeticTensorProductFormulaPartIII §10.1", and the list "Owned elsewhere" (line 798) records that monoid as taken from §10.1 for 1.6. The `*Needs:*` line of 1.6 (line 188) names PartIII §8.1 only, the Layer 1 Dependencies paragraph follows it, and the contract "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII" (lines 839–842) lists §2.1 and §8.1 only. A formaliser reading the Needs line would not learn that the monoid of objects is taken from that route. PartIII §10.1 exists at the head of its open pull request and states the monoid as used, so nothing is missing mathematically. Repair: add "ArithmeticTensorProductFormulaPartIII §10.1 (the monoid of objects in step 2 of its route)" to the Needs line of 1.6, to the Layer 1 Dependencies paragraph and to the PartIII contract.

## C02 — The route of 3.1 attributes to CATZeroSpaces §6.4 a clause that section does not state

Clause (i) of 3.1 (line 402) asserts that for δ ≠ δ′ the map line_(δ,δ′) is an isometric embedding of ℝ with value the origin at 0. The route (line 404) says "(i) is that section for this ρ". The added unit §6.4 states the metric, completeness, the four-point condition, CAT(0), and that any two points lie on the image of some geodesic line through the vertex; it does not state that each named line_(δ,δ′) is isometric, and 3.2 (charts) and 3.11 (the filling) use the named lines. The filed text, §7, board issue 40876, carried the missing sentence: the line is isometric on each half-line and the radii add across 0. The claim is true (for s ≥ 0 > t the two points lie on different rays, at distance s + (−t) = |s − t|). Repair: restore that sentence in the route of 3.1.

## C03 — Four Needs lines cite CATZeroSpaces by layer while the prose and the contracts cite §§5.3, 6.4, 6.5

The `*Needs:*` lines of 3.1 (line 415), 3.2 (line 442), 3.4 (line 484) and 3.10 (line 622), and the Layer 3 Dependencies paragraph (line 670), read "CATZeroSpaces Layer 6 (its section on wedges of rays)" and the like, whereas the routes of the same targets (lines 404, 440), the list "Owned elsewhere" (line 806) and the supplier contracts (lines 872–875) cite §5.3, §6.4 and §6.5. The layer form is accurate today, since those sections exist only as this package's additions; once the additions are ported the Needs lines are the one place that will not carry the section number. Repair: at the port, replace the layer form by §5.3, §6.4 and §6.5 in those five lines.

## N01 — CATZeroSpacesPartII §3.4 is compared in 3.1 and absent from the ownership lists

The Comparisons paragraph of 3.1 (line 413) cites CATZeroSpacesPartII §3.4 (real trees are CAT(κ) for every κ; found at the head of its open pull request, stating that). The other two comparison-only roadmaps, ContinuumRandomTrees and AsymptoticSpectra, each have a line under "Owned elsewhere" and a contract heading; this one has neither.

## N02 — Unit 6.4 makes ContinuumRandomTrees a supplier of CATZeroSpaces

The added unit §6.4 names its conclusion "a complete real tree (ContinuumRandomTrees §1.3)". CATZeroSpaces on main does not list ContinuumRandomTrees among its suppliers. No cycle arises: ContinuumRandomTrees mentions CATZeroSpaces only in its scope prose, and the dependency check below reports no problem. The port should add the supplier line and the Layer 6 Dependencies entry.

## N03 — One consumer sits before this roadmap in the merge order

"Downstream consumers" (line 775) records that PressureLawsAndTaggedPacketsPartII takes 2.1, 2.4 and 2.5 as hypotheses. In the merge order that roadmap is placed before this one. This is not a defect of the package (the edge belongs to the consumer, and the dependency check passes), but the consumer's citation will point upward when it is written.

## N04 — Consumers cite the filed numbering

The Conventions paragraph "Clause labels" states accurately that consumers cite this roadmap in the filed §1–§13 numbering, while the README has 31 units in four layers. The correspondence is given there; it is the only place where it is given.

## Verified sound

Counts: 38 Lean declarations read (8 theorems, all with elaborated signatures compared against the README statements, no lost binder); 31 targets read, each with statement, route, Needs, Status and Checks; 47 locators verified (2 in ATG, 12 in OAI26RHE, 33 named declarations in 10 files of OAI26lib); every Check of the 28 Checks blocks of the README and of the 3 additions tested; 14 sibling roadmaps' citations checked (42 section citations, table below).

- **Lean against README.** `IsCloseToMultiple`, `IsApproximatedBy`, `ModularLE` say what 1.1–1.2 say (precision cn, height kn, rank ⌊n/c⌋, "for every c ≥ 1 some k, eventually in n"); `RespectsComparison`, `PreservesComparison`, `HasModularPrice` match 1.5 and 2.1; `tripodSet` in `WithLp 1 (Fin 3 → ℝ)` carries the distance of 3.1(a); `GroveSpace` and `StarSceneSite` carry the distance D of 3.2 through `Finsupp.dist_def` and `WithLp.prod_dist_eq_add`. The instance `Fact (1 ≤ (2 : ℝ≥0))` is needed: the pinned Mathlib has none. The definitions restated from ArithmeticTensorProductFormulaPartII are identical to those in that roadmap's Suggested.lean at the head of its pull request. The module docstring names 2.6 as not statable, and no theorem is padding: each of the 8 is a README target with a T1 route or a headline.
- **Degenerate cases of the Lean statements.** Empty site sets, empty `s`, empty `I`, one-point `ι` and `c = 0` in ⌊n/c⌋ were each read through; none makes a statement false or vacuous in an unintended way (rows 24–26 below).
- **Routes re-derived.** 1.2 Remark; 1.3(ii) (order of choices); 1.4(v), (viii); 1.5(i), (i′); 1.6 step 2; 2.2(ii)–(iii′); 3.5(v); 3.6 in full; 3.7 steps 3–5; 3.9 (readiness places a outside right and b outside left, so the conclusion d(a, b) = 2 does not contradict d(a, b) = 0 under d, a and b not being together); 3.10 from the addition §5.3; 3.11; 4.1 Check on four rays; the three additions (§5.3 proof, §6.4 four-point computation, §6.5 route).
- **Ownership.** No other roadmap on main or at an open head owns wedges of rays, finite-support ℓ² products, rigidity across two half-spaces, modular comparison or the star scene. The changed files are all inside the package folder.
- **Policy.** No pull-request number, `lemma`, `set_option`, machine path or unfilled gap marker in the README, the Lean file or the additions.

Adversarial pass:

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, heights (line 71) | 3/4, 5, 1/3 | 4·3/4 = 3, 2·3/4 = 3/2; 5 ≤ 8, 5 > 4; 2^k/3 never an integer | holds | none |
| 1.1 Check, closeness (line 72) | b = 1: 0.75 and 2.5 | 0.75: errors 0.75 (z = 0), 1.25 (z = ±1), bound 0.5; 2.5: error 0.5 at z = 1 | holds | none |
| 1.2 Check, entry 1 from 0 (line 91) | c = 1, n = 1 | \|1 − 2z\| = 1 at z = 0 and z = 1, bound 1/2 | holds | none |
| 1.2 Remark, ⪯ against ⪯₂ (line 78) | ε = 1/3, c = 2 | c′ = max(c, ⌈1/ε⌉) = 3 gives rank 2^⌊n/3⌋ ≤ 2^(εn) and error 2^(−3n) ≤ 2^(−2n) | both directions hold | none |
| 1.4(v), why the label (line 151) | e₀⊗e₀ + e₁⊗e₁ on two sites | flattening rank 2 against 1 for the scalar; with the label, I₂ against Δ(2) = I₂ | holds | none |
| 1.4(viii), one p suffices (line 133) | p = 2, c = 3 | apply the hypothesis at c′ = cp = 6: rank ⌊2n/6⌋ = ⌊n/3⌋ at length 2n, precision 6·2n ≥ 3·2n | holds | none |
| 1.5(i′), width 0 on any S (line 161) | S = ∅; two nonzero tensors; a zero factor | P = 0, 0 + 0 = 0; P(0) = −∞ on both sides of law (1) | laws hold | none |
| 1.6 Check, one site (line 197) | t = 0; t ≠ 0, u = 0; both nonzero | −∞ ≤ anything; 0 ≤ −∞ false and t ⋠ 0; 0 ≤ 0 | both sides agree | none |
| 2.1 Check, zero table (line 253) | I = ∅ | scalar tensors only; 1.4(vi) gives t ⪯ u ⟹ t = 0 or u ≠ 0, P monotone | holds | none |
| 2.2 Check, ℓ∞ (line 274) | a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | d(a,z) = d(b,z) = 1, d(a,b) = 2, d(m,z) = 2; 4 ≤ 1/2 + 1/2 − 1 = 0 false | holds | none |
| 2.5 Check, two step values (line 329) | Y = ℝ², c ∈ {1, 2} | r = 1 at c = 1, r = 1/2 at c = 2 for the same pair of sites | holds | none |
| 2.7 Check, bound of 2.3(iv) (line 368) | P_i = i·P, ‖a − b‖ = 1 | P_i(wire) = i·ln 2 → +∞ | holds | none |
| 3.1 Check, tripod distances (line 423) | (1,1),(2,2); (1,1),(2,1); line_(1,1) | 1 + 2 = 3; \|1 − 2\| = 1; 0 against 2 | holds | none |
| 3.2 Check, a gap (line 451) | tip_0(1), tip_1(2) | 1² + 1² = 2; chart images of (1,0), (0,1) at √2 | holds | none |
| 3.3 Check, three tips (line 469) | three unit vectors pairwise at distance 2 | 4 = 2 − 2⟨v_r, v_s⟩ gives ⟨v_r, v_s⟩ = −1, so v₁ = −v₀ = v₂ and ‖v₁ − v₂‖ = 0 ≠ 2 | holds | none |
| 3.4 Check, base point (line 493) | o = (1,1), targets (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints are the origin, 0 against ‖v/2 − w/2‖ = 1 | holds | none |
| 3.5(v) and its Check (line 518) | two points at distance d > 0, W(∅) = 0 | d + 0 > 0 + 0; inequality holds once s is nonempty | holds | none |
| 3.6, n = 0 (line 541) | C_c = {0} | √(2π)·∫ (aξ)⁺ dγ = √(2π)·a/√(2π) = a | holds | none |
| 3.6, one c is not enough (line 542) | n = 1, D = 1.9, a = (1, 1), c = 0 | 1.9 ≤ 2; 3.61 > 2 | holds | none |
| 3.6, M finite (line 531) | n = 1 | c·gain(c, 1) ≤ √(2π)·√(2/π)·E[(ξ⁺)²] = 2·(1/2) = 1 | bounded | none |
| 3.10 Check, the fold (line 630) | f(τ) = ray_1(\|τ\|) | d(f(1), f(−1)) = 0 against 2; hypothesis at a cross pair fails | holds | none |
| 4.3 Check, injection (line 736) | e(i) = e(j), r = 0, s = 1, r′ = 0, s′ = 2 | G(x) = G(y) forces x = y, then tip(1) = tip(2), false | holds | none |
| addition §5.3 Check, ℓ¹ | f(2) = (2,0), f(−3) = (2,1) | d = 1 against 5; on τ ≤ 0 and at (1, −1) distances are kept (2 = 2) | holds | none |
| addition §6.4 Check, four rays | four points at radius 1 | the three pairing sums are 2 + 2 = 4 | holds | none |
| addition §6.5 Check, not complete | partial sums of Σ 2^(−n)e_n | d(s_N, s_M)² = Σ_(N<n≤M) 4^(−n) → 0; a limit would have infinite support | holds | none |
| Lean `pow_card_add_one_le_sum_of_apexGain_le`, I = ∅ | D = 1 | hypothesis reads gain(c, 1) ≤ 0, false since gain(c, 1) > 0; conclusion 1 ≤ 0 false | vacuous, not false | none |
| Lean `exists_isPrice_respectsComparison_starSceneSite`, s = ∅ | no sites | the width-0 price of 1.5(i′) on the empty set; the distance clause is empty | true | none |
| Lean `ModularLE`, c = 0 | n / 0 = 0 in ℕ | the quantifier is over c ≥ 1, so the case does not occur | no effect | none |

Supplier citations:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6, 3.7 | ArithmeticTensorProductFormula §1.1 | head of its open pull request | yes | Gaussian width |
| 1.1, 1.3, 1.4, 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | head of its open pull request | yes | layouts, kernels, labels, wires |
| 1.5–1.7, 2.1, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | same | yes | laws (1)–(5), pair distance |
| 1.6, 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | same | yes | crude prices |
| Scope | ArithmeticTensorProductFormulaPartII §3.4 | same | yes | folding |
| 1.6, 2.6, 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | same | yes | clauses (v), (vi) |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | same | yes | pull-backs, multiples, extensions |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | same | yes | wire laws |
| 2.3, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | same | yes | limits along ultrafilters |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | same | yes | insertion at every fraction |
| 2.2, 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | same | yes | CN at every fraction |
| Scope (route of 3.5(v)) | ArithmeticTensorProductFormulaPartII §6.5 | same | yes | increment of models |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.1 | same | yes | widths along an air |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.2 | same | yes | widths on a Euclidean flat |
| 2.7, 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | head of its open pull request | yes | clause (i) |
| 1.6, 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | same | yes | dominated homomorphisms |
| 1.6 (route) | ArithmeticTensorProductFormulaPartIII §10.1 | same | yes | missing from Needs: C01 |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | head of its open pull request | yes | clause (c), every k ≥ 0 |
| 1.1–1.3 | ArithmeticTensorPrices §3.1 | main | yes | closeness, dyadic heights |
| 1.2, 1.7 | ArithmeticTensorPrices §4.1 | main | yes | ⪯₂ on J with at least two parties |
| 1.2, 1.7 | ArithmeticTensorPrices §4.2 | main | yes | modular prices, flattening ranks |
| 3.9 | ArithmeticTensorPrices §9.2 | main | yes | clause (c) |
| 1.6, 1.7, 3.5 | ArithmeticTensorPrices §9.3 | main | yes | clauses (a), (b) |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | head of its open pull request | yes | joint convexity |
| 1.3 | ArithmeticTensorPricesPartII §5.1 | same | yes | comparison only |
| 1.6, 1.7, 3.5 | ArithmeticTensorPricesPartII §5.2 | same | yes | comparison only |
| 1.6, 2.6, 2.7 | ArithmeticTensorPricesPartII §8.4 | same | yes | objects, dual-test prices, (a), (d) |
| 3.5 | SpectralPointsOfPlacedTensors §7.1 | head of its open pull request | yes | |
| 3.5 | SpectralPointsOfPlacedTensors §7.2 | same | yes | |
| 3.5 | SpectralPointsOfPlacedTensors §7.3 | same | yes | nonempty intersection needed, as the Check says |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | head of its open pull request | yes | API "Pull-backs and multiples" |
| 2.4, 3.3, 4.3 | PressureLawsAndTaggedPackets §1.1 | head of its open pull request | yes | scenes, apartments, sites |
| 2.2 | CATZeroSpaces §1.1 | main | yes | CN at midpoints |
| 3.4, Scope | CATZeroSpaces §6.1 | main | yes | binary ℓ² products |
| 3.10 | CATZeroSpaces §5.3 | this package's addition | yes | CN at every fraction is the hypothesis, supplied by 2.2(ii) |
| 3.1 | CATZeroSpaces §6.4 | this package's addition | yes, except the named lines | C02 |
| 3.2, 3.4 | CATZeroSpaces §6.5 | this package's addition | yes | Lean form matches `Finsupp.dist_def` for copies of one space |
| 3.1 | ContinuumRandomTrees §1.1 | main | yes | comparison only |
| addition §6.4 | ContinuumRandomTrees §1.3 | main | yes | four-point condition, complete real trees; N02 |
| 1.6 | AsymptoticSpectra §1.2 | main | yes | comparison only |
| 3.1 | CATZeroSpacesPartII §3.4 | head of its open pull request | yes | comparison only; N01 |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §6.1 | head of its open pull request | yes | clause (a), finite products |
| Summary, Scope | PressureLawsAndTaggedPacketsPartII (consumer) | merge order | n/a | N03 |
| Summary | TateShafarevichFiniteness (served) | main | n/a | named as a served result only |
| addition §5.3 | Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le` | pinned library | yes | |
| additions | Mathlib `Metric.gromovProduct`, `lp`, `Finsupp.dist_def` | pinned Mathlib | yes | |

Dependency check on the pull request:

```
depcheck: 94 roadmaps, 419 edges, 0 problem(s)
```

Section check, with the eight open-pull-request suppliers read at their heads:

```
sections: 0 finding(s) against 9fdfac9bf2f3
```

The three CATZeroSpaces sections §5.3, §6.4, §6.5 are found only in this package's additions, as intended; `additions.json` gives each its layer, number and title, and the numbers follow the last units on main (5.2 and 6.3).

Locators verified: ATG Definition 5.1 and Lemma 5.2 on printed p. 12 (ATG line 577, ATG line 587); OAI26RHE §3.3, Definition 3.41, Example 3.42 and Theorem 3.43 on p. 156 (OAI26RHE line 8005, 8011, 8016, 8024), Definition 3.44 on p. 157 (line 8045), Definition 3.45 on p. 158 (line 8136), Definitions 3.46–3.48 on p. 166 (lines 8533–8555), the proof ending on p. 172 (line 8846), Theorem 3.27 and §3.2.1.1 (lines 6342, 6303); in OAI26lib, EllipticRank/Star/Main.lean (`growAxes`, `step`, `prices`, `star_done`), RC/Modular/Comparison.lean (`Small`, `Pure`, `Mixture`, `Error`, `applyK`, `Approx`, `Comparison`), RC/Modular/Criterion.lean line 114 (`comparison_iff`), RC/MNP.lean lines 20 and 27 (`Respects`, `Distances`), RC/Scene/Prices.lean (`ModularPrices`), St/Growth/Fire.lean (`Duo`, `Rich`, `Flats`, `Rich.ahead`, `Rich.sub`, `flats_inner`, `Flats.mul`, `Rich.fire`), St/Growth/Rigid.lean (`transfer`, `rigid`), St/Capacity/Sample.lean lines 35, 40, 113 (`Hit`, `hit_pull`, `sample`), St/Clone/Compact.lean lines 26 and 68 (`Ready`, `Ready.clone`), St/Screen/Cube.lean lines 57, 62, 190 (`corners`, `gain`, `amplification`). Each states what the README says at the citing target; in particular `comparison_iff` has the hypotheses of 1.6 (S finite and nonempty), `Ready` has the eight clauses of 3.9, and `amplification` is the last clause of 3.6 with the same exponent.

Locator share: of the 31 `Locators:` lines, 30 cite OAI26lib, 1 cites OAI26RHE and 1 cites ATG. Arrangement: the four layers do not follow OAI26RHE §§3.3.1–3.3.8 (4.4 lists thirteen differences of route and statement), and the library has no table of contents to follow. Wording was compared at 4.4(a) against OAI26RHE lines 8011–8029, at the three-tips Check against Example 3.42, at 1.2 against ATG lines 577–589, at 4.4 items 8–9 against OAI26RHE lines 8319–8334, at 1.1–1.2 and the Lean docstrings against the docstrings of RC/Modular/Comparison.lean, and at 3.12 against Main.lean: no copied passage.

Filed text: 13 sections compared; departures: none

## Not verifiable

- The remaining OAI26lib locators (the files not listed above, about fifty file names across the 30 lines) were not opened; their existence and content are unconfirmed.
- The statuses "proved in the collection's Lean development" rest on the library's own text; nothing was built, though the ten library files read contain no `sorry` and no `axiom`.
- The routes marked as outlines (1.6 step 1, 2.6, 3.5(iv), 3.7, 3.9, 3.11) were checked for consistency of statement and for their Checks, not proved end to end; they are the library's routes.
- In OAI26RHE Theorem 3.27 (line 6342) the text extraction does not show whether the field is ℚ or its algebraic closure; difference 6 of 4.4 depends on it.
- The consumers named under "Downstream consumers" exist on the board as designs or filed texts only; what they will cite cannot be compared with a README.

## Source issues

- none

Source independence: not independent — the three sources (OAI26RHE, OAI26lib, ATG) are one author's collection, the OpenAI Math Release and its formal library at one commit; the manuscript and the library agree where compared, and no outside source confirms the statements.

Research link: the headline theorem is the scene hypothesis of the collection's formal assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; it is compared with ATG Definition 5.1 and Lemma 5.2 and OAI26RHE Theorem 3.43, with Strassen's duality (AsymptoticSpectra §1.2) as the classical analogue of 1.6.

Scope: in scope by a maintainers' decision — decision 1, on the OpenAI mathematics collection being in scope although unrefereed, covers all three sources (OAI26RHE, OAI26lib, ATG), which are that collection at one commit; the refereed-publication test is not met by any of them; the legal-access test is met (authors' public repository, Apache-2.0 as recorded in the manifest).

## For the human reviewers

- The served results (zeros of elliptic L-functions on the central line, rank equals order of vanishing, finiteness of Sha) rest on a machine-written, unrefereed collection; the Summary says "reached in a source collection's formal assemblies" and claims no more.
- Three Lean definitions (`IsCloseToMultiple`, `IsApproximatedBy`, `ModularLE`) have the statement shape and binder order of `Error`, `Approx`, `Comparison` in the library's Comparison.lean; names differ; licence recorded as Apache-2.0.
- The pull-request author is not the sources' author; all three sources are one organisation's collection, so there is no independent confirmation.
- The package adds three units to CATZeroSpaces (§5.3, §6.4, §6.5), general metric geometry that I re-derived and found correct; §6.4 adds ContinuumRandomTrees as a supplier there.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6574443e96327cd30000e13632c8d4301bc9a746", "job": "RT-ArithmeticTensorProductFormulaPartX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
