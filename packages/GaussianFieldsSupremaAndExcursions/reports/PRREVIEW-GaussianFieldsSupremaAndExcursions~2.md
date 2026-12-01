# Review of GaussianFieldsSupremaAndExcursions (pull request #3385 at f79fa61)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the covering-number statement of 1.2 now carries the second-order hypothesis on its third conclusion, and the false Check of 2.2 is replaced by a true one, with 2.2 itself now stated without centring), and the two small corrections and two format notes as well. The repairs introduce no new problem; there are no small corrections and no format notes. As before, none of the three cited books could be read legally, so no source locator was verified against the text; that, and the reuse of the author's own lean-MSSS definitions, are left to the human reviewers.

## Previous findings

- R01 — repaired: the third conjunct of `canonicalCoveringNumber_properties` now reads `IsSecondOrderField f P → entropyIntegral … < ⊤ → …`; 1.2 says "for a second-order field" in both bullets and adds the `Option ℝ` example as a negative control.
- R02 — repaired: the Check now says `f t = t` on `ℕ` "has `d(s, t) = |s − t|`, so `N(ε) = ⊤` for `ε < 1` and the entropy integral is `⊤`: the theorem does not apply"; `hc` is dropped from 2.2, with the mean split off in the route.
- C01 — repaired: the Summary now reads "a centred, mean-square continuous, stationary Gaussian field on a compact abelian group", as 4.3 does.
- C02 — repaired: 6.4 derives `E(f s − f t)² ≤ (s − t)ᵀ Λ (s − t)` from the pathwise integral of the gradient and cites SecondOrderRandomFields §1.5 for `2(C(0) − C(s − t))`; §1.5 is in the layer's Dependencies.
- N01 — repaired: the `#check` lines stand under the layer that consumes them, each group headed by a one-line comment.
- N02 — repaired: 5.3 now has `δ_ε` "the normalized indicator of the ball `B(0, ε)`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 `canonicalCoveringNumber_properties`, third conjunct (changed) | second-order `f` with `diam = ⊤`; `N(ε₀) = ⊤`, `diam` finite positive; `diam = 0`; `T = ∅` | one ball of radius `ε` gives `diam ≤ 2ε`, so `N ≥ 2`, integral over `(0, ∞)` is `⊤`; `H = ⊤` on `(0, min(ε₀, diam/2)]`, integral `⊤`; `N ≤ 1`; `N = 0`, `diam = 0` | true with the hypothesis; holds for any measure (Minkowski) |
| 1.2 conjuncts 1, 2, 4 for an arbitrary field (new sentence "hold for every field") | `ε ≥ diam`, any centre; `T = ∅`; `δ ≥ diam`; `diam = ⊤` | `ofReal d(t, c) ≤ diam ≤ ofReal ε`, `N = 1`; `N = 0`, `log 0 = 0`, `H = 0`; `H = 0` on `(diam, δ]`; `δ = ⊤`, both sides equal | true without the triangle inequality |
| 1.2 new negative control | `Ω = (0, 1)`, `T = Option ℝ`, `f none = ω^{−1/2}` | `∫(ω^{−1/2} − x)² = ∞`, Bochner integral `0`, `d(none, ·) = 0`; `d(some x, some y) = |x − y|`; `N(ε) = 1`, `H = 0`, integral `0`, `diam = ⊤` | Check true; separates the conjunct with and without the hypothesis |
| 2.2 `exists_continuous_modification_of_entropyIntegral` (changed: `hc` dropped) | `f = m + g`; `f ≡ 1`; `f t = t` on `ℕ`; `T = ∅` | `d_f² = d_g² + (m s − m t)²`, so `N_g ≤ N_f`, `diam_g ≤ diam_f`, `J_g ≤ J_f`, `|m s − m t| ≤ d_f ≤ diam_f < ∞`; `d = 0`, `f' = 1`; integral `⊤`, hypothesis fails; trivial | true uncentred; route sound |
| 2.2 new Check | `f t = t` on `ℕ` | balls of radius `< 1` are points, `N(ε) = ⊤` for `ε < 1`, domain `(0, ∞)`, integral `⊤`; covariance-only distance: `d = 0`, integral `0`, path unbounded | Check true |
| 4.3 Fernique (Summary changed) | Summary against 4.3 and `fernique_stationary_tfae` | both: centred, mean-square continuous, second-order stationary, compact abelian group | agree |
| 5.3 Kac's formula (changed) | `F t = t`, `n = 1`, `u` interior | `∫ (2ε)⁻¹ 1_{|t − u| ≤ ε} dt = 1` with the ball `B(0, ε)` in the variable `F t − u` | agrees with the Lean docstring |
| 6.4 gradient bound (changed) | random cosine `ξ cos t + η sin t`; general centred stationary `C¹` field | `2(1 − cos h) ≤ h²` with `Λ = 1`; `(∫_0^1 ⟨∇f, v⟩ dr)² ≤ ∫_0^1 ⟨∇f, v⟩² dr`, expectation `vᵀΛv` since `E∇f = 0` | true; `O(‖s − t‖²)` suffices for the modulus of 5.4 |

The rows of the previous review for the untouched statements stand as in that review, of `d7045e7`.

- Source locators checked against the text: 0 (no text readable; see Not verifiable). The locators in the changed passages (Adler–Taylor p. 14; Theorem 1.3.5, p. 15; Theorem 11.2.3, p. 269) are unchanged from the previous head.
- Library declarations opened at the pin: the 28 `#check` lines elaborate under their new headings, among them `ProbabilityTheory.IsGaussianProcess`, `MeasureTheory.eLpNorm_add_le` and `Metric.coveringNumber`, with the types the routes use.
- Cross-roadmap citations resolved: SecondOrderRandomFields §1.5 on main states `E(Z x − Z y)² = 2(C(0) − C(x − y))` for a second-order stationary field (its README, line 269); §2.3 remains used in Layer 6 for `λ₂ = Var f'(0)`.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration of `Suggested.lean` at the pins: exit 0, 28 `sorry` warnings and nothing else. `#check @name` for the two changed theorems: `canonicalCoveringNumber_properties` takes `f` and `P` with no instance on `P`, and the third conjunct carries `IsSecondOrderField f P`; `exists_continuous_modification_of_entropyIntegral` has `IsProbabilityMeasure P`, `hf` and `hH` only. Both agree with the README.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, unfolding and `simp`, the witness `f' = f`) on the two changed theorems: neither closes.
- Pull-request text against the head: 28 `sorry`, the supplier list (with SecondOrderRandomFields §1.5), the open dependency on IntegralGeometryOfConvexBodies and the description of 2.2 ("continuity from entropy") all agree; nothing outside the folder is changed.

Overlap check: read GaussianComparisonInequalities, SecondOrderRandomFields, MathematicalStatisticsAsymptotic (main) and the open SecondOrderRandomFields revision; nothing shared. The change adds no object and no supplier; the ownership recorded in the previous review stands.

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the three could be read; largest share Adler–Taylor 2007, 36 of 38 locators in the layers; contents not compared with Adler–Taylor (text and table of contents unread). The diff adds, removes and reorders no layer.

Research link: the headline targets are the entropy, Borell–TIS and Kac–Rice results of Adler and Taylor (2007), which that book uses for the mean Euler characteristic of excursion sets and the Gaussian kinematic formula (its Theorems 12.4.1 and 15.9.4–15.9.5, in the README's boundary list). Rests on the README; no source was read.

## Not verifiable

- Adler–Taylor, *Random Fields and Geometry* (2007): the locators of the sample, including those in the changed passages of 1.2, 2.2 and 5.3. No legal copy was found in the previous review (publisher's pages behind a paywall, no open copy, none held locally), and the search was not repeated.
- Gaetan–Guyon, *Spatial Statistics and Modeling* (2010), §1.4, p. 16, and van Lieshout, *Theory of Spatial Statistics* (2019), p. 19 (2.3, untouched by this change): as in the previous review.
- 4.1 and 4.2 carry no source locator of their own; untouched by this change.

## Source issues

- none

## For the human reviewers

- **Not tested.** Adler–Taylor (2007) carries 36 of the 38 source locators in the layers, and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- **Licence.** The README (section "Prior formalization") says the definitions follow lean-MSSS, commit `6826ba2`, Apache-2.0, by the roadmap's author; that repository was not opened.
