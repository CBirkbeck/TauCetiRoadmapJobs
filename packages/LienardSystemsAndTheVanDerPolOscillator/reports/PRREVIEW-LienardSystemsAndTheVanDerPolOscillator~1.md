# Review of LienardSystemsAndTheVanDerPolOscillator (pull request #3554 at 34a07de)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement and every route step was recomputed (the half-return map, the nesting, the three-arc splitting of the energy change, the confinement set for Poincaré–Bendixson, the averaged van der Pol field and all constants of the amplitude estimate), the three supplier theorems were read on main and match their contracts, and Teschl's §7.2 and (12.42) were read at their locators. There are two small corrections and one format note, none blocking. Three points are left to the human reviewers: the textbook level of the subject, the Knill handout that could not be read, and the unchecked claims about outside Lean repositories.

## C01 — The summary says the roadmap proves its theorems "following Teschl's textbook", which its own routes contradict

A reader of the opening paragraph (line 8) expects Teschl's argument and organisation; the layers then do something else. 2.1 replaces Teschl's comparison function by a direct rate argument, 2.3 and step 3 of 2.4 write out what Teschl asserts, 3.1 takes the cycle from PoincareBendixson 8.3 where Teschl uses a zero of `Δ`, and 4.2 uses averaging where Teschl (§12.4) uses Melnikov's method; 1.2, 2.2 and 2.3 have no counterpart statement in §7.2. A roadmap's plan is its own and it does not say that it follows a source.

The smallest change: end the sentence at "for a continuously differentiable characteristic `f`", or say "…; the statements are those of Teschl's §7.2". The description's sentence "It follows Teschl, …, §7.2" has the same defect and would read "Its statements are those of Teschl, …, §7.2; the routes are written out in the README".

## C02 — The Mathlib contract places the two ODE uniqueness lemmas in a file that does not contain them

Under "From Mathlib" (lines 565–566) `ODE_solution_unique_of_mem_Icc` and `ODE_solution_unique_of_mem_Icc_right` are given as `Mathlib.Analysis.ODE.Gronwall`. At the pin both are declared in `Mathlib/Analysis/ODE/ExistUnique.lean`; an implementer who opens the named module does not find them. Replace the module name by `Mathlib.Analysis.ODE.ExistUnique`.

## N01 — The "Prior formalization" paragraph of the scope section narrates a search

Lines 543–558 list the collections "searched" and give a declaration of another repository in code font (`MathlibExt.Dynamics.PoincareBendixsonWanted.poincare_bendixson`), which reads like a pinned library name and is found in neither pinned library. The description already carries this paragraph; in the README one sentence naming the Isabelle/HOL formalization (already in the references) would do, and the foreign name would be better in prose.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 2 energy identity | general `(x, y)` | `W' = x(y − f) + y(−x) = −x f(x)` | holds | none |
| Conv. 4 standing hypotheses | `f = 0`; `f = μ(x³/3 − x)`; `f = x³ − x` | `f = 0` fails positivity beyond `a` (Lean probe); vdP: `a = √3`, `f' = μ(x² − 1) > 0` on `[√3, ∞)`; cubic: `a = 1` | holds; (iii) follows from `f ≥ f(a+1) > 0` | none |
| Conv. 6 map `Φ` | chain rule | `y' = μ(1−x²)v − x + μ(x²−1)v = −x`; `f(0) = 0` so axis fixed | holds | none |
| 1.1 Liénard field / second-order form | `y = x' + f(x)` | `y' = x'' + f'(x)x'`, equals `−x` iff equation holds | holds; Teschl Problem 7.7, p. 220 | none |
| 1.2 forward solutions | `c = 0`; vdP; `f = −x` | `c ≥ 0` forced at `x = 0`; max of `u − u²/3` is `3/4` at `u = 3/2`; matrix trace 1, det 1, eigenvalues `(1 ± i√3)/2` | holds; both Checks true | none |
| 1.3 stable case | `f = kx`, `x³`, `0` | invariance: `x ≡ 0` or `|x| ≥ ε`; then `|y(t) − y(0)| ≥ εt` against constant `W`; `f = 0` circles | holds; Teschl Thm 7.5, p. 216, same hypotheses | none |
| 2.1 half-return defined | vdP `μ = 1` at `(1, −2/3)`; `f = 0` | field `(0, −1)`; `δ' = −x < 0` on graph; `f = 0`: `(y₀ sin t, y₀ cos t)`, `T = π`, `P = −y₀`; `sInf` equals first zero | holds; Lemmas 7.6, 7.7, p. 217 | none |
| 2.2 reaching `L⁺` | starts in `Q⁺` above/on/below graph, `L⁻`, `Q⁻` | four cases cover `ℝ² ∖ {0}`; symmetry needs oddness: field at `−z` is `−`field at `z` | holds | none |
| 2.3 nesting | `y₀ < y₀'`, cases `P(y₀) <, =, > P(y₀')` | `X − X'` nonzero on `I`, negative near `y₀`; `<` gives `X > 0 = X'` at `P(y₀')`; `=` forces `y₀ = y₀'` | holds | none |
| 2.4 one sign change | `(0, r]`; `r < y < y'`; `y → ∞` | integrand `≥ 0` for `x ≤ a`; three integrals: two strictly decrease, third nonincreasing; tail `≤ −f(b)(y − b² − f b)` | holds; (7.28)–(7.31), pp. 218–219 | none |
| 2.4 consequence for `Q` | `y < y₁`, `y > y₁` | `Q(y) = |P|(|P(y)|) > |P(y)| > y` when `|P(y)| > y`; reversed above `y₁` | holds | none |
| 3.1 existence and uniqueness | compact set `K`; periodic `ζ` | `Qᵏ(y_l) ∈ (y_s, y_l]`; axis points of `K⁺` have `y ≥ y_s` or `y ≤ P(y_s)`; `Qᵏ(y) = y` forces `Q(y) = y = y₁`; `finrank ℝ (ℝ × ℝ) = 2` (probe) | holds; Teschl Thm 7.8, p. 219 | none |
| 3.2 global attraction | `y = y₁`, `y > y₁`, `y < y₁`; origin | `Qᵏ(y)` between `y₁` and `y`; `K` from heights `min, max` still misses origin; constant solution excluded by `γ 0 ≠ 0` | holds | none |
| 4.1 van der Pol cycle | `μ > 0`, `μ = 0`, `μ < 0` | `f = μx(x² − 3)/3`; `μ = 0` circles; `t ↦ −t` gives parameter `−μ` | holds; Teschl p. 219 | none |
| 4.2 averaged field | `w = 2, 1, 2i, 3` | `w' = iμe^{it}(1 − x²)v`; means of `sin²`, `sin²cos²` are `1/2`, `1/8`; values `0, 3/8, 0, −15/8` | holds | none |
| 4.2 constants | `ρ ∈ [2, 3]`, `[1, 2]`; `μ₀` | `(ρ/8)(ρ+2) ≥ 1`, `≥ 3/8`; `e⁻² ≈ 0.135 < 1/4`; `e^{−3/4} ≈ 0.472 < 0.48`; `17μ/2 ≤ 1/2`; window `2/μ ≥ 4π`; `K = 3C` | holds | none |
| 4.2 logistic formula | `s = 0`, `y₀ = 2`, `y₀ > 2` | `ρ(0)² = y₀²`; `u' = u(1 − u/4)`; denominator zero at `e^{−s} = y₀²/(y₀² − 4) > 1`, so `s < 0` | holds | none |
| Supplier PoincareBendixson 8.3 | main `Suggested.lean` | hypotheses and conclusion as in the contract; `S = univ`, locally Lipschitz from `C¹` | matches | none |
| Supplier LyapunovStabilityOfODEs 3.4, 1.1–1.3 | main `Suggested.lean` | three copied definitions identical token for token; 3.4 hypotheses as in the contract | matches | none |
| Supplier PeriodicAveragingForODEs PA2.1, PA2.2, PA3.3 | main `Suggested.lean` | constant `ε(2PM + 4PLMH e^{LH})`; `x' = f(α + t/ε, x)`; `averagedTrajectory` is `flowOfLipschitz` | matches | none |

- Source locators checked against the text: 12 in Teschl (author's version; (7.26), requirements (i)–(iv), Thm 7.5, Lemmas 7.6 and 7.7, p. 218 non-intersection, (7.28)–(7.31), Thm 7.8, "show this", van der Pol paragraph, Problem 7.7, (12.42) on p. 324) and the errata entry for p. 218; printed pages read from the running heads.
- Library declarations opened at the pin: 16 Mathlib names (all exist; two under another module, C02), 8 Tau Ceti names in `Geometry/Manifold/IntegralCurve/Maximal.lean` and `Dynamics/Flow/OfLipschitz.lean` (all exist, statements as in the contract).
- Cross-roadmap citations resolved on main: 3 roadmaps, 8 ids (PoincareBendixson 8.1–8.3 and its scope item; LyapunovStabilityOfODEs 1.1–1.3, 3.4; PeriodicAveragingForODEs PA2.1, PA2.2, PA3.3).
- Automatic checks: all passed. Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. `#check @name` types of the 19 declarations compared with the README statements: no lost binder, nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all ten theorems: none closes.
- Duplication: no declaration or text on Liénard or van der Pol systems in the pinned Mathlib or Tau Ceti; on main and at the open heads only PoincareBendixson's scope line names them, as not treated.
- Downstream use: Liénard's theorem, 5 clauses: field → 1.1 `lienardField`; hypotheses on `f` → `IsLienardCharacteristic`; periodic complete solution → Mathlib `IsIntegralCurve`, `Function.Periodic`; uniqueness of range → 3.1; attraction and ω-limit set → 3.2 with Mathlib `MapClusterPt`, `Metric.infDist`. Downstream use: van der Pol cycle and amplitude, 3 clauses: field → `vanDerPolField`; cycle → 4.1; `|r − 2| ≤ Kμ` → 4.2 with PeriodicAveragingForODEs PA3.3. All stated in `Suggested.lean`.

Overlap check: read LyapunovStabilityOfODEs, PoincareBendixson, PeriodicAveragingForODEs (main), HartmanGrobmanTheorem, SingularPerturbationOfODEs (open); nothing shared. PoincareBendixson's scope hands Liénard and van der Pol systems away, the two open roadmaps own neither; a search of all open heads for these objects found no other owner.

Source independence: 9 passages compared with 1 source (Teschl), none shared; largest share Teschl, all 10 locators; contents compared with Teschl §7.2 (one section without subsections): the README's sections do not map onto its table of contents, and their order is forced by the dependency lines 2.1 → 2.3 → 2.4 → 3.1 → 3.2 → 4.1 → 4.2. The Knill handout could not be read.

Research link: Liénard's theorem and the van der Pol cycle as stated in Teschl 2012, §7.2 and §12.4; the README's scope names Hilbert's sixteenth problem for Liénard systems and relaxation oscillations as the adjoining research, outside the roadmap. Rests on the README and on Teschl.

## Not verifiable

- O. Knill's Math 118r handout: the sources service does not accept its host as an author's page, and no other copy was sought; the credit for the three-arc splitting and the title given in the references were not checked. Step 3 of 2.4 was verified by computation instead.
- The statements about outside formalizations (the Isabelle/HOL `Examples` theory and the fourteen Lean collections): not opened.

## Source issues

- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Lemma 7.6, p. 217: the source says the derivative of `y − f(x)` is positive at a graph point in the right half-plane; it should be negative, being `−x`; affects nothing.
- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Lemma 7.7, p. 217: the source says a vertical line and gives an equation fixing `y`; it should be the vertical line at abscissa `x₀ + ε`, the range over which `M` is taken; affects nothing.
- **Gap** in Teschl, ODE and Dynamical Systems (author's version) at the paragraph after (7.28), p. 218: the source says the energy change is clearly positive for all starting heights below `α`; it should be for starting heights small enough; affects the proof; corrected in print at the author's errata list, entry for p. 218.
- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Theorem 7.8, p. 219: the source says the energy change is positive below the fixed height and negative below it; it should be negative above it; affects nothing.

## For the human reviewers

- Scope: the headline theorems are classical textbook results; the README's sources are one graduate textbook (Teschl 2012, all ten locators) and a course handout, with no research article cited.
- Licence: the Knill handout sits on a Harvard course archive that the sources service could not classify as the author's page; it is credited in the references for the splitting used in 2.4 and was not read.
- Not tested: the scope section's claims about fourteen outside Lean repositories and the Isabelle/HOL entry were not opened; no declaration of `Suggested.lean` was compared with them.
