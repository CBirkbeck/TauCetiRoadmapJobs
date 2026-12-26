# Review of DefectOfValuedFields (pull request #9143 at dc779b7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `689413f`. The change adds one supplier section at the end of Layer 4, §4.3 (Krasner's lemma in closed-subfield form), and nothing else in the folder. Its statement, its Newton-iteration route, its comparison with §4.1 and with Mathlib's `IsKrasner`, and its three Checks were recomputed and hold; the use ResolutionInPositiveCharacteristicPartVII 6.3 makes of it is covered. Accepted with no findings; one small correction (this section and the §4.2 that the open pull request of ResolutionInPositiveCharacteristicPartVI adds are inserted at the same place, and the description does not give the order for this folder) and two format notes on untouched text. Nothing is left for a human to decide.

## C01 — The new §4.3 and the §4.2 that pull request #9165 adds are inserted at the same place of Layer 4, and the description gives no order for this folder

Whichever of the two merges second will not apply cleanly, and a reader of the description cannot tell which one rebases. Pull request #9165 (ResolutionInPositiveCharacteristicPartVI) adds `### 4.2 Relatively separably closed subfields of henselian fields` directly after the Checks of §4.1 and before `### Examples`; this pull request adds `### 4.3` at the same lines (README line 830). The ids do not collide, only the text. The description lists ResolutionInPositiveCharacteristicPartVI among the suppliers that merge first, but as "(no pull request yet)", and its "Shared folders" paragraph names only `DerivedDeRhamCohomology`.

The smallest repair is in the description: name #9165 for ResolutionInPositiveCharacteristicPartVI and add `DefectOfValuedFields`: #9165 → this pull request to the shared folders. This pull request is then rebased on #9165, keeping §4.2 before §4.3; the README text of §4.3 needs no change.

## N01 — Untouched text: the Checks moved under "Checks for §3.3." in §5.6 point at their old place

At lines 1096–1099, "the second assertion of the second bullet" reads as a bullet of §5.6, and "§5.6, Checks" points at the section the Check stands in. "Of §3.3's second bullet" and "a later Check of this section" would be unambiguous. For a separate pull request.

## N02 — Untouched text: both Checks of §1.5 have residual defect `1`, so they do not separate `d = d′·d̄` from `d = d′`

At lines 383–386 the first Check has `d = d′ = d̄ = 1` and the second has `d̄ = 1`. A Check that separates them would be: `k₀` henselian with an immediate Artin–Schreier defect extension `k₀(ϑ)/k₀` of degree `p` (the one used in the Checks for §3.3, over the henselization), `K = k₀((π))` with the composite valuation, `L = K(ϑ)`. Then `e′ = 1`, `f′ = p`, `d′ = 1`, `ē = f̄ = 1`, `d̄ = p`, and `e = f = 1` with one prolongation, so `d = p = 1·p ≠ d′`. For a separate pull request.

## Previous findings

The previous review read this same head and had no findings and no small corrections. Of its three format notes, the two on untouched text (the references of the Checks under §5.6; the Checks of §1.5) are not repaired, the text being unchanged, and are written again as N01 and N02; its suggestion of a further Check for §4.3 is not repeated.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.3 statement, ultrametric | `F = ℚ_7`, `B = ℚ`, `x = √2`, `y = 3` | one `ε` for all closed `S ⊇ ℚ` containing a `y` within `ε` | `P = X² − 2`, `b = X/4`, `c = −1/2`, `N(w) = 3w/2 − w³/4`; `Q(h) = −3x/4 − h/4`, `K = 2`, `ε = 1/6`; `|3 − √2|₇ ≤ 1/7` | holds | none |
| §4.3 route, general | any normed field, any characteristic | `N(x+h) − x = h²Q(h)`; `ε = 1/(2K+2)`; halving | `N(x) = x`; `N′(x) = 1 − b(x)P′(x) = c(x)P(x) = 0`; `ε ≤ 1/2`, `Kε < 1/2`; `|h_{n+1}| ≤ K|h_n|² < |h_n|/2`; iterates in `S` since `N ∈ im(B)[X]` | holds | none |
| §4.3, degree one | `x ∈ im(B)` | statement | `P = X − x`, `b = 1`, `c = 0`, `N ≡ x`, `Q = 0`, `K = 0`, `ε = 1/2`; `x ∈ S` anyway | holds | none |
| §4.3 Check 1 (closedness) | `ℚ ⊂ ℚ_7`, `√2` | `ℚ` not closed, misses `x` | `3² = 9 ≡ 2 mod 7`, simple root, so `√2 ∈ ℤ_7`; `ℚ` dense, `√2 ∉ ℚ` | holds | none |
| §4.3 Check 2 (trivial) | trivial absolute value | `|y − x| < ε ≤ 1` forces `y = x` | norms in `{0, 1}`; route's `ε ≤ 1/2` | holds | none |
| §4.3 Check 3 (archimedean) | `F = ℂ`, `B = ℚ`, `x = i` | closed subfields `ℝ`, `ℂ`; only `ℂ` qualifies for `ε ≤ 1` | `Complex.subfield_eq_of_closed`; `|y − i| = √(y² + 1) ≥ 1` for real `y`; `N(w) = 3w/2 + w³/2`, `K = 2` | holds | none |
| §4.3 comparison with §4.1 | ultrametric `F`, closed `S`; trivial valuation | follows from Krasner over the closure `S̄` in `F̂` | `S̄` closed in complete `F̂`, height ≤ 1, henselian; `S̄ ∩ F = S`; minimal polynomial over `S̄` divides `P`; bound `min |x − x′|` over roots of `P` independent of `S` | holds | none |
| §4.3 coarsening sentence | `ℚ((t))`, composite of `t`-adic and `p`-adic | a height-one coarsening gives the same topology | topology is the `t`-adic one (as §4.1's first Check computes); same closed subfields | holds | none |
| §4.3 sentence on Mathlib | `IsKrasner`, `IsKrasner.of_completeSpace` | complete, nontrivially normed, ultrametric base; bound by other conjugates | variables `[NontriviallyNormedField K] [CompleteSpace K] [IsUltrametricDist K] [NormedAlgebra K L]`; hypothesis `‖x − y‖ < ‖x − x′‖` for conjugate roots `x′ ≠ x` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartVII 6.3 | DefectOfValuedFields §4.3 | yes, at this head (README line 830) | yes: `B = k(x)`, `α` separable over it, `S` the closed closure of `C(y)` containing `α + λz`; `ε` is chosen before `λ` and `S` | the consumer's citation; §4.3's own *Needs:* line cites Mathlib only |

Downstream use: ResolutionInPositiveCharacteristicPartVII 6.3(iii), step `α ∈ S`, 5 clauses: complete ultrametric `F` → §4.3's normed field; `k(x) → F` → §4.3's `B`; `α` separable algebraic over `k(x)` → the consumer's cited clause (f) with Mathlib `Field.exists_primitive_element`; `S` closed containing `k(x)` → closure of `C(y)`; a point of `S` within `ε` of `α`, `λ` chosen after `ε` → §4.3's one `ε` for every `S`.

- The change: 37 inserted lines of `README.md`, none removed; §4.3 stands after the last unit of Layer 4 and before its Examples, with a *Needs:* line, no record line, no gap wording, no HTML or hidden characters; no list line and no Lean declaration is added (`Suggested.lean` and `metadata.toml`, `core = true`, are unchanged; no Layer 4 section has a signature there).
- Lean: a probe of §4.3 (`[Field B] [NormedField F] [Algebra B F]`, `IsSeparable B x`, closed `Subfield F` containing `Set.range (algebraMap B F)`) elaborates as the README states it, and the Bézout data follow from `Polynomial.Separable` in two lines. `Suggested.lean` elaborates with 15 `sorry` warnings and no other message.
- Library declarations opened at the pin: `IsKrasner`, `IsKrasner.of_completeSpace_of_normal`, `IsKrasner.of_completeSpace` (Mathlib/Analysis/Normed/Field/Krasner.lean), `NormedField` with `norm_mul` (Mathlib/Analysis/Normed/Field/Basic.lean), `Complex.subfield_eq_of_closed` (Mathlib/Topology/Instances/Complex.lean). The Tau Ceti files mentioning Krasner hold no closed-subfield form.
- Duplication: the closed-subfield form is stated on main and at the open heads only here and, by citation, in its consumer; §4.1 and LocalFieldsRamificationPartII §4.1 state the conjugate-distance form over a henselian base; the §4.2 of #9165 states henselianity of a separably closed subfield and its closure, a different statement.
- Seeded sample: of its targets only §4.3 falls in the change; it cites no source, so no source locator was opened; the README flags none as unverified. The one unresolved-name lead (§2.4's theorem) is a declaration of this roadmap's `Suggested.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 148 roadmaps, 762 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 689413f35e3f (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of an existing unit changes. Nothing changes outside the three roadmap folders of the pull request; the description's sentence on this folder (a new section at the end of a layer, nothing else) holds.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (§4.1, Krasner over a henselian height-one base), LocalUniformization, AxKochenErshov and GaloisCharacterizationOfPadicallyClosedFields on main, and ResolutionInPositiveCharacteristicPartVI at its open head; nothing shared: the closed-subfield form is owned by §4.3 alone.

Source independence: changed passages only; the 4 passages of §4.3 (statement, route, comparison, Checks) cite no source and were compared with the 1 text they describe, the module docstring of Mathlib's Krasner file: none shared; largest share K10a, 75 of 328 source-key mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2, 8 and 9 (defectless fields, generalized stability, inertial generation, henselian rationality) are the valuation-theoretic input of local uniformization (Knaf–Kuhlmann 2005, 2009); Layers 5 and 7 are the classification of prime-degree Galois defect extensions for deeply ramified fields (Kuhlmann–Rzepka 2023). Rests on the README's summary and references.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.3 is a closed-subfield form of Krasner's lemma, which the README derives from §4.1.

## Filed text

Filed text: none found.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are held as uncertified; none is cited in the changed passage.
- The description's sentences on the other two roadmap folders of the pull request were not checked here; each has its own review.
- The venues on the `Scope:` line are carried from the previous review of this head and were not opened again.

## Source issues

- none

## For the human reviewers

- none
