# Review of LienardSystemsAndTheVanDerPolOscillator (pull request #3554 at 875b13b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The two small corrections and the format note of the previous review are repaired at this head, and the whole roadmap was reviewed again: every route (half-return map, nesting, the three-arc splitting of the energy change, the confinement set for Poincaré–Bendixson, the averaged van der Pol field and the constants of the amplitude estimate) was recomputed, the three supplier theorems were read on main, and Teschl's §7.2, (12.42) and errata entry were read at their locators. There is one format note and no small correction. Three points are left to the human reviewers: the textbook level of the subject, the Knill handout that could not be read, and the full proof of 1.2 that now stands in `Suggested.lean`.

## N01 — The docstring of `IsLienardCharacteristic` numbers it 2.1, while the README states these hypotheses in Convention 4

In `Suggested.lean` (line 105) the structure is labelled "2.1"; the README's 2.1 is the half-return map and the standing hypotheses are Convention 4 (README line 55). "Convention 4" in the docstring would let a reader match the two.

## Verified sound

Previous review (at 34a07de), finding by finding:

- C01 (the summary said the roadmap follows Teschl's textbook): repaired. The opening paragraph now ends "…for a continuously differentiable characteristic `f`" (README line 8), and the description reads "Its headline theorems are those of Teschl, …, §7.2; the routes are written out in the README".
- C02 (module of the two ODE uniqueness lemmas): repaired. The Mathlib contract now gives `Mathlib.Analysis.ODE.ExistUnique` (README line 566); both lemmas are declared there at the pin.
- N01 (the prior-formalization paragraph narrated a search): repaired. The paragraph (README lines 552–558) names the Isabelle/HOL entry and one Lean project in two sentences, with the outside theorem's name in prose.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. 2 energy identity | general `(x, y)` | `W' = x(y − f) + y(−x) = −x f(x)` | holds | none |
| Conv. 4 standing hypotheses | `f = 0`; `f = μ(x³/3 − x)`; `f = x³ − x` | `f = 0` refuted in Lean probe (`pos_of_gt 2`); vdP `a = √3`, `f' = μ(x² − 1) ≥ 2μ`; cubic `a = 1`, `f' ≥ 2` | holds | none |
| Conv. 6 map `Φ` | chain rule | `y' = μ(1−x²)v − x + μ(x²−1)v = −x`; `f 0 = 0` fixes the axis | holds | none |
| 1.1 Liénard field | `y = x' + f(x)` | `y' = x'' + f'(x)x' = −x` iff the second-order equation | holds; Teschl Problem 7.7, p. 220 | none |
| 1.2 forward solutions | `c = 0`; vdP; `f = −x` | `x = 0` forces `c ≥ 0`; max of `μx²(1 − x²/3)` is `3μ/4` at `x² = 3/2`; trace 1, det 1, eigenvalues `(1 ± i√3)/2` | holds; proved in the Lean file, elaborates | none |
| 1.3 stable case | `f = kx`, `x³`, `0` | `x ≡ 0` or `|x| ≥ ε` with fixed sign; then `|y(t) − y(0)| ≥ εt` against constant `W`; `f = 0` circles | holds; Teschl Thm 7.5, p. 216; LyapunovStabilityOfODEs 3.4 hypotheses met with `fderiv W (field) = −x f x` | none |
| 2.1 half-return defined | vdP `μ = 1` at `(1, −2/3)`; `f = 0` | field `(0, −1)`; `δ' = −x − f'(x)δ`; `x∞ > 0` and `x∞ = 0` cases both reach `x = 0`; `f = 0`: `T = π`, `P = −y₀` | holds; Lemmas 7.6, 7.7, p. 217 | none |
| 2.2 reaching `L⁺` | start in `Q⁺` above/on/below graph, `L⁻`, `Q⁻` | cases cover `ℝ² ∖ {0}`; field at `−z` is minus field at `z` by oddness | holds | none |
| 2.3 nesting | `y₀ < y₀'`; `P(y₀) <, =, > P(y₀')` | `X − X' < 0` near `y₀`; `<` gives `X > 0 = X'` at `P(y₀')`; `=` forces `y₀ = y₀'`; `x_max < x_max'` | holds | none |
| 2.4 one sign change | `(0, r]`; `r < y < y'`; `y → ∞` | `r < a` from `W`; integrand `≥ 0` for `x ≤ a`; middle term `−∫ f(X) dh`; tail `≤ −f(b)(y − b² − f b)` | holds; (7.28)–(7.31), pp. 218–219 | none |
| 2.4 consequence for `Q` | `y < y₁`, `y > y₁` | `Q(y) = |P|(|P(y)|) > |P(y)| > y` below `y₁`; reversed above | holds | none |
| 3.1 existence, uniqueness | `K`; periodic `ζ` | `y_s < Qᵏ(y_l) ≤ y_l`; axis points of `K⁺`: `y ≥ y_s` or `y ≤ P(y_s)`; `Qᵏ(y) = y` forces `Q(y) = y = y₁` | holds; Teschl Thm 7.8, p. 219 | none |
| 3.2 global attraction | `y = y₁`, `> y₁`, `< y₁` | `Qᵏ(y)` between `y₁` and `y` (uses `Q(y₁) = y₁`); `|P(Qᵏ y)| ∈ (y₁, |P(y)|]`; `K` misses origin | holds | none |
| 4.1 van der Pol cycle | `μ > 0`, `0`, `< 0` | `f = μx(x² − 3)/3`; `μ = 0` circles; `t ↦ −t` gives `−μ` | holds; Teschl p. 219 | none |
| 4.2 averaged field | `w = 2, 1, 2i, 3` | `w' = iμe^{it}(1 − x²)v`; means of `sin²`, `sin²cos²` are `1/2`, `1/8`; values `0, 3/8, 0, −15/8` | holds | none |
| 4.2 constants | `ρ ∈ [2, 3]`, `[1, 2]`; `μ₀` | `(ρ/8)(ρ+2) ≥ 1`, `≥ 3/8`; `e⁻² ≈ 0.135`; `e^{−3/4} ≈ 0.472`; `17μ/2 ≤ 1/2`; `2/μ ≥ 4π`; `β' = −1 + μxv(1−x²)/r²` | holds; `K = 3C` | none |
| 4.2 logistic formula | `s = 0`, `y₀ = 2`, `y₀ > 2` | `u = ρ²` solves `u' = u(1 − u/4)`; denominator zero only at `s < 0` when `y₀ > 2` | holds | none |
| Lean definitions | `lienardOrbit` with nonempty solution set; `sInf ∅` | probe: chosen curve lies in `TauCeti.forwardSolutions`; third conjunct of `halfReturn_spec` is `x(T) = 0`, not `rfl` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | LyapunovStabilityOfODEs 3.4 | yes, on main | yes | `V` differentiable, radially unbounded, invariance hypothesis as in the route; its definitions agree term for term with Tau Ceti's |
| 3.1 | PoincareBendixson 8.3 | yes, on main | yes | `finrank = 2`, `LocallyLipschitzOn S F`, `K ⊆ S` compact, no zero at cluster points; gives `η`, `T > 0`, range = ω-limit set |
| 3.2 | PoincareBendixson 8.3 | yes, on main | yes | same statement |
| 4.2 | PeriodicAveragingForODEs PA2.1 | yes, on main | yes | joint continuity and uniform `L`-Lipschitz give an `L`-Lipschitz mean |
| 4.2 | PeriodicAveragingForODEs PA2.2 | yes, on main | yes | bounded, uniformly Lipschitz field: unique solution on `ℝ` |
| 4.2 | PeriodicAveragingForODEs PA3.3 | yes, on main | yes | constant `ε(2PM + 4PLMH e^{LH})`, equation `x' = f(α + t/ε, x)`, finite-dimensional `E` |

- Source locators checked against the text: 13 in Teschl (author's version: (7.26), (i)–(iv), Thm 7.5, Lemmas 7.6 and 7.7, "orbits cannot intersect" p. 218, (7.28)–(7.31), "show this" p. 219, Thm 7.8, (7.32) and the van der Pol paragraph, Problem 7.7, (12.42) p. 324), printed pages read from the running heads (Teschl lines 9857–10083, 14400–14418), and the errata entry for p. 218.
- Library declarations opened at the pin: 14 Mathlib names of the contract (all exist; `ODE_solution_unique_of_mem_Icc` and `_right` in `Mathlib/Analysis/ODE/ExistUnique.lean`) and 12 Tau Ceti names in `TauCeti/Analysis/ODE/LyapunovStability/Basic.lean`, `TauCeti/Analysis/ODE/APrioriBound.lean`, `TauCeti/Geometry/Manifold/IntegralCurve/Maximal.lean`, `TauCeti/Dynamics/Flow/OfLipschitz.lean` (all exist, statements as in the contract).
- Cross-roadmap citations resolved on main: 3 roadmaps, 6 ids (table above); the open revisions of PoincareBendixson and LyapunovStabilityOfODEs keep 8.3 and 3.4.
- Automatic checks: all passed. Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else; the proof of 1.2 has no `sorry`. `#check @name` types compared with the README statements: no lost binder, nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `exact?`) on the nine sorried theorems: none closes.
- Duplication: no Liénard or van der Pol declaration in the pinned Mathlib or Tau Ceti; neither pin proves Barbashin–Krasovskii, a planar Poincaré–Bendixson theorem or the averaging bound; Tau Ceti's `ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact` needs one compact set for all times, so it does not give 1.2 directly. No change outside the folder.
- Downstream use: Liénard's theorem, 5 clauses: field → 1.1 `lienardField`; hypotheses on `f` → `IsLienardCharacteristic`; periodic complete solution → Mathlib `IsIntegralCurve`, `Function.Periodic`; one range → 3.1; attraction and ω-limit set → 3.2 with Mathlib `MapClusterPt`, `Metric.infDist`.
- Downstream use: van der Pol cycle and amplitude, 3 clauses: field → `vanDerPolField`; cycle → 4.1; `|r − 2| ≤ Kμ` → 4.2 with PeriodicAveragingForODEs PA3.3. All stated in `Suggested.lean`.

Overlap check: read LyapunovStabilityOfODEs, PoincareBendixson, ConesOfRankKAndMonotoneFlows (main), PeriodicOrbitsAndThePoincareMap, HartmanGrobmanTheorem (open); nothing shared. PoincareBendixson's scope hands Liénard and van der Pol systems away; PeriodicOrbitsAndThePoincareMap names this roadmap as leaving Floquet multipliers to it, which agrees with the scope section here.

Source independence: 13 passages compared with 1 source (Teschl), none shared; largest share Teschl, all locators of the layers; contents compared with Teschl §7.2 (one section without subsections): independent, and the order 2.1 → 2.3 → 2.4 → 3.1 → 3.2 → 4.1 → 4.2 is forced by the dependency lines. The Knill handout could not be read.

Research link: Liénard's theorem and the van der Pol cycle as stated in Teschl 2012, §7.2 and §12.4; the README's scope names Hilbert's sixteenth problem for Liénard systems and relaxation oscillations as adjoining research, outside the roadmap. Rests on the README and on Teschl.

## Not verifiable

- O. Knill's Math 118r handout: the sources service does not accept its host as an author's page and no other copy was sought; its title, the credit for the three-arc splitting and the remark that it follows Perko were not checked. Step 3 of 2.4 was verified by computation.
- The statements about the Isabelle/HOL `Examples` theory and the outside Lean project (README lines 552–558; the description's list of repositories): not opened.

## Source issues

- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Lemma 7.6, p. 217: the source says the derivative of `y − f(x)` is positive at a graph point in the right half-plane; it should be negative, being `−x`; affects nothing.
- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Lemma 7.7, p. 217: the source says a vertical line and gives an equation fixing `y`; it should be the vertical line at abscissa `x₀ + ε`, the range over which `M` is taken; affects nothing.
- **Gap** in Teschl, ODE and Dynamical Systems (author's version) at the paragraph after (7.28), p. 218: the source says the energy change is clearly positive for all starting heights below `α`; it should be for starting heights small enough; affects the proof; corrected in print at the author's errata list, entry for p. 218.
- **Misprint** in Teschl, ODE and Dynamical Systems (author's version) at proof of Theorem 7.8, p. 219: the source says the energy change is positive below the fixed height and negative below it; it should be negative above it; affects nothing.

## For the human reviewers

- Scope: the headline theorems are classical textbook results; the README's sources are one graduate textbook (Teschl 2012, every locator of the layers) and a course handout, with no research article cited.
- Licence: the Knill handout sits on a Harvard course archive that the sources service could not classify as the author's page; the references credit it for the splitting used in 2.4, and it was not read.
- `TauCetiRoadmap/LienardSystemsAndTheVanDerPolOscillator/Suggested.lean` lines 41–93 hold a complete proof of 1.2 (no `sorry`), which the README calls "not a target"; whether a proved statement stays in that file is a convention to settle.
- Not tested: the claims about the Isabelle/HOL entry and outside Lean repositories were not opened; no declaration of `Suggested.lean` was compared with them.
