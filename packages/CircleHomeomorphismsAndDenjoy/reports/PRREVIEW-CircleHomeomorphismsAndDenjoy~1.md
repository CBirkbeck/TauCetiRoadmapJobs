# Review of CircleHomeomorphismsAndDenjoy (pull request #3338 at a9802f8)

**Verdict:** accepted

**Summary.** Accepted: every one of the eleven targets was recomputed at its degenerate cases and read against Navas at its locator, and no statement, Check or route step was found false; the file elaborates with `sorry` as the only warning and no theorem closes under a one-tactic probe. There are three small corrections (the Lean form of 1.3 states uniqueness only among minimal sets that already satisfy the dichotomy; the route of 2.1 re-proves a result that the scope section assigns to ClassicalErgodicTheory 5.1; a deferral points at library files that are not at the pin instead of its owner on main) and two format notes, none blocking. One ordering question about the open RotationDiscrepancy roadmap is left to the human reviewers.

## C01 — The Lean statement of 1.3 asserts uniqueness only among minimal sets that satisfy the dichotomy

The README target 1.3 says that `g` has exactly one minimal set and that this set is the circle or a perfect set with empty interior. In `TauCetiRoadmap/CircleHomeomorphismsAndDenjoy/Suggested.lean`, `existsUnique_isMinimalSet_of_irrational` (lines 78–82) reads `∃! M, IsMinimalSet g M ∧ (M = univ ∨ (interior M = ∅ ∧ Perfect M))`. Unfolding `∃!`, the uniqueness clause is "every `M'` that is minimal and satisfies the dichotomy equals `M`"; a second minimal set that fails the dichotomy is not excluded by this statement, so on its own it is weaker than the prose and than its docstring. Nothing is lost in the file as a whole, because `omegaLimit_eq_of_isMinimalSet` (lines 86–90) forces any two minimal sets to coincide, which is why this is not a finding.

The smallest change is to separate the two clauses: `(∃! M, IsMinimalSet g M) ∧ ∀ M, IsMinimalSet g M → (M = univ ∨ (interior M = ∅ ∧ Perfect M))`.

## C02 — The route of 2.1 re-proves the unique ergodicity of the irrational rotation, which the scope section says is taken from ClassicalErgodicTheory 5.1

The scope section (README line 461–463) says that ClassicalErgodicTheory 5.1 owns the unique ergodicity of rotations of compact abelian groups, "of which the irrational rotation is the special case used in 2.1". The route of 2.1 (lines 238–243) does not use it: it proves that `H_* ν'` is Haar measure from Fourier coefficients, `span_fourier_closure_eq_top` and `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure`; the `*Needs:*` line of 2.1 (lines 260–261) lists those Mathlib lemmas and not ClassicalErgodicTheory, and the Layer 2 dependencies (line 310) cite 5.1 for the definition only. ClassicalErgodicTheory 5.1 on main does state the result ("a rotation of a compact metrizable abelian group with dense powers is uniquely ergodic", with the irrational rotation of `UnitAddCircle` as its Check). An implementer reading the scope expects an import and finds a second proof.

Either make the route cite ClassicalErgodicTheory 5.1 for "`H_* ν'` is Haar measure" and add it to the `*Needs:*` line of 2.1 and to the supplier contracts, or change the scope sentence to say that 2.1 proves the circle case directly and does not consume it.

## C03 — The deferral of the strict increase of `t ↦ τ f_t` points at library files that are not at the pin, while its owner is on main

The "Not treated" paragraph (README lines 473–474) and the *Prior formalization* paragraph (lines 483–486) send the reader to `TauCeti/Dynamics/Circle/RotationNumber/Comparison.lean` for the strict comparison of translation numbers at irrational values. The pinned Tau Ceti has no `Dynamics/Circle` directory (its `Dynamics` folder holds `BirkhoffSum`, `CatMap.lean`, `Ergodic`, `Flow`), so the pointer cannot be followed at the pin. The statement has an owner on main: MathematicalBilliards §5.4, API bullet "Strict comparison of circle lifts at irrational values" (README line 384 of that roadmap), with the same hypotheses (continuous lifts, `g₁ < g₂` pointwise, one translation number irrational).

Name MathematicalBilliards §5.4 as the owner in the "Not treated" sentence; the library pointer can stay as supplementary information.

## N01 — The *Prior formalization* paragraph is dated

Lines 481–500 give commit hashes, "past the version pinned for roadmaps" and "once they reach the pinned version", and four declaration names in code font (the two `translationNumber_lt_of_forall_lt_of_irrational_*`, `iterate_eq_add_of_measurePreserving`, the two `uniquelyErgodic_*_of_denseRange_*`) that exist in neither pinned library, so a reader cannot tell them from declarations available to the roadmap. Saying "in the Tau Ceti repository, not at the pin" once, without the temporal phrases, would keep the information and stay true after the pin moves.

## N02 — Layer 2 has two titles

The README heading is "Layer 2: the invariant measure and the Denjoy–Koksma inequality"; the section comment in `Suggested.lean` (line 103) is "Layer 2: Invariant measures".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `circleMapOfLift`, `translateComp` | `f = id`, translation by `t` | Mathlib `translate_apply`: `translate (ofAdd x) y = x + y` (`rfl`), so `translateComp f t x = t + f x`; periodicity proof uses `map_add_one` | agrees with Conventions | none |
| `IsMinimalSet` | `g = id` on circle; rotation by `1/2`; wrong model "invariant closed" | `id`: minimal sets are singletons; rotation `1/2`: `{x, x+1/2}`; whole circle fails last clause for both | determines the object | none |
| `invariantProbabilities` | body against ClassicalErgodicTheory `Suggested.lean` line 553 | identical: `{ν | MeasurePreserving T ν ν}` on `ProbabilityMeasure X`; absent from pinned Tau Ceti | verbatim copy, no library duplicate | none |
| 1.1 semiconjugacy | `f` = translation by irrational `α`; `f = id` (`α = 0`) | translation: `h − id` has periods `α`, `1`, constant. `id`: `h = x` and `x + sin(2πx)/(4π)` (derivative `≥ 1/2`) differ by non-constant | true; irrationality needed | none |
| 1.1 uniqueness without continuity | range of `h` on orbit | `h(fⁿx₀ + m) = h(x₀) + nα + m`, dense; monotone + dense range gives continuity (`Monotone.continuous_of_denseRange`, line 254) | route sound | none |
| 1.2 criterion, both directions | rotation; map with plateau `[a, b]` | `b − a < 1`; `fⁿ(y) ∈ I + m` forces `nα = m`; forward orbit of `f(y)` misses open image of `I` | iff holds for forward orbits | none |
| 1.3 minimal set | irrational rotation; `x + sin(2πx)/(4π)` | rotation: `M` = circle. Rational example: fixed points `0`, `1/2` give two minimal sets | true; Lean form weaker than prose | C01 |
| 1.4 ω-limit | rotation by `1/2` | `ω(x) = {x, x + 1/2}`, depends on `x`; irrational case: `M ⊆ ω(x)` and plateau interiors visited at most once | true | none |
| 1.5 rational case | `p/q = 0/1` (`Coprime 0 1` true); `0/3` (`Coprime 0 3` false); `2/4` on rotation by `1/2`; negative `p` | `x + sin(2πx)/(4π)`: `ω = {1/2}` off `0`, `{0}` at `0`. Rotation `1/2` as `2/4`: 2 points, not 4, excluded by coprimality | true | none |
| 2.1 unique ergodicity and support | rotation by `1/3`; irrational rotation | `1/3`: orbit measures invariant, not unique. Irrational: Haar, support circle. Atoms impossible (infinite orbit, equal masses) | true | C02 (route) |
| 2.2 Denjoy–Koksma | `q = 1`; non-coprime `p = 0, q = 3, α = √2/100`; `√2` and golden ratio, `q < 60` | `q = 1`: oscillation bound. Non-coprime: `3 − 9√2/100 ≈ 2.873 > 2`. Recount: 10 admissible pairs each, one point per cell, 0 failures | true; coprimality needed | none |
| 2.2 variation convention | `Icc 0 1` against `Icc c (c+1)` | `Var[c,1] + Var[1,c+1] = Var[c,1] + Var[0,c] = Var[0,1]`; indicator of `[0, 3ε)`: 2 | consistent with Check | none |
| 3.1 mode locking | `f = id`; Arnold `0 < K ≤ 1` with `0/1`; non-reduced `2/4` on `id` | `id`: level set `{p/q}`, `(f_a)^q = x + p`. Arnold: `[−K/2π, K/2π]`, `f_a − id = (K/2π)(sin − 1) ≢ 0`. `2/4`: `{1/2}`, `x + 2` | true without coprimality | none |
| 4.1 Denjoy inequality | translation; Arnold `K = 0.5`, `t = 0.3` (`α ≈ 0.29274`), admissible `q < 60` | translation: `0 ≤ 0`. Arnold: `V = 2 log 3 ≈ 2.197`, largest `|log (f^q)'| / V ≈ 0.315` | true | none |
| 4.2 Denjoy | wandering interval against 4.1 | `|f^q(I)| ≥ e^{−V}|I|` for unbounded `q`, while disjoint images force `|fⁿ(I)| → 0` | true | none |
| 4.3 counterexamples | `r = 0`; `r → 1`; `k`; summability | `HolderWith C 0`: bounded oscillation, true by periodicity. `ℓₙ` summable (integral test). `s log(1/s)^{1+ε} ≤ C s^r` for each `r < 1`; Lipschitz excluded by 4.2 | true; stronger than Theorem 3.1.2 as stated, supported by its proof | none |
| Padding probe | each of 11 theorems with `rfl`, `simp`, `infer_instance`, `decide` | 11 errors under each tactic | none closes | none |

- Source locators checked against the text: 14 in Navas2011 (Theorem 2.1.1 line 1130; Theorem 2.2.6 line 1481; Theorem 2.2.10 line 1565 and the paragraph at lines 1592–1596; Exercise 2.2.12 line 1637; Theorem 3.1.1 line 3087; (3.1) line 3094; Theorem 3.1.2 line 3101; Proposition 3.1.8 line 3302; Lemma 3.1.9 line 3316; (3.10) line 3354; Example 4.1.20 line 6474; Lemma 4.1.22 line 6496; proof of 3.1.2 line 6590; (4.12) line 6602); printed pages agree with the README.
- Library declarations opened at the pin: 26 in Mathlib (17 in `Dynamics/Circle/RotationNumber/TranslationNumber.lean`, among them lines 223, 481, 623, 643, 664, 695, 699, 704, 707, 765, 787, 807, 820, 867, and the TODO at lines 108–110; `Monotone.continuous_of_denseRange` line 254; `AddCircle.denseRange_zsmul_iff` line 68; `Real.exists_int_int_abs_mul_sub_le` line 94; `Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational` line 196; `mem_omegaLimit_iff_frequently` line 120; `Function.Periodic.lift` line 217; `Measure.support` line 59; `ext_of_forall_integral_eq_of_IsFiniteMeasure` line 270; `eVariationOn.Icc_add_Icc` line 404; `integral_deriv_eq_sub` line 1176). Pinned Tau Ceti: no `invariantProbabilities`, `UniquelyErgodic`, minimal-set predicate or `Dynamics/Circle`.
- Cross-roadmap citations resolved on main: ClassicalErgodicTheory 5.1 (README line 1455, `Suggested.lean` line 553), MathematicalBilliards §5.4 and §5.5 (lines 380, 400), Equidistribution §2.7 and ProbabilisticAndMetricNumberTheory `koksma` (Koksma's inequality).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else. The 15 elaborated signatures were compared with the README statements; no binder is lost (only `invariantProbabilities` uses section variables, both in its type).

Overlap check: read RotationDiscrepancy, PoincareBendixson (open), MathematicalBilliards, ClassicalErgodicTheory, IntegrableSystems (main); no shared target. RotationDiscrepancy owns the Denjoy–Koksma inequality for rotations by any real `α`; this roadmap owns the homeomorphism form at irrational `α` and states no rotation-case target (the two agree on irrational rotations). PoincareBendixson excludes Denjoy's theorem by name. MathematicalBilliards owns the strict comparison at irrational values (C03). ClassicalErgodicTheory owns `invariantProbabilities` and rotation unique ergodicity (C02).

Source independence: 9 passages compared with 1 source (routes of 1.1, 1.3, 2.1, 2.2, 4.1, 4.2, 4.3 and two docstrings), none shared beyond formulas the mathematics forces; largest share Navas2011, 12 of 12 locators; contents compared with Navas2011: independent (Layer 1 draws on §2.2.1 then §2.1.1, Layer 2 joins §2.2.2 with part of §3.1, Layer 3 has no counterpart, Layer 4 joins §3.1 with §4.1.4; the order is forced by the `*Needs:*` lines 1.1 → 1.2 → 1.3 → 2.1 → 2.2 → 4.1 → 4.2).

Research link: Layers 1, 2 and 4 are Poincaré's and Denjoy's (1932) theory as presented by Navas (2011, §2.2, §3.1); the Denjoy–Koksma and Denjoy inequalities are, per Navas p. 72, the basis for the regularity of linearization (Herman, Yoccoz), which the README's scope section names as not treated. Rests on the README and Navas2011.

## Not verifiable

- Denjoy (1932): cited "as cited by Navas"; no locator of it is used and the text was not sought.
- The claims about Tau Ceti files past the pin and about atlas-lean in the *Prior formalization* paragraph: neither is at the pins, so they were not checked.

## Source issues

- **Error** in Navas2011 at Proposition 3.1.8, printed p. 72: the source says the inequality holds for any `p/q` with `|θ − p/q| ≤ 1/q²`; it should require `p`, `q` coprime, as its Lemma 3.1.9 does (`θ = √2/100`, `p/q = 0/3` fails); affects a stated result.
- **Misprint** in Navas2011 at the proof of Theorem 3.1.2, printed p. 139: the source says the construction works for every natural `k`; it should be `k ≥ 2`, since the lengths divide by a power of `log k`; affects nothing.

## For the human reviewers

- Scope/order: open RotationDiscrepancy (its 2.1, `denjoyKoksma`) and this roadmap's 2.2 coincide on irrational rotations; neither cites the other and the merge order fixes no order between them. Whether the later one should cite the earlier is yours.
- Sources: all locators rest on one text, Navas (arXiv:math/0607481v3; University of Chicago Press 2011); Denjoy (1932) is cited through it and was not read.
- Reuse: `invariantProbabilities` is copied from ClassicalErgodicTheory's `Suggested.lean` (line 553), a project file; no other formalization was found to share names and statements with this file.
