# Review of DefectOfValuedFields (pull request #9143 at dc779b7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `689413f`. The change adds one supplier section at the end of Layer 4, §4.3 (Krasner's lemma in closed-subfield form). Its statement, its Newton-iteration route, its comparison paragraph and its three Checks were computed on `ℚ_7`, `ℂ`, the trivial absolute value and the degree-one case, and all of them hold. The use that ResolutionInPositiveCharacteristicPartVII 6.3(iii) makes of it is covered. Accepted with no findings and no small corrections. There are three format notes: one suggests a Check showing that the hedge "when there is one" (about a height-one coarsening) is needed, and two are carried from the previous review and concern untouched text. Nothing is left for a human to decide.

## N01 — The hedge "when there is one" in §4.3 could carry a Check that shows it is needed

The second paragraph of §4.3 (line 846) applies the statement to higher height only through a height-one coarsening, "when there is one". A Check could show that the hedge is needed.

Take `F = ℚ(√2)(t₁, t₂, …)` with the monomial valuation `v(tₙ) = eₙ`, trivial on `ℚ(√2)`. The value group is `⊕ ℤeₙ`, ordered so that `e₁ ≪ e₂ ≪ …`. Its proper convex subgroups `⊕_{i≤n} ℤeᵢ` have no largest member, so there is no height-one coarsening. Take `B = ℚ` and `x = √2`, and let `Sₙ` be the closure of `ℚ(√2 + tₙ)`. Then `v((√2 + tₙ) − √2) = eₙ`, and these values are cofinal. But every nonzero `r − √2` with `r ∈ ℚ(√2 + tₙ) ⊆ ℚ(√2)(tₙ)` has value in `ℤeₙ`, which lies below `eₙ₊₁`. So `√2 ∉ Sₙ`, and no neighbourhood of `x` works.

## N02 — Untouched text: the Checks moved into §5.6 keep references written for their old place

Under "Checks for §3.3." (line 1096), "the second assertion of the second bullet" can be read as a bullet of §5.6. "§5.6, Checks" (lines 1099 and 1108) points at the section these Checks now stand in. "Of §3.3's second bullet" and "the second Check of this section" would be unambiguous. This is for a separate pull request.

## N03 — Untouched text: both Checks of §1.5 have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

In the Checks of §1.5 (lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and composing with a trivial `V̄` also gives `d̄ = 1`. The following Check separates the product formula from `d = d′`. Let `k = 𝔽_p(t, sᵖ)ʰ` with the `t`-adic valuation, `K = k((π))` with the composite valuation, and `L = K(s)`. Then `e′ = 1`, `f′ = p`, `d′ = 1`, while `ē = f̄ = 1` and `d̄ = p`, so `d = p = 1·p`. This is for a separate pull request.

## Previous findings

The previous review of this folder (at `7f3a1a6`) had no findings and no small corrections. Its two format notes:

- N01, not repaired: lines 1096, 1099 and 1108 still read "the second assertion of the second bullet" and "§5.6, Checks". This change does not touch them, so the note is written again as N02.
- N02, not repaired: the Checks of §1.5 (lines 384–386) are unchanged. The note is written again as N03.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.3, ultrametric | `F = ℚ_7`, `B = ℚ`, `x = √2`, `y = 3` | one `ε` for every closed `S` containing `ℚ` and `y` | `b = X/4`, `c = −1/2`, `N(w) = 3w/2 − w³/4`, `Q(h) = −3x/4 − h/4`, `K = 2`, `ε = 1/6`; `‖3 − √2‖₇ ≤ 1/7 < 1/6` | holds | none |
| §4.3, archimedean (third Check) | `F = ℂ`, `B = ℚ`, `x = i` | for `ε ≤ 1` only `S = ℂ` qualifies | `N(w) = 3w/2 + w³/2`, `N′(i) = 0`, `K = 2`, `ε = 1/6`; closed subfields `ℝ`, `ℂ` (`Complex.subfield_eq_of_closed`); `|y − i| ≥ 1` | holds | none |
| §4.3, degree one | `x` in the image of `B` | statement | `P = X − x`, `b = 1`, `c = 0`, `N ≡ x`, `Q = 0`, `K = 0`, `ε = 1/2`; `x ∈ S` | holds | none |
| §4.3 route, constants | any `K ≥ 0`, any characteristic | `ε = 1/(2K+2) ≤ 1`, `Kε < 1/2`, halving | `ε ≤ 1/2`; `K/(2K+2) < 1/2`; `N′(x) = 1 − b(x)P′(x) = c(x)P(x) = 0`; `‖N(w) − x‖ ≤ Kε‖w − x‖` | holds | none |
| §4.3 first Check | `ℚ ⊂ ℚ_7`, `x = √2` | `ℚ` is not closed; its closure `ℚ_7` contains `x` | `9 ≡ 2 mod 7`, so `√2 ∈ ℤ_7` by Hensel; `ℚ` is dense and `√2 ∉ ℚ` | holds | none |
| §4.3 second Check | trivial absolute value | `‖y − x‖ < ε ≤ 1` forces `y = x` | norms lie in `{0, 1}`; the route gives `ε ≤ 1/2` | holds | none |
| §4.3 coarsening sentence | `ℚ((t))` with the composite valuation; `ℚ(√2)(t₁, t₂, …)`, `e₁ ≪ e₂ ≪ …` | applies through a height-one coarsening, "when there is one" | `t`-adic coarsening gives the same topology; with no coarsening, the closure of `ℚ(√2 + tₙ)` misses `√2` | holds; the hedge is needed | Check offered (N01) |
| §4.3 comparison with §4.1 | ultrametric `F`, closed `S` | follows from Krasner over the closure `S̄ ⊆ F̂` | `S̄` is complete of height ≤ 1, hence henselian; `S̄ ∩ F = S`; `ε = min ‖x − x′‖` over roots `x′ ≠ x` of `P` is uniform in `S` | holds | none |
| §4.3 sentence on Mathlib | `IsKrasner.of_completeSpace` | asks for a complete, nontrivially normed, ultrametric base; bounds by the other conjugates | variables `NontriviallyNormedField K`, `CompleteSpace K`, `IsUltrametricDist K`, `NormedAlgebra K L`, `Algebra.IsAlgebraic K L`; hypothesis `‖x − y‖ < ‖x − x′‖` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartVII 6.3(iii) | DefectOfValuedFields §4.3 | yes, at this head, lines 830–865 | yes: its complete ultrametric `F` is a normed field, and `ε` does not depend on `S` (which depends on `λ`) | the consumer's citation; §4.3 itself cites no other roadmap |

Downstream use: ResolutionInPositiveCharacteristicPartVII 6.3(iii), the step `α ∈ S`, 5 clauses. Complete ultrametric `F` → §4.3's normed field. `B = k(x)` with its map to `F` → §4.3's `B`. `α` separable over `k(x)` → clause (f) of *p-bases of rings* and Mathlib `Field.exists_primitive_element`. `S` closed and containing `k(x)` → the closure of `C(y)`. A point within `ε` of `α`, with `λ` chosen after `ε` → §4.3's single `ε` for every `S`.

- The change: 37 inserted lines, `README.md` only. The merge base and the head agree line for line outside lines 830–866. §4.3 sits at the end of Layer 4, before its Examples. It has no record line, no gap and no HTML comment, and no Lean declaration is added: no Layer 4 section has a signature in `Suggested.lean`. The id `4.3` leaves `4.2` to the unit "Relatively separably closed subfields of henselian fields" that ResolutionInPositiveCharacteristicPartVI's board package adds to this layer. The pull request lists that roadmap as merging first. Main has not changed the folder since the merge base.
- Lean: §4.3, written out as a Lean statement against the pin, elaborates exactly as the README states it (`NormedField F`, `Field B`, `Algebra B F`, `IsSeparable B x`, closed `Subfield F`). The Bézout data `b·P′ + c·P = 1` follow from `Polynomial.Separable` in two lines. `Suggested.lean` is unchanged and elaborates with 15 `sorry` warnings and no other message.
- Library declarations opened at the pin: `IsKrasner`, `IsKrasner.of_completeSpace_of_normal`, `IsKrasner.of_completeSpace` (Mathlib/Analysis/Normed/Field/Krasner.lean); `IsSeparable` (Mathlib/FieldTheory/Separable.lean); `NormedField`, `NontriviallyNormedField` (Mathlib/Analysis/Normed/Field/Basic.lean); `Complex.subfield_eq_of_closed` (Mathlib/Topology/Instances/Complex.lean). In Tau Ceti, `Analysis/Normed/Field/Dense.lean` and `IsAlgClosed.lean` hold no closed-subfield form. Searches of every roadmap on main and at the open heads found the closed-subfield form only here and in its consumer.
- Seeded sample: none of its targets falls in §4.3 or in a passage the change affects, and the README flags no locator as unverified. §4.3 cites no source, so no source locator was opened this round. The citation resolver's one lead, the name of §2.4's theorem, is declared in this roadmap's `Suggested.lean`.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 143 roadmaps, 718 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 689413f35e3f (CYCLE, UNRESOLVED and HELD block)`. No change lies outside the three roadmap folders the pull request names. The description's sentence on this folder ("new sections at the end of a layer … nothing else in those folders changes") holds.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (§4.1: Krasner's lemma over a henselian height-one base, in `IsKrasner` form), AxKochenErshov and GaloisCharacterizationOfPadicallyClosedFields on main, and ResolutionInPositiveCharacteristicPartVI's unit for this layer. None of them states the closed-subfield form, whose owner is §4.3. The other open pull request that changes this folder only touches metadata, and it merges cleanly.

Source independence: changed passages only. The four passages of §4.3 (statement, route, comparison paragraph, Checks) cite no source. They were compared with the one text they describe, the docstring of Mathlib's `Krasner.lean`: nothing is shared. Largest share: K10a, 75 of 328 source-key mentions. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 2 and 8 (defectless fields, generalized stability, inertial generation) and Layer 9 (henselian rationality) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009). Layers 5 and 7 are the classification of prime-degree defect extensions used for deeply ramified fields (Kuhlmann–Rzepka 2023). This rests on the README's summary and KR23's abstract.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.3 is a closed-subfield form of Krasner's lemma, which the README derives from §4.1.

## Filed text

Filed text: none found.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified, and no text of them is held. None is cited in the changed passage.
- The volume of K10b's journal publication was read only from the README; its arXiv header shows the Transactions template without a volume.
- The description's sentences on the other two roadmap folders were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
