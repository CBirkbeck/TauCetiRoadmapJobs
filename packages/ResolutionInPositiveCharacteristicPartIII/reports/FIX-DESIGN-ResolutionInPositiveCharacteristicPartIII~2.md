# FIX-DESIGN-ResolutionInPositiveCharacteristicPartIII~2

Repair of the design of ResolutionInPositiveCharacteristicPartIII against the review REV-DESIGN-ResolutionInPositiveCharacteristicPartIII (one blocking finding, six small corrections, four format notes). Files changed: `packages/ResolutionInPositiveCharacteristicPartIII/design/README.md`, `packages/ResolutionInPositiveCharacteristicPartIII/design/plan.json`, `packages/ResolutionInPositiveCharacteristicPartIII/sources.toml`.

## F01 (P2) — applied

ResolutionInPositiveCharacteristicPartV §2.1 is now cited for Cartier coefficients (old 2.1(a) deleted) and for the frames, orthogonality and adapted pairs that 2.2 defined. Its §2.2 is cited for tropical bound pairs, common-maximum formulas, the induction principle and the bound (old 1.5(d) and the induction bullet deleted). Kept here, each with a one-clause difference: PL functions, 1.5(a)–(c) and substitution (now 1.5(d)); orthogonality of any finite family and 2.1(a)–(b) (relabelled); denominators and 2.2(i)–(ii). The Needs lines, Dependencies, contracts, scope, consumers and plan follow.

The evidence and the one place where I did not follow the suggested repair:

- *Who owns it.* At its open head (#7897 at 7146d9a), ResolutionInPositiveCharacteristicPartV has §2.1, *Cartier frames*, and §2.2, *Common-maximum formulas*. Its Downstream consumers name this roadmap. Its §2.1 needs only DerivedDeRhamCohomology §0.23, Mathlib and Tau Ceti, and its §2.2 only Mathlib, so citing them creates no cycle. It is in the board's merge order on origin/main, at line 502, and this roadmap is not yet in it. So it is the earlier owner.
- *Orthogonality and 2.1(a) cannot be cited outright.* ResolutionInPositiveCharacteristicPartV defines orthogonality only for the p-basis of a frame, and its clause (c) is stated for frames. Here the notion and 2.1(a) are used for p-bases that need not lie in A, in 2.3(ii′), 2.4(iii), 3.3(ii) and 4.1(ii). So both stay here for any finite family or p-basis. Each says in one clause that, for a frame, it is the statement of ResolutionInPositiveCharacteristicPartV §2.1.
- *Denominators.* The same holds for denominators of an arbitrary finite p-basis, used in 2.2(i), 3.2(i) and 4.1(i). For 2.2(ii), the corresponding API bullet of ResolutionInPositiveCharacteristicPartV is about frames.
- *Frames over any subalgebra.* ResolutionInPositiveCharacteristicPartV fixes A with fraction field K and n finite. No clause of its definition uses the fraction field: its Lean `CartierFrame (A : Subalgebra k K) p` takes no `IsFractionRing`, and OAI26lib's `CartierFrame` (S/CartierFrame/Basic.lean, lines 29–36) takes none either. 5.2 is stated for any A, as OAI26lib's `exists_finite_adaptedPairs_of_orbitOn` is (S/CartierFrame/OrbitTransfer.lean, lines 391–398, with no `IsFractionRing`). So 2.2 reads the cited frames for every k-subalgebra, says so, and leaves 5.2 as filed rather than adding a hypothesis.
- *Infinite transcendence degree.* There is no frame when trdeg(K/k) is infinite: ResolutionInPositiveCharacteristicPartV's `card_eq : (r : Cardinal) = Algebra.trdeg k K` admits none, whereas OAI26lib reads n as 0. 2.2 says this.
- *p-bases of rings.* The filed §5(a) defines p-bases of a ring with p = 0, "as in Part II's addition to DDR §0.23". That text now lives in DerivedDeRhamCohomology §0.27 at the same head (*p-bases of local rings and regularity over a perfect field*, which defines p-bases of rings with p = 0 and their Cartier coefficients). 2.1 cites it there by layer and title, in prose. Nothing here uses rings.
- *The same construction elsewhere.* The C_e-stable subspace of 4.1(i) is stated by ResolutionInPositiveCharacteristicPartV §3.1(c), but only for the p-basis of a frame with a fixed denominator. 4.1(i) needs any finite p-basis y, not necessarily in A. So the route step now compares with that clause, and Scope says the filtration belongs to ResolutionInPositiveCharacteristicPartV.
- *Needs lines.* ResolutionInPositiveCharacteristicPartV §2.1 was added to the Needs lines of 2.1, 2.2, 2.3, 2.4, 4.1, 4.4, 5.2 and 5.4, and its §2.2 to those of 1.5, 3.4, 5.1, 5.3 and 5.4. The six Dependencies paragraphs were updated to match.
- *Consumers and gaps.* The Part V bullet left Downstream consumers. The plan drops the gap `cartier-frame-vocabulary`, and `log-valuation-vocabulary` loses its tropical half. ResolutionInPositiveCharacteristicPartV is now a supplier, with §§2.1, 2.2 and 3.1, the last compared only.
- *Clause references renumbered.* 2.1(b)→(a), cited in 4.1 route (ii). 2.1(c)→(b), cited in 2.3 route step 3. 1.5(e)→(d), cited in 5.3 route (c). No other roadmap cites these clause labels.

## Small corrections and format notes

All were applied.

- **C01.** 1.4 (text and *Needs:*) and *From Mathlib* now name `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball`. I checked both at the pin: Mathlib/Algebra/Order/Module/Archimedean.lean, lines 65–75, as abbrevs `ball K c` and `closedBall K c` for `c : FiniteArchimedeanClass M`. `ArchimedeanClass.closedBall` and `ArchimedeanClass.ball` do not exist. The plan's 1.4 prerequisites were updated too.
- **C02.** The 1.2 API bullet now reads "sym(x) = sym(y), for x, y with v(x) ≠ −∞ and v(y) ≠ −∞, exactly when v(x − y) < v(x)". The plan API was changed to match.
- **C03.** The labels of the route of clause (b) in the planned DefectOfValuedFields section are exchanged. The construction from §8.1 is now "⇐" and the count from a basis is "⇒".
- **C04.** The planned LocalFieldsRamificationPartII section is now stated in that roadmap's convention: Mathlib `Valuation`, values in a linearly ordered commutative group with zero Γ₀, written multiplicatively as in its Conventions.
  - gr_v B is graded by Γ₀^×, and (a) holds for any valuation of a commutative ring. The k-algebra structure needs v trivial on k (`Valuation.IsTrivialOn`, checked at Mathlib/RingTheory/Valuation/Basic.lean:691).
  - k enters from (b) on.
  - φ in (d) is a monotone homomorphism of groups with zero (`Valuation.map`, Basic.lean:255).
  - (e) is rewritten multiplicatively: u_t = max u(a_j)·t^j, with residue field κ_u(X̄) at t = 1.
  - The Checks were rewritten in that convention and recomputed (table below). 1.2 reads the section "in the log convention through the carrier of the Conventions", which has the same order.
  - The plan's gap detail was updated.
- **C05.**
  - *LocalFieldsRamificationPartII.* The open revision #8690 adds a 5.7 to Layer 5, and the overlaps report already flagged this design's prose "LocalFieldsRamificationPartII §5.7" as depending on #8690. Every prose citation of that id was therefore replaced by the layer-and-title form: Conventions, 1.2 text and route, 4.1 route, Scope, and the contract heading, now "a new section at the end of Layer 5 … with the next free id there". The plan's supplier entry and gap detail say the same.
  - *DerivedDeRhamCohomology.* §0.28 is kept. This roadmap now depends on ResolutionInPositiveCharacteristicPartV, whose pull request adds §0.27 there, so §0.28 is the id that follows. The package assigns the final id.
- **C06.** The `sources.toml` version note now says that the files under the locator were read at commit 25d68c0, Simultaneous/Extension.lean and Simultaneous/CartierFrame/Jacobian.lean among them. I fetched both through the sources service, into a scratch copy of the manifest so the real entry was not overwritten. They contain `ExtensionData` (line 53), `Refines` (74), `exists_refinement` (286), `refinement_step` (163), `logVolumeChange` (239), `LogVolumeBound` (256), `logVolumeBound_of_jacobianDet` (284), `LogVolumeBound.cartierTerm_le` (341) and `logVolumeBound_zero_iff` (347). The `cited_for` line no longer names LocalFieldsRamificationPartII 5.7.
- **N01.**
  - "*Status (as filed):*" → "*Status:*" (19 places).
  - "Each section carries the status its filing gave." → "Each section carries a status."
  - The "*(as filed)*" labels were removed from 1.3(b), 2.2(i) and 2.3(ii); 2.3 still says that (ii) follows from (ii′).
  - "Its filing states special cases" → "It states special cases".
  - The four "added below" → "a section this roadmap adds (Exact supplier contracts, below)", or the layer form.
- **N02.** 1.1(b) now says that `ValuationSubring.valuation` takes values in `ValuationSubring.ValueGroup`, a linearly ordered commutative group with zero, and that Γ is its group of units, read additively. Checked at Mathlib/RingTheory/Valuation/ValuationSubring.lean:159–165.
- **N03.** In the 3.6(i) route, X_l ↦ t_l became X_l ↦ t_{l−1}. This is consistent with step 2, where X_{i+1} ↦ t_i.
- **N04.** In 5.3(c) the enlarged letter set ι′ ⊇ ι became ι⁺ ⊇ ι, in both of its uses. ι′ keeps its 5.1(ii) meaning, the new letters.

## Checks

Dependency check (`gate --candidate … --order merge-order/ORDER.txt`):

```
candidate: ResolutionInPositiveCharacteristicPartIII is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier ResolutionInPositiveCharacteristicPartV of ResolutionInPositiveCharacteristicPartIII is not in the merge order; it must be inserted before ResolutionInPositiveCharacteristicPartIII
depcheck: 133 roadmaps, 633 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The `note:` is about the merge-order copy the brief gives, which lacks ResolutionInPositiveCharacteristicPartV. The board's `merge-order/ORDER.txt` on origin/main has it at line 502. With that file as `--order` (a scratch copy), the same check gives:

```
candidate: ResolutionInPositiveCharacteristicPartIII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristicPartV (the intake inserts it when its design is accepted)
depcheck: 133 roadmaps, 641 edges, 0 problem(s)
```

Section check (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against 4e820dd9ce8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (`roadmaps resolve`, a lead only): it finds nowhere only DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5. Both are planned additions. ResolutionInPositiveCharacteristicPartV §§2.1, 2.2 and 3.1 resolve at #7897.

There is no `Suggested.lean` at the design stage, so there was nothing to elaborate.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(b) carrier (N02) | O = k[t]_(t) ⊂ k(t); O = K | ValueGroup units ≅ ℤ, val(t) < 1 so log value < 0 and O_v = {v ≤ 0} = O; O = K: units trivial, v = 0 on K^× | true | wording |
| 1.2 API on symbols (C02) | −ord_t on k(t): (t, t + t²), (t, 2t) at p ≠ 2 and at p = 2; trivial-at-0 valuation on k[t] at (t, t²) | v(t − t − t²) = −2 < −1, equal symbols; v(−t) = −1, not < −1, and sym(2t) = 2τ ≠ τ; p = 2: v(2t) = −∞, excluded; (t, t²): v = −∞ on both, excluded | true with the hypothesis | C02 |
| 1.4 balls (C01) | R = ε: 3ε + ε², 1, ε², 3ε; R = 0 | closedBall: mk ε ≤ mk(3ε + ε²) holds, mk ε ≤ mk 1 fails; ball: mk ε < mk ε² holds, mk ε < mk 3ε fails; R = 0: no finite class, and O(0) = o(0) = {0} by definition | true | C01 |
| 1.5 with the cited TB | 𝕍 as an ordered ℚ-space; one entry (0, 1) on s = X = {pt}; PL generators | (−0, −1) would give 0 > −1, against the bound of the cited clause (b); (q, q), (0, 0), sums, max, r < 0 through the negation of (\|r\|f, \|r\|f), agreement on s through weakening both ways; min(f, h) = −max(−f, −h) | true | F01 |
| 2.1(a) (old (b)) | x = (t), v = −ord_t, f = t + t^p; g = −ord_{t−1}, f = 1 − t | C_0(f) = t, C_1(f) = 1; v(t^p) = −p ≤ −1 = v(f), v(t) = −1 ≤ −1; max(−p, −1) = −1 = v(f); g(C_0(f)^p) = 0 > −1 = g(f), not orthogonal | true | relabelled, F01 |
| 2.1 orthogonality of families vs frames | frame ((t), 1) of k[t]; y = (t + t^p) not in a frame | the condition on the frame's tuple is that of ResolutionInPositiveCharacteristicPartV §2.1, word for word; for (t + t^p): J = 1, λ = 0 (2.4 Check), orthogonal for −ord_t | consistent | F01 |
| 2.2 frames read for any A | k[t², t³], p = 3, frame ((t²), t²); A = k[t] in K = k(t)(u), u separable of degree 2, p odd; n = 0 | t²·C_e(t^m) = t^{j+2} with j ≥ 0 for every m ≥ 2 (m = 3j + 2e); (t) is a p-basis of K, C_e of polynomials are polynomials, so d = 1 works and ((t), 1) is a frame by the same clauses (Frac A ≠ K); (∅, 1) | consistent; no fraction field used | F01 |
| 2.2(ii) | x not in A: x = (t⁻¹) for A = k[t], p = 3 | relative to t⁻¹, C_e(t^m) = t^{−j} with −m = 3j + e, so −j = ⌈m/3⌉ ≥ 0 (C_2(t) = t, C_0(t³) = t); d = 1 is a denominator, and so is a·1 for every a ∈ A | true | none |
| 5.2 without fraction field | OAI26lib exists_finite_adaptedPairs_of_orbitOn | no `IsFractionRing` among its hypotheses (OrbitTransfer.lean, lines 391–398) | as filed | none |
| 5.2 at trdeg = ∞ with the cited frames | K the perfect closure of k(t_1, t_2, …) | no frame exists, so s ≠ ∅ violates the hypothesis and s = ∅ makes the conclusion hold with Z = ∅ | vacuous, true | noted in 2.2 |
| LocalFieldsRamificationPartII section (a) for any ring (C04) | ℤ with \|·\|_p; k[t]/(t²) with v(a + bt) = 1 for a ≠ 0, 0 for a = 0 | gr ≅ 𝔽_p[τ], degrees p^{−n}, a domain; v(t·t) = v(0) = 0 = v(t)v(t); gr = degree 1 = B/(t) = k, a domain | true | C04 |
| same section (e), multiplicative (C04) | u trivial on K, t = 1; u trivial, t < 1 in ℤᵐ⁰ | u_1 ≡ 1 on nonzero polynomials, trivial, residue field K(X̄); u_t(Σ a_j X^j) = t^{min j}, value group t^ℤ | true | C04 |
| same section, Checks recomputed | t-adic v on k(t); f(φ, t) valuation; lexicographic and its coarsening | 1 = 1 + 0; trdeg gr = 1 < 2; 2 = 2 + 0 and 2 = 1 + 1 | true | C04 |
| DefectOfValuedFields section (b), labels (C03) | ⇐ from §8.1: e·f = p^ρ·p^τ = p^n; ⇒: p^n = e·f ≤ p^{rr + trdeg} ≤ p^n | equalities hold | true | C03 |
| 3.6(i) route index (N03) | r = 1, t_0; r = 2 | P_1 = F[X_1], X_1 ↦ t_0, step i = 0 with t = t_0; P_2: X_2 ↦ t_1 = t_i at i = 1 | consistent | N03 |
| 4.1(i) comparison | ResolutionInPositiveCharacteristicPartV §3.1(c), with frame (x, d) and d²·s ⊆ A | M ⊆ K arbitrary needs d²·M ⊆ A, a fixed d does not give it, and y need not lie in A | comparison only | F01 |

## Filed text

| Filed section | Where in the roadmap | Status in this repair |
|---|---|---|
| Owned elsewhere: Part II's addition to DDR §0.23, clause (a) (p-bases of rings) | 2.1, prose | cited: DerivedDeRhamCohomology Layer 0, the section on p-bases of local rings (§0.27 at the head that adds it), where the board placed that text |
| Owned elsewhere: Part II's addition to LFR-II §5.3, clauses (a)–(c) | planned addition at the end of LocalFieldsRamificationPartII Layer 5 | reworded (C04): stated for any valuation in the supplier's multiplicative convention; cited by layer and title (C05) |
| Owned elsewhere: Part II's addition to DVF §2.5 | planned DefectOfValuedFields §8.5 | reworded: route labels exchanged (C03) |
| §1 (log valuations, graded ring) | 1.1(b), 1.2 API | reworded: carrier of `ValuationSubring.valuation` (N02); symbol bullet restricted to v ≠ −∞ (C02) |
| §2 (scales) | 1.4 | same; Mathlib names corrected (C01) |
| §3 (PL and common-maximum formulas) | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2 for the joint bounds TB, common maxima, the induction and the bound (the filed "joint bounds" and "common maximum" are that roadmap's tropical bound pairs and common-maximum formulas, with values in any linearly ordered ℚ-vector space, of which 𝕍 is one). PL functions, the transfer clause, PL in values, PL ⇒ common maxima, closure under minima and substitution: same. Closure under sums, maxima and rational multiples: cited there |
| §5(a) (p-bases, Cartier coefficients, orthogonal p-monomials) | 2.1 | cited: ResolutionInPositiveCharacteristicPartV §2.1 for Cartier coefficients of p-bases of fields. Orthogonal p-monomials of families and "for a p-basis this says v(C_e(f)^p x^e) ≤ v(f)": same, stated here because the cited text has them for frames only |
| §5(b) (denominators, frames, orthogonal, adapted) | 2.2 | denominators: same. Frames, orthogonality, adapted pairs: cited: ResolutionInPositiveCharacteristicPartV §2.1, read for every k-subalgebra. The filed parenthesis on the Lean's reading of n as 0 is mentioned, and frames do not exist at infinite trdeg |
| §5 Statement (i), (ii) | 2.2(i), 2.3(ii) | same ("(as filed)" labels removed, N01) |
| §8 (words, orbits) | 3.4 | same; *Needs:* gains ResolutionInPositiveCharacteristicPartV §2.2 |
| §10 (chains) | 3.6 | same; route index corrected (N03) |
| §11 (capped motions) | 4.1 | same; *Needs:* gains ResolutionInPositiveCharacteristicPartV §2.1; route compares the stable subspace with ResolutionInPositiveCharacteristicPartV §3.1(c) |
| §14 (finite orthogonality test) | 4.4 | same; *Needs:* gains ResolutionInPositiveCharacteristicPartV §2.1 |
| §15 (uniform cutoff, adjusted costs) | 5.1 | same; *Needs:* gains ResolutionInPositiveCharacteristicPartV §2.2 |
| §16 (frames carried back) | 5.2 | same (stated for any A, as filed); *Needs:* gains ResolutionInPositiveCharacteristicPartV §2.1 |
| §18 (extension data, refinement) | 5.3, 5.4 | same; ι′ in 5.3(c) renamed ι⁺ (N04); *Needs:* gain ResolutionInPositiveCharacteristicPartV §2.2 (5.3) and §§2.1 and 2.2 (5.4) |

## Beyond the filed text

- ResolutionInPositiveCharacteristicPartV is added as a supplier (§§2.1 and 2.2, and §3.1(c) compared only), with its contract under `## Exact supplier contracts`. The filed text names its §2 only as owning the expansion lemmas.
- 2.2 says that frames are read for every k-subalgebra and that there are none at infinite transcendence degree.
- 4.1(i) compares its stable subspace with ResolutionInPositiveCharacteristicPartV §3.1(c).
- The planned LocalFieldsRamificationPartII section is stated for any valuation of a commutative ring (C04). This is more general than the filed clauses (a)–(c), which assume a valuation trivial on k.

## Notes for the maintainer

- *Ownership against open work.* I checked it against the open pull requests the brief lists, by reading ResolutionInPositiveCharacteristicPartV and DerivedDeRhamCohomology at #7897. The objects this design now cites have one owner, ResolutionInPositiveCharacteristicPartV. Its Downstream consumers entry for this roadmap names its §§2.1 and 2.2, which are now cited, and its 3.1(c), which is compared here, not cited.
- *Merge order.* This roadmap now depends on ResolutionInPositiveCharacteristicPartV, an open pull request that adds a new roadmap folder. The intake should place this roadmap after it, as the depcheck run with the board's origin/main merge order does.
- *Possible link between two DerivedDeRhamCohomology sections.* The planned §0.28(b) (unique Hasse–Schmidt lifts with prescribed values on a p-basis) and §0.27(a) of ResolutionInPositiveCharacteristicPartV (formal smoothness of a ring with a p-basis) share the square-zero lifting argument. §0.28(b) adds uniqueness, prescribed values and the passage to the limit. The package may cite §0.27(a) in its route; I changed nothing here.
- *Slip not fixed.* 5.1(ii) says "with four properties" but lists three. The finding did not ask for this, and I left it.
- *Names other roadmaps cite.* None of this roadmap's ids changed. Only clause labels inside 1.5 and 2.1 moved, and no roadmap cites them.
- No untrusted text contained instructions.
