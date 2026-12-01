# Review of OperatorsOnBochnerSpaces (pull request #3390 at 30de5f6)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, vacuous or unowned; every constant that could be recomputed (Gaussian moments, the Marcinkiewicz coefficient, the weighted maximal constant, the dimension and torus comparisons of Fourier type, the countable-partition conditional expectation) agrees on both sides. There are four small corrections and three format notes, none blocking. The main source, *Analysis in Banach Spaces I*, is paywalled, so none of its locators could be checked against the text; that, and the fact that the roadmap covers one chapter of that book, is left to the human reviewers.

## C01 — Five headline results are stated only in README code blocks that do not elaborate at the pinned Tau Ceti, and the module docstring does not say so

The complex and real interpolation isometries (§§3.2–3.3), the interpolation of Fourier type (§7.3), the Radon–Nikodým criteria (§6.2) and the fractional Sobolev identification (§6.3) appear as Lean in three collapsed blocks of the README, not in `Suggested.lean`. Those blocks import `TauCeti.Analysis.Normed.Interpolation.*`, `TauCeti.MeasureTheory.Function.Lp.Linfty.Sigma`, `TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic` and `TauCeti.Analysis.Sobolev.Local.FirstOrder`. None of these files exists at the pinned commit `2fd255d9`; they exist at `e3093e52` (for example `ComplexMethod/ToLp.lean` line 501, `RadonNikodymProperty/Basic.lean` line 91). So the build never sees these statements, and a reader cannot tell from the Lean file which headlines are missing or why.

The docstring of `Suggested.lean` says the README "gives" these results "using Tau Ceti's interpolation spaces, `HasRNP` and `MemW1pLoc`". The smallest repair is one sentence there: these five results are not statable at the pinned Tau Ceti, which lacks `CompatibleCouple` with its complex- and K-method spaces, `linftySigma`, `HasRNP` and `MemW1pLoc`. In the Conventions paragraph (line 15), say that the three blocks are not elaborated by the build. When the pin reaches a commit that has these carriers, the blocks belong in `Suggested.lean`.

## C02 — The "second mean" of §3.3 is the first of the two definitions in the chapter of Lions–Peetre it is attributed to

§3.3 (line 158) calls the norm built from representations `x = ∫₀^∞ u(t) dt/t` "the Lions–Peetre second mean norm" and cites Chapter I. In that chapter the integral representation is Definition (1.1), the first of the "two equivalent definitions" of the chapter title (lionspeetre lines 113, 156–172); the second is the decomposition `v₀ + v₁ = a` (lines 184–197). A reader who looks for the second definition there finds the other norm. Either say "the mean norm of Lions–Peetre, Definition (1.1)", or attribute the word "second" to the text that uses it, with its locator. The weights are right: `t^(−θ)` and `t^(1−θ)` are the exponents `ξ₀ = −θ`, `ξ₁ = 1 − θ` with `ξ₀ξ₁ < 0` of that definition.

## C03 — No statement carries its own locator; the only locators are ranges of item numbers in a table at the end

The layers cite library files at each step but give no source locator at any claim. The table under References assigns ranges of items of *Analysis in Banach Spaces I* to whole layers ("2.6.20–2.6.33 for gluing, limits, convexity and bilinear identities"; "the introductory positive-majorant assertion"), with no page numbers. A reader who wants the source of, say, the bound `max(1, cₚ/c_q) ‖T‖` of §2.3 or the constants 12 and `4 max(1/θ, 1/(1−θ))` of §3.3 must search a range. Put the item number and page in parentheses at each stated result (the table can stay), and mark the statements that go beyond the book (the countable-partition criterion and the counterexamples on ℕ in §§1.2 and 1.5, the stable embeddings of §2.4) as the roadmap's own.

## C04 — About eleven declarations of `Suggested.lean` are steps of the README's proof routes rather than results the roadmap is built to reach

`tensorSpan_action`, `bounded_positive_series`, `tendstoInMeasure_iff_on_finite_sets`, `exists_common_simple_approximation`, `radialClipping_moments`, `radial_lintegral_eq_ball_mixture`, `finite_triple_ball_selection`, `exists_finset_disjoint_balls`, `compactSmooth_dense_two_exponents`, `ac_variation_reparametrization` and `variation_incrementVectorMeasure_absolutelyContinuous` are each one step of an argument the README sketches (for instance the triple cover inside the weighted maximal theorem). None is trivial: no theorem of the file closes with `rfl`, `simp` or `infer_instance`. But as acceptance tests they fix a route: an implementer who proves the weighted maximal theorem by another covering argument still owes the triple cover with constant exactly 3. If they are meant as milestones, their docstrings would say which headline each serves; otherwise they would live in the README only.

## N01 — The README pins its library citations to five different Tau Ceti commits and links three open library pull requests

Line 15 narrates which citations use which commit (`2fd255d9`, `e3093e52`, `0071c048`, `cb57937e`, `f6a70c1b`), and 49 of the 65 Tau Ceti links point at commits other than the pinned one; `[CPR]`, `[MPR]` and `[SOBPR]` link pull requests. So "Tau Ceti already has" is true only at a later commit for, among others, `TendstoInMeasure.mono_ac` (§3.1), `MemLp.uniformIntegrable_condExp` (§1.5), `TestFunction.denseRange_toLp` (§5.3) and `uncenteredMaximalFunction` (§5.1). A reader at the pin finds none of them. State these as facts about the library at one named commit, or as inputs the route needs, and drop the pull-request links.

## N02 — The README never names the Lean theorems, and about half of them carry no section number

Only some docstrings begin with "§2.1." and the like, so a prose statement cannot be matched to its formal one (which Lean theorem is the conditional Jensen inequality of §1.3?). A section number in each docstring would do.

## N03 — §7.1 says "on the line" where the definition is in dimension d

Line 681 describes `FourierBound` as an extension "from `L¹ ∩ Lᵖ` on the line", but the definition and every later statement take a dimension `d`. Say "on ℝᵈ".

## Questions for the author

- Does Theorem C.3.14 state the comparison for the integral-representation norm with exactly the constants `12` and `4 max(1/θ, 1/(1−θ))`, including `p₀ = p₁ = ∞`? The book could not be read. For the couple `X₀ = X₁ = ℝ` both bounds hold with room: at `p₀ = p₁ = ∞` the mean norm is `θ(1−θ)|x|` and the K-norm `|x|`; at `p₀ = p₁ = 1` they are `|x|` and `|x|/(θ(1−θ))`.
- What does the authors' correction to p. 115, cited for §7.2, change? The errata file's host refused the connection.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 uniqueness, `relativeCondExp_unique` | ℕ, counting measure, trivial algebra; `f = 1_{0} − 1_{1}` and `f = 1_{0}` | support forces `g = 0`; `∫g = 0 = ∫f` in the first case, `0 ≠ 1` in the second | unique in the first, none in the second, as README says | none |
| 1.2 gluing, `relativeCondExp_on_countable_partition` | pairs `{0,n}`; even/odd cells; infinite and null cells | average `1/2` on the pair; even/odd integrals `1, −1` on infinite cells; Lean average on an infinite cell is `0` (`(⊤⁻¹).toReal`) | both directions of the iff hold | none |
| 1.5 uniform integrability | `1_{0}`, pairings `{0,n}`, any finite set `B` | mass `2^(−p)` at `n ∉ B`; common events: `0 ∈ A ⟺ n ∈ A` for all n, so `∅` or ℕ | counterexample correct; hypothesis of a common σ-finite algebra needed | none |
| 2.1 `exists_positive_extension`, `exists_l1_tensor_extension` | `X = 0`; `q = ∞`; simple `f = Σ 1_(A_j) x_j` | `‖U‖ = 0 ≤ ‖T‖`, equality only under `Nontrivial X`; `‖Σ T1_(A_j) x_j‖ ≤ T(Σ 1_(A_j)‖x_j‖)` | holds | none |
| 2.2 majorant from an ℓ¹ extension | decomposition `u = Σ u_j ≥ 0` | `‖Σ|Tu_j|‖_q = ‖(Tu_j)‖_(L^q(ℓ¹)) ≤ ‖U‖ ‖u‖_p` | `‖D‖ ≤ ‖U‖` holds | none |
| 2.3 `exists_hilbert_extension`, `gaussianMoment` | `r = 2` both fields; `r = 1`; `p ≤ q` and `p > q` | `c₂ = √2·(Γ(3/2)/√π)^(1/2) = 1` and `Γ(2)^(1/2) = 1`; `c₁ = √(2/π)`, `Γ(3/2)`; factor `1` if `p ≤ q`, `c_p/c_q ≥ 1` otherwise | README and Lean agree | none |
| 2.4 `exists_subquotient_extension`, `exists_interval_lp_isometries` | `K = L = 1`; `p = q`; `q = 2 < p` | `‖U‖ ≤ ‖T‖ ≤ ‖U‖`; hypotheses `1 ≤ p ≤ r ≤ 2`, both fields, in mcnicholl lines 55, 89 | matches source | none |
| 2.5 Gaussian norm | `X = ℝ`; `y = 0`; symmetry `γ₂ ↦ −γ₂` | `γ₁x + γ₂y ~ N(0, x²+y²)` gives the modulus; `c_p‖x‖ ≤ ‖γ₁x+γ₂y‖_p ≤ c_p(‖x‖+‖y‖)` | both bounds hold | none |
| 2.6 `existsUnique_adjoint_extension` | invariant mean on ℓ∞(ℤ); `r = 1`; positive `T`, `r > 1` | N singletons give `N·c ≤ 1`, so `c = 0` while `T1 = 1`; `Σ|T1_(A_n)| ≤ ‖T‖` by signs; partial sums `≤ T1` | example and bound correct | none |
| 3.1 `rieszThorin` | `p₀ = p₁ = ∞`; `M₀ = 0`; equal exponents | `(p⁻¹).toReal = 0` with `1 ≤ p` forces `p = ∞`; `0^(1−θ) = 0` and `Tf = 0` by letting `M₀ → 0` | holds | none |
| 3.2 Clarkson table, `clarkson_mixed_ge_two` | `f = g`; disjoint unit `f, g`; `p = 2`; `p = 1` | `2^p‖f‖^p = 2(2‖f‖^(p′))^(p−1)`; `4 ≤ 2^p`; parallelogram equality; `max ≤ sum` | all four entries hold; pinned library has only the unmixed `p ≥ 2` case | none |
| 3.2 complex isometry | `X₀ = X₁`; `p₁ = ∞` with σ-finite support | the method sees `A₁` only through the closure of `A₀ ∩ A₁`, which has σ-finite support | restriction harmless | none |
| 3.3 mean-norm isometry | simple `f = Σ 1_(A_k) x_k`, dilations `λ_k` | choosing `λ_k` equalises both sums to `Σ m_k n_k^p`; Hölder with exponents `p₀/((1−θ)p)`, `p₁/(θp)` gives the converse | equality of norms holds | C02 (name only) |
| 4.1 `radialClipping_moments` | weak and strong input | `s·B(s, p−s) = Γ(s+1)Γ(p−s)/Γ(p)`; `r∫₀ᵗ u^(r−p−1) = r/(r−p)·t^(r−p)`; `p·B(p−s, s+1) = a`; `1 + p/(r−p) = b` | all four coefficients match | none |
| 4.1 `marcinkiewiczBound`, `marcinkiewicz` | minimise `Pα^(−m) + Qα^n`, `m = p−s`, `n = r−p`; `r = ∞`; `s = 1, r = ∞`; `A_r = 0` | minimum `P^(n/(m+n)) Q^(m/(m+n)) (m+n)/(m^(m/(m+n)) n^(n/(m+n)))` equals Lean `K`; `p′ A₁^(1/p) A_∞^(1/p′)`; `0^θ = 0` | closed form equals the README infimum | none |
| 4.2 `weighted_uncentered_maximal` | `w = 1`; `w = 0`; `w` not locally integrable; `p = ∞` | `p′·(3^d)^(1/p)·1` from §4.1; both sides `0`; `Mw ≡ ∞` makes the right side `∞` or `f = 0` | holds | none |
| 5.1 approximate identities | moving balls; dilation; `f ∈ Lᵖ` | `B(c,r) ⊆ B(x,2r)`, factor `2^d`; mass of `ρ_ε` independent of ε; large balls bounded by `|B|^(−1/p)‖f‖_p` | holds | none |
| 5.2 `schwartzConvolution` and pairing | unfold `compSubConstCLM` (Mathlib, `SchwartzSpace/Basic.lean` line 1059) | test is `y ↦ g(x−y)`; `(ǧ∗φ)(y) = ∫ g(x−y)φ(x)dx`; no sign in the x-derivative | conventions consistent | none |
| 5.3 inverse Fourier image of L¹ | Gaussian; tests vanishing near 0; `p = 1` | `|u(0)| ≤ ‖û‖₁`, so limits vanish at 0; frequency support off 0 gives integral 0 | non-density claims correct; `1 < p` needed | none |
| 6.2 difference quotients | `1_(0,1)` at `p = 1`; ark Theorems 2.2, 2.5 | quotient norm `2` for `|t| ≤ 1`, derivative `δ₀ − δ₁`; source: `1 < p ≤ ∞`, RNP, bound `C` (ark lines 126–129, 208–210) | matches | none |
| 6.3 fractional Sobolev | `d = 0`; `f = f₀ + f₁` | both sides of the translation identity `0`; translation `≤ 2K(‖h‖, f) ≤ 4K`; `min(1,t)‖f‖ ≤ K(t,f)` | holds | C01 |
| 7.1 `fourierBound_dimension`, `fourierBound_lowerExponent` | Gaussian tensor; `p = 1`; `p = 2`; `d = 1`; `a = 1` | `‖e^(−π|x|²)‖_p = p^(−d/(2p))`, ratio `(p^(1/p)/q^(1/q))^(d/2)`; `0^0 = 1`; `θ = p′/a′`, exponent `0` | both directions consistent | none |
| 7.2 `fourier_cube_transference`, `sincLower`, torus comparison | `d = 1` cube transform; `q = 2`; `t = 1/2` | `𝓕f(ξ) = a^(1/q) e^(−πiaξ) sinc(πaξ) P(aξ)`, so `‖𝓕f‖_q^q = ∫₀¹ H_q‖P‖^q`; `2(4/π²)(π²/8) = 1`; `(2/π)^q ≤ C_q ≤ 1` | matches gvn lines 50, 57 | none |
| 7.3 `fourierBound_lp_iff` | `r < p` with N disjoint translates; `r = ∞`; `r = 1` | ratio `N^(1/r − 1/p)`; `p ≤ r ≤ p′` fails for `p > 1` at both ends | iff correct in both directions | none |

- Source locators checked against the text: 7 (Arendt–Kreuter Theorems 2.2, 2.5; McNicholl Theorems 1.2, 2.3; Gijswijt–van Neerven Proposition 0.1 and the comparison inequality of its introduction; Lions–Peetre Definition (1.1)). No locator into *Analysis in Banach Spaces I* could be checked.
- Library links opened: 33 Mathlib links at the pin and 16 Tau Ceti links at the pin, all resolving to the declaration described; 29 Tau Ceti links at `e3093e52`, all resolving there; 2 of the 20 links at the three other commits fetched (the uniform-integrability theorem and the centred weighted maximal estimate with constant `5^n`), both as described.
- Cross-roadmap citations resolved on main: 10 roadmaps, 14 section citations (StochasticCalculus §2.1; BochnerSpaces §§3.1–3.2, 4, 5.2, 7, 8; BanachSpaceTheory §2.3 and B4.0; AmenableGroups §6.1; NoncommutativeIntegration §§2.2–2.5; PDE §§1, 2.1–2.2; SobolevMapsBetweenManifolds §§1.1–1.2; AutomorphicSpectralTheory §0.14; ClassicalApproximationSpaces CA-D07).
- Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: exit 0, 72 warnings, all "declaration uses `sorry`". One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: 0 of 72 theorems closed.
- Signatures: all 101 elaborated types compared with the README statements; 10 definitions drop `[CompleteSpace X]` or `[NormedSpace ℝ X]`, none of which their bodies need. Nothing changed.
- The worker's automatic checks all passed on this head.

Overlap check: read BochnerSpaces, PDE, SobolevMapsBetweenManifolds, SchattenClassesAndSchurMultipliers; nothing shared (PDE §§2.1–2.2 owns the scalar maximal, Marcinkiewicz and Riesz–Thorin theorems, cited here; SobolevMapsBetweenManifolds owns the local first-order class and excludes higher and fractional order; BochnerSpaces lists Fourier type and the differentiability criteria for the RNP as outside its scope).

Source independence: 9 passages compared with 4 sources, none shared; largest share *Analysis in Banach Spaces I*, 36 of 42 locators; its text and contents page could not be read; contents compared through the README's own table of item numbers: Layer 1 ↔ 2.6, Layer 2 ↔ 2.1, Layer 3 ↔ 2.2 and C.3, Layer 4 ↔ 2.2–2.3, Layer 5 ↔ 2.3–2.5, Layer 6 ↔ 2.5, Layer 7 ↔ 2.4; the order differs and Layers 4 and 5 cut across sections: independent.

Research link: Layers 2, 3 and 7 are the extension, interpolation and Fourier-type prerequisites of the UMD, type and cotype theory of Hytönen, van Neerven, Veraar and Weis (2016), which the README's scope section names; §6.2 states Arendt–Kreuter (2016), Theorems 2.2 and 2.5, and §7.2 uses Gijswijt–van Neerven (2026), both read.

## Not verifiable

- Every locator into *Analysis in Banach Spaces I* (all fifteen sampled targets: §§1.1, 1.2, 1.5, 2.1, 2.3, 2.4, 2.6, 3.1, 3.2, 4.1, 5.1, 5.3, 6.3, 7.1, 7.2): the book is behind the publisher's paywall and not in the sources cache; its contents page redirects to a login.
- The authors' errata for p. 115: the host timed out and then refused the connection.
- Eighteen of the twenty Tau Ceti links at `0071c048`, `cb57937e` and `f6a70c1b`: those commits are in no local clone, and only the other two were fetched.
- The three README Lean blocks: they need a Tau Ceti later than the pin, so they were read, not elaborated.

## Source issues

- **Misprint** in Gijswijt–van Neerven (arXiv:2601.15454v2) at Introduction, p. 3, the display after the alternative transference bound: the source says the scalar Fourier-type constant on ℝᵈ is `(p^(1/p)/q^(1/q))` to the power d; it should be the power d/2, as the Gaussian `e^(−π|x|²)` has p-norm `p^(−d/(2p))`; affects nothing.

## For the human reviewers

- Scope: the description says the roadmap is "the subject of Chapter 2 of Volume I" of *Analysis in Banach Spaces*, within a plan to formalise all three volumes; 36 of the README's 42 source locators are items of that chapter and Appendix C.
- Not tested: the text and contents page of *Analysis in Banach Spaces I* could not be read, so wording and arrangement were not compared with it; the arrangement was read only from the README's own table (References).
- Licence: the README's proof routes link two open Tau Ceti pull requests (41769, 43530) and one Mathlib pull request (36595) as proposed interfaces (`[CPR]`, `[SOBPR]`, `[MPR]`).
