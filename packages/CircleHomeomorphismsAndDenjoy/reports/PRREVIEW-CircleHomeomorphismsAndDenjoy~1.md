# Review of CircleHomeomorphismsAndDenjoy (pull request #3338 at a9802f8)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, missing a hypothesis or unsupported by its source. Every theorem was recomputed at its degenerate cases (identity, translations, rational rotation number, `q = 1`, `p = 0`, non-coprime `p/q`), every Navas locator was read at its place, and every cited Mathlib declaration was opened at the pin. There are five small corrections (one Lean statement whose uniqueness clause is narrower than the README's, three ownership sentences that name the wrong or no owner, one out-of-date sentence in the description) and four format notes, none blocking. Two points are left for the human reviewers: all source locators go into a single book, and the claims about developments outside the pins could not be checked.

## C01 — The Lean statement of 1.3 asserts uniqueness only among minimal sets that already satisfy the dichotomy

The README's 1.3 says the circle map has exactly one minimal set, and that this set is the circle or a perfect set with empty interior. In `Suggested.lean` (line 80) the statement is `∃! M, IsMinimalSet g M ∧ (M = univ ∨ (interior M = ∅ ∧ Perfect M))`, whose uniqueness half reads "any minimal set *that satisfies the dichotomy* equals `M`". Taken alone it does not exclude a second minimal set that is neither the circle nor perfect with empty interior, so a proof of it need not prove the README's uniqueness.

Nothing is lost in the file as a whole: 1.4 as stated gives `M = M'` for any two minimal sets in one line (the two-step `omegaLimit_eq_of_isMinimalSet f hτ hM 0` then its symmetric for `M'` compiles against the file). The smallest change that makes 1.3 say what the README says is `(∃! M, IsMinimalSet g M) ∧ ∀ M, IsMinimalSet g M → (M = univ ∨ (interior M = ∅ ∧ Perfect M))`.

## C02 — The scope section leaves the Denjoy–Koksma inequality for rotations without a named owner, and RotationDiscrepancy §2.1 owns it

The scope paragraph says that for a translation 2.2 "reads as the Denjoy–Koksma inequality of the irrational rotation with Haar measure" and that "the same inequality for rotations by an arbitrary real `α` … is not treated here". RotationDiscrepancy, on main, states exactly that inequality as its §2.1 (`denjoyKoksma`: any real `α`, `p` coprime to `q`, `|α − p/q| ≤ 1/q²`, the integral over `[0, 1]`), and lists "the Denjoy–Koksma inequality" among what it owns. A reader of this roadmap cannot tell that the rotation case has an owner, nor that 2.2 on translations with irrational `α` is an instance of that section.

Name it: "…for rotations by an arbitrary real `α` is RotationDiscrepancy §2.1, and the discrepancy of irrational rotations is its Layers 1 and 3; 2.2 is the statement for homeomorphisms with their invariant measure, which does not reduce to it because the semiconjugacy is not injective."

## C03 — Koksma's inequality has one owner, ProbabilisticAndMetricNumberTheory §2.7; Equidistribution cites it

The scope section says "Koksma's inequality for point sets is owned by ProbabilisticAndMetricNumberTheory and Equidistribution". Equidistribution's own scope section says the opposite of the second half: it lists star discrepancy, Koksma's inequality and the Erdős–Turán inequality as ProbabilisticAndMetricNumberTheory §2.7 and adds that nothing there restates those targets. Write "is ProbabilisticAndMetricNumberTheory §2.7", with the section number, and drop Equidistribution from the sentence (and from the corresponding line of the description).

## C04 — The scope section says 2.1 uses ClassicalErgodicTheory's unique ergodicity of rotations, but the route of 2.1 proves that step again and does not cite it

The scope section describes ClassicalErgodicTheory 5.1's unique ergodicity of rotations of compact abelian groups as the result "of which the irrational rotation is the special case used in 2.1". The route of 2.1 does not use it: it rederives "an `R_α`-invariant probability is Haar measure" from Fourier coefficients, and its `*Needs:*` line lists `span_fourier_closure_eq_top` and `MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure` and no section of ClassicalErgodicTheory. ClassicalErgodicTheory §5.1 states the step ("a rotation of a compact metrizable abelian group with dense powers is uniquely ergodic", with the irrational rotation of `UnitAddCircle` as its Check), and its hypothesis is met through `AddCircle.denseRange_zsmul_iff`, which 1.1 already uses.

Either cite §5.1 for that step in the route and the `*Needs:*` line of 2.1 (the two Fourier inputs then leave the line), or keep the self-contained route and change the scope sentence to say that 2.1 proves the rotation case directly. The `*Needs:*` lines of 2.1 and 2.2 would also name ClassicalErgodicTheory §5.1 for `invariantProbabilities`, which at present only the layer's Dependencies does.

## C05 — The description speaks of the rotation-discrepancy roadmap as an open pull request; it is on main

The description's Boundaries paragraph says "The open pull request #3248 (weiscadence, *discrepancy of irrational rotations*) states `denjoyKoksma` for rotations by every real `α`". That roadmap is on main as RotationDiscrepancy, with `denjoyKoksma` its §2.1. The sentence would read: "RotationDiscrepancy §2.1, on main, states `denjoyKoksma` for rotations by every real `α` …; this roadmap states neither and does not consume it", and RotationDiscrepancy belongs in the description's list of roadmaps on main beside the others (see C02 for the README).

## N01 — The *Prior formalization* paragraph is dated

"read at commit 0071c048 of `main`, past the version pinned for roadmaps", "read at commit cdbb4b9ef" and "An implementer can reuse these files once they reach the pinned version" describe a moment; a reader a year on cannot use them. Would state what the files prove, without the commits and the "once they reach".

## N02 — The standing hypotheses of Layer 4 do not apply to 4.3

"Throughout the layer … `log f'` has bounded variation" stands over 4.3, whose `f` is a new one and necessarily fails that hypothesis (by 4.2). "In 4.1 and 4.2" in place of "Throughout the layer" removes the clash.

## N03 — The page numbers in References are those printed in the arXiv version

All pages given (25, 34, 36, 37, 67, 68, 72–73, 136, 137, 139–140) agree with the pages printed in arXiv:math/0607481v3. The entry also names the 2011 book; say that the pages are the arXiv version's.

## N04 — A suggested Check or corollary: the `C²` form of Denjoy's theorem

Writing "a `C²` lift with `f' > 0` and irrational rotation number is conjugate to the rotation" against 4.2 leaves one obligation open, `BoundedVariationOn (log ∘ deriv f) (Icc 0 1)`, which the Check of 4.2 asserts with Navas (3.1) but no target states. Would add it as a one-line item of 4.2 (a `C¹` function is Lipschitz on `[0, 1]`, hence of bounded variation there), so that the classical statement is reachable by name.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 semiconjugacy, uniqueness | `f = id` (`α = 0`); translation by irrational `α`; discontinuous monotone `h` | `f = id`: `h = x` and `x + sin(2πx)/(4π)` differ by `0` at `0`, `1/(4π)` at `1/4`. Translation: `h − id` has periods `1`, `α`. Range of any `h` ⊇ `h(x₀) + ℤα + ℤ`, dense | holds; irrationality needed and present | none |
| 1.2 conjugacy iff dense forward orbits | rotation; blown-up orbit example | rotation: `h = id`, `n(kα − j)` is an `ε`-net. Blown-up: plateau interior `I`, `h(a) + nα = h(a) + m` impossible, orbit of `f(y)` misses `I`; both sides false | holds both directions | none |
| 1.3 unique minimal set, dichotomy | rotation; `x + sin(2πx)/(4π)` (`α = 0`) | rotation: `M = univ`, interior nonempty, alternatives exclusive. `α = 0`: minimal sets `{0}`, `{1/2}`. Lean `∃!` ranges over sets with the dichotomy; 1.4 gives `M = M'` (compiled) | README true; Lean narrower | C01 |
| 1.4 ω-limit equals `M` | rotation by `1/2`; plateau interior | `ω(x) = {x, x + 1/2}`, depends on `x`. Irrational: `h`-values approach `h(y)` from the left, so `M ⊆ ω`; plateau interior visited at most once | holds | none |
| 1.5 ω-limit a `q`-orbit | `q = 1, p = 0` on `x + sin(2πx)/(4π)`; `1/2 = 2/4`; `p < 0` | 300 iterates from `0.1` and `0.9`: both `0.5`; `ω(0) = {0}`. `2/4`: `gcd = 2`, 2 points, not 4. `natAbs`-coprime with `p = 0` forces `q = 1` | holds; lowest terms needed and present | none |
| 2.1 unique ergodicity, support | rotation by `1/3`; irrational rotation; atom | `1/3`: uniform measure on `{x, x + 1/3, x + 2/3}` invariant for each `x`. Irrational: Haar, support the circle. Atom: infinitely many equal masses | holds | C04 (route only) |
| 2.2 Denjoy–Koksma | `√2`, `(1 + √5)/2`, all coprime `p/q`, `q < 60`; `α = √2/100`, `p/q = 0/3`; `q = 1` | 10 pairs each (`√2`: `q` = 1, 1, 2, 3, 5, 7, 12, 17, 29, 41), one point per cell in all 20. Non-coprime: `3 − 9√2/100 = 2.8727 > 2`. `q = 1`: oscillation bound | holds; coprimality needed and present | C02 (scope only) |
| 3.1 mode locking | `f = id`; Arnold family; `p/q = 0/2` | `id`: level set `{p/q}`, `(f_a)^q = x + p`, `a = b`. Arnold: `[−K/(2π), K/(2π)]`, `f_a(x) − x = (K/(2π))(sin 2πx − 1) ≤ 0`, not `≡ 0`. `0/2`, `id`: `{0}`, `(f_0)² = id` | holds without coprimality | none |
| 4.1 Denjoy inequality | translation; the integral step | translation: `V = 0`, `(f^q)' = 1`, `0 ≤ 0`. `∫₀¹ (f^q)' = 1` between `e^{qc − V}` and `e^{qc + V}` gives `|qc| ≤ V`, `q` unbounded, `c = 0` | holds for every admissible `p/q` | none |
| 4.2 Denjoy's theorem | translation; `C²` corollary; 4.3's example | translation: `h = id`. `C²` corollary compiles from 4.2 with one open obligation (variation of `log f'`). `|f^q(I)| ≥ e^{−V}|I|` against `|fⁿ(I)| → 0` | holds | N04 |
| 4.3 counterexamples | `r = 0`; `r = 1`; `k` small | `r = 0`: bounded oscillation, true. `r = 1`: Lipschitz `f'`, 4.2 conjugates, so excluded. `Σ 1/(n log^{1+ε/2} n) < ∞`. Source's `k = 1`: `log 1 = 0`; README takes `k ≥ 3` | holds | N02 |
| definitions | `translateComp`, `circleMapOfLift`, `IsMinimalSet`, `invariantProbabilities` | `translateComp f t x = t + f x` and `circleMapOfLift f ↑x = ↑(f x)` by `rfl`; `IsMinimalSet id {0}` proved; `invariantProbabilities` identical to ClassicalErgodicTheory's body | intended objects | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1, 2.2, Layer 2 Dependencies | ClassicalErgodicTheory §5.1 | yes, on main | yes: `invariantProbabilities`, same body | C04 |
| 2.1 Check | ClassicalErgodicTheory §5.1 | yes | yes: the rotation by `1/3` example is its Check | — |
| Scope | MathematicalBilliards §5.4, §5.5 | yes, on main | yes: rotation numbers of invariant curves; periodicity under a full-support invariant measure | not restated here |
| Scope | ProbabilisticAndMetricNumberTheory (Koksma) | yes, §2.7 | yes | section number missing, C03 |
| Scope | Equidistribution (Koksma) | no such target | no: it cites §2.7 of the other roadmap | C03 |

- Source locators checked against the text: 14, all in Navas2011 (lines 1130, 1481, 1565 and 1607–1611, 1637, 3087, 3094, 3101, 3302, 3316, 3332–3368, 6453, 6474, 6496, 6590–6620); all correct, printed pages included.
- Library declarations opened at the pin: 27 Mathlib declarations in 11 files, all present with the hypotheses the README gives. The pinned Tau Ceti has no circle rotation-number, invariant-probability or Denjoy–Koksma file.
- Cross-roadmap citations resolved: 6 (ClassicalErgodicTheory §5.1, MathematicalBilliards §5.4 and §5.5, ProbabilisticAndMetricNumberTheory §2.7, Equidistribution, RotationDiscrepancy §2.1).
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11). The 15 elaborated types were compared with the README statements; no binder is lost; the only difference is C01.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on a copy: none of the 11 theorems closes. No padding: the four definitions are each used by a headline.
- Headlines: 1.1–1.5, 2.1, 2.2, 3.1, 4.1–4.3 are all stated; none is declared not statable.
- Downstream use: Denjoy's theorem (4.2, from the Summary), 6 clauses: lift → Mathlib `CircleDeg1Liftˣ`; `C¹` → Mathlib `ContDiff`; `f' > 0` → `deriv`; variation of `log f'` → Mathlib `BoundedVariationOn`; irrational `α` → Mathlib `translationNumber`; conjugacy → Conventions (continuous `StrictMono` `Semiconj`).
- Downstream use: Denjoy–Koksma (2.2, from the Summary), 6 clauses: invariant `μ` → ClassicalErgodicTheory §5.1; lowest terms and `|α − p/q| ≤ 1/q²` → Conventions; periodic `φ` of bounded variation → Mathlib; sum over the orbit of the lift → Mathlib iterate; integral on the circle → `Function.Periodic.lift`; bound → `eVariationOn`.

Overlap check: read MathematicalBilliards, RotationDiscrepancy, ClassicalErgodicTheory, Equidistribution, IntegrableSystems; the Denjoy–Koksma inequality for rotations: RotationDiscrepancy §2.1 (this roadmap owns only the homeomorphism form, C02); `invariantProbabilities` and unique ergodicity of rotations: ClassicalErgodicTheory §5.1; rotation numbers of invariant curves: MathematicalBilliards §5.4; Koksma's inequality: ProbabilisticAndMetricNumberTheory §2.7; minimal sets of a single map, ω-limit sets of circle maps, Poincaré's semiconjugacy, mode locking and Denjoy's theorem have no other owner on main or in the open pull requests searched.

Source independence: 8 passages compared with 1 source (the routes of 1.1, 1.3, 2.1, 2.2, 4.1, 4.2, 4.3 and the docstring of 2.2), none shared beyond formulas and phrases of under ten words; largest share Navas2011, 17 of 17 locators; contents compared with Navas2011: independent (Layer 1 draws on §2.1.1 and §2.2.1, Layer 2 on §2.2.2 and §3.1, Layer 3 on nothing, Layer 4 on §3.1 and §4.1.4; no one-to-one run).

Research link: Layers 1 and 4 are Poincaré's classification and Denjoy's theorem with its counterexamples (Denjoy 1932, as cited by Navas 2011, Theorems 2.2.6, 3.1.1, 3.1.2); the Denjoy–Koksma and Denjoy inequalities (Navas, Proposition 3.1.8) are the input of the Herman–Yoccoz linearization that the README's scope names as outside. Rests on the README and Navas2011 §3.1.

## Not verifiable

- The README's description of Tau Ceti files past the pin (`TauCeti/Dynamics/Circle/RotationNumber/`, `TauCeti/Dynamics/Ergodic/`): these files are not in the pinned Tau Ceti, and no later copy was read.
- The README's description of atlas-lean and the description's list of repositories searched: not read.
- Denjoy (1932): cited through Navas, as the README says; not read.

## Source issues

- **Gap** in Navas2011 at Proposition 3.1.8, printed p. 72: the source says the inequality holds for any `p/q` with `|θ − p/q| ≤ 1/q²`; it should be restricted to `p/q` in lowest terms, as Lemma 3.1.9 assumes (`θ = √2/100`, `p/q = 0/3` fails); affects a stated result.
- **Error** in Navas2011 at the proof of Theorem 3.1.2, printed p. 139: the source says the lengths `1/((|n| + k) log(|n| + k)^{1+ε/2})` are used for every natural `k`; it should be `k ≥ 2`, since `k = 1`, `n = 0` divides by `log 1 = 0`; affects nothing.

## For the human reviewers

- Scope: all 17 source locators of the README go into one book (Navas2011, arXiv v3 and University of Chicago Press 2011); Denjoy (1932) is cited through it and was not read by the author or by this review.
- Licence: the README says nothing is taken from the Tau Ceti files past the pin or from atlas-lean (Apache-2.0); those files were not read here, so the Lean statements were not compared with them.
