# Review of BernoulliConvolutions (pull request #10163 at 7d0118a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated theorem, formula, proof route and Check was recomputed (moments, the Viète product, the Erdős, Garsia and Jessen–Wintner routes, the three transversality double zeros, the cover of `(1/2, 1)`) and none failed; the supplier sections and pinned declarations exist and state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are seven small corrections and two format notes, none blocking; the main ones are a pull-request description written for an earlier layer layout and Lean statements whose conclusions differ from the README bullet of the same name. Left to a human: most primary sources could not be opened, so their theorem numbers are unconfirmed and the arrangement was not compared with the survey cited most.

## C01 — The pull request's description describes a different layer layout, a theorem and a supplier that the head does not have

A reader of the description expects content the folder lacks. It places the Jessen–Wintner dichotomy in Layer 0 and the `λ = 2^{-1/k}` case in Layer 1, calls Erdős's theorem Layer 2 and Garsia's Layer 3, and says Layer 2 proves "Salem's converse (1944) that `ν̂_λ(ξ) → 0` for all non-Pisot `λ`"; the head has Jessen–Wintner and `2^{-1/k}` in Layer 2, Erdős in Layer 3, Garsia and Solomyak in Layer 4, and states no theorem of Salem anywhere. It evaluates the characteristic function at `2 π λ⁻ⁿ`, the README at `π θᵏ` (no `2π` in Mathlib's `charFun`). It names `ProbabilisticAndMetricNumberTheory` (§§1.1, 1.5) as a supplier; the README cites only FractalGeometry and ClassicalArithmeticCompletion. It gives the transversality ranges as `[1/2, 0.71]` and `(0.71, 1)`; the README uses `(1/2, 0.649)`, `(2^{-2/3}, 0.71)` and `(2^{-1/2}, 1)`.

Rewrite the layer bullets from the README's own guide to the layers (lines 55–61), drop the Salem clause and the third supplier, and write `π θᵏ`.

## C02 — "The entire classical and modern structure theory" is more than the roadmap builds

The last sentence of the first Summary paragraph (line 14) says the roadmap "builds the entire classical and modern structure theory of Bernoulli convolutions", while Scope and ownership (lines 448–451) puts the entropy and dimension theory of Hochman, Shmerkin and Varjú outside it, and Salem's decay theorem and Erdős's 1940 result near `λ = 1` are not stated. Say what is built: the classical theory through Solomyak's almost-everywhere theorem.

## C03 — Four Lean statements carry other conclusions than the README bullet of the same name

A prose statement cannot be matched to its formal one. `bernoulliConv_moments` in the README (lines 108–112) lists symmetry, variance, fourth moment and kurtosis; the Lean states mean zero, variance and fourth moment. `bernoulliConv_absolutelyContinuous_root_half` in the README (lines 234–238) is for every `k ≥ 1` with a bounded compactly supported density and, for `k ≥ 2`, a `C^{k-2}` one; the Lean assumes `2 ≤ k` and gives only the `C^{k-2}` density. `bernoulliConv_twoThirds_summary` in the README (lines 399–404) includes kurtosis `29/13`, normalized mean `1/2` and pure type; the Lean omits them. `erdos_pisot_singular` in the Lean also carries the non-decay clause that the README gives to a separate bullet. Each Lean statement is true; say in each README bullet which clauses the Lean statement carries, or align the lists.

## C04 — The `λ = 2/3` summary and the golden-ratio statement are instances of the general theorems

`bernoulliConv_twoThirds_summary` is the support dichotomy, non-atomicity and moment formulas evaluated at `r = 2/3` (the values of the Check of 0.1), and `bernoulliConv_goldenRatio_singular` is `erdos_pisot_singular` at `r = (√5 − 1)/2` with `TauCeti.isPisot_goldenRatio`. As targets they ask an implementer for nothing beyond the theorems they instantiate. Mark both in their docstrings as sanity checks of the general statements, or keep them in the README as Checks only.

## C05 — `fairCoin` restates a measure the pinned libraries already have

Mathlib's `ProbabilityTheory.bernoulliMeasure x y p` (`Mathlib/Probability/Distributions/Bernoulli.lean`) gives mass `p` to `x` and `1 − p` to `y`, and Tau Ceti's `TauCeti.Probability.rademacherMeasure` (`TauCeti/Probability/Distributions/Rademacher/Basic.lean`) is its instance on `{−1, 1} ⊂ ℝ`, the law SeriesOfIndependentRandomVariables works with. `fairCoin` is `bernoulliMeasure true false ⟨1/2, _⟩` written out. Defining it through the library's measure (or the signs directly through the Rademacher law) would bring the library's API and the neighbouring roadmap's lemmas with it; the Conventions would then name the declaration under "From Mathlib" or "From Tau Ceti".

## C06 — Several targets cite a paper with no place in it

In 0.2 and 1.1 "Kershner–Wintner 1935", in 2.2 "Wintner 1935", in 3.1 "Erdős 1939" and in 4.2–4.3 "Solomyak 1995" are cited without a theorem, section or page, so a reader cannot find the statement relied on; the other targets give one (Jessen–Wintner Theorem 35, Garsia Theorem 1.8, Peres–Solomyak Theorem 1.1). Add the theorem or section number of each, as the papers print them.

## C07 — Two supplier citations describe the cited section by something it does not say

In 3.1 (line 255) `TauCeti.IsPisot` is said to be "discharging ClassicalArithmeticCompletion §6.1": the declaration realises that section's definition, and "discharging" has no meaning a reader can check. In the supplier contracts (line 505) §6.47 is glossed as `∑ dist(θᵐ, ℤ)² < ∞`; that section states the stronger geometric bound `|θⁿ − Tr(θⁿ)| ≤ (d − 1)ρⁿ`, which is what the route of 3.1 uses. Write "the definition of ClassicalArithmeticCompletion §6.1" and gloss §6.47 by its bound.

## N01 — Seven names in code font are declared nowhere

The decimation identity of 2.2 (`bernoulliConv_pow_convolution`), the non-decay bullet of 3.1, the separation lemma of 4.1, and the series `diffSeries` with the three transversality statements of 4.2 carry backticked names that `Suggested.lean` does not declare, so a reader cannot tell a proposed name from a declaration. State them in prose as proposed names.

## N02 — The second Check of 4.3 credits the wrong theorem

That Pisot reciprocals lie in the exceptional set is Erdős's theorem (3.1), not a consequence of Solomyak's; as a consistency check it would read "the exceptional set of 4.3 is nonempty: it contains the countably many Pisot reciprocals of 3.1".

## Questions for the author

- The Check of 4.2 gives `≈ 0.6685` as the least double zero of power series with coefficients in `{−1, 0, 1}`. Which source states this value? None of the README's references that could be opened does, and it was not recomputed here (the value `0.64914` for `[−1, 1]` coefficients was).
- Is the continuity of `ν_λ` (0.2) in Kershner–Wintner, or in Jessen–Wintner's Theorem 35 together with the pure-type law? The papers could not be opened.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.1 moments | general `λ`; `λ = 1/2`, `2/3` | `Σλ^{2n} = (1−λ²)⁻¹`; `3(Σλ^{2n})² − 2Σλ^{4n}`; `1/2`: `4/3`, `16/5`, `9/5`; `2/3`: `9/5`, `2349/325`, `29/13` | agree |
| 0.1 unit normalization | `b = (ε+1)/2` | `Y = ((1−λ)/2)X + 1/2`; variance at `2/3`: `(1/6)²·9/5 = 1/20` | agree |
| 0.1 self-similarity and uniqueness | all Borel probability `μ` | `φ(t) = cos(t)φ(λt)` iterates to `∏cos(λⁿt)`; Tau Ceti `existsUnique_isSelfSimilarMeasure` needs complete nonempty `X` only | true |
| 0.1 refinement operator | density of `(T_±)_*` | `(2λ)⁻¹(g((x−1)/λ) + g((x+1)/λ))`; unit maps `λx`, `λx + (1−λ)` | agree |
| 0.2 characteristic function | `t = 0`; `λ = 1/2` | `1`; `cos t · sin t / t = sin(2t)/(2t)` = transform of uniform on `[−2, 2]` | agree |
| 0.2 continuity route | max and min of the finite set of heaviest atoms | `x₀ ≤ −(1−λ)⁻¹ < 0 < (1−λ)⁻¹ ≤ x₁ ≤ x₀` | contradiction holds |
| 1.1 support, `λ = 1/2`, Cantor regime | `λ = 1/3`, `1/2`, `2/3` | `T₊K` and `T₋K` disjoint iff `λ < 1/2`; unit law at `1/3` is `Σ 2bₙ3^{−n−1}`; at `1/2` binary digits | agree; FractalGeometry §5.1 has `0 < c ≤ 1/2` |
| 2.1 pure type | tail invariance | prefix minus `c_N` is `Σ_{n<N}(εₙ−1)λⁿ ∈ D`; `ν_λ(E') = ν_s(ℝ) ∈ {0,1}` | route sound |
| 2.2 roots of `1/2` | `k = 1, 2, 3` | uniform; trapezoid (`C⁰`); quadratic spline (`C¹`); Lean has `2 ≤ k`, elaborated exponent `↑k − 2` | agree |
| 3.1 Erdős | `θ` Pisot in `(1,2)`; `θ = 2`; `θ₀` | product splits as `∏_{m≤k}|cos πθᵐ|·∏_{j≥1}|cos πλʲ|`; `θʲ = 2` gives conjugates of modulus `2^{1/j} > 1`; `θ₀⁻¹ ≈ 0.7549` | true; `λ = 1/2` excluded as stated |
| 4.1 Garsia | `√2`, `3/2`, golden ratio, root of `X³−X²−2` | `|s(u)−s(v)| ≥ 4C⁻¹2⁻ⁿ`; cover bound `(2/c)|I| + 2·2⁻ⁿ`; cubic root `≈ 1.6956`, other conjugates modulus `≈ 1.086` | true; examples and non-examples as stated |
| 4.2 transversality | the three barriers | double zeros `0.649138` (`c = 0.087529`), `0.716202` (`c = 0.855952`), `0.769875` (`c = −0.395116`); at `0.71`: `h = 0.00067, h' = −0.214` and `h = 0.079, h' = −2.19` | README values confirmed |
| 4.3 Solomyak | cover of `(1/2, 1)` | `2^{−2/3} = 0.62996 < 0.649`; `2^{−1/2} = 0.70711 < 0.71`; `0.71³ = 0.358 < 1/2`; `2^{−1/(k+1)} < 2^{−1/(2k)}` iff `k > 1` | cover complete |
| 4.3 benchmark at `2/3` | Lean clauses | supports `[−3, 3]`, `[0, 1]`; `9/5`; `2349/325`; `1/20` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FractalGeometry §§1.4–1.5 | yes, on main | yes | coding map; unique self-similar measure among all Borel probability measures |
| 1.1 | FractalGeometry §§1.3, 4.3, 5.1 | yes, on main | yes | unique attractor; disjoint images give `dimH = s`; `dimH_symmetricCantor` for `0 < c ≤ 1/2` |
| 3.1 | ClassicalArithmeticCompletion §6.47 | yes, on main | yes | `|θⁿ − Tr(θⁿ)| ≤ (d − 1)ρⁿ` |

- Source locators checked against the text: 5 statements against Var18 (Erdős's theorem, line 66; Wintner's examples, line 122; Garsia's theorem and examples, lines 140–143; Solomyak's theorem, line 183; pure type, line 25); the README's own numbered locators could not be opened (below).
- Library declarations opened at the pin: 15 (`Measure.infinitePi`, `charFun`, `Measure.support`, `haveLebesgueDecomposition_spec`, `measure_zero_or_one_of_measurableSet_limsup_atTop`, `lintegral_liminf_le`, `Besicovitch.vitaliFamily`, `VitaliFamily.ae_tendsto_rnDeriv`, `VitaliFamily.ae_eventually_measure_zero_of_singular`, `Real.tendsto_integral_exp_smul_cocompact`, `TauCeti.IsPisot`, `TauCeti.isPisot_goldenRatio`, `TauCeti.IFS.existsUnique_isSelfSimilarMeasure`, `TauCeti.IFS.IsAttractor.dimH_eq_of_disjoint`, `TauCeti.lintegral_Lp_lintegral_le`); all exist under the names cited. `infinitePi` is total (zero unless every factor is a probability measure), so `bernoulliSeqMeasure` needs no instance.
- Cross-roadmap citations resolved: 5 sections of FractalGeometry, 3 of ClassicalArithmeticCompletion (§§6.1, 6.47, 6.48), all on main.
- Automatic checks: dependency check `depcheck: 166 roadmaps, 1151 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; the one failing form check is N01.
- Elaboration: `Suggested.lean` elaborates at the pins, exit 0, 15 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the 21 elaborated signatures were compared with the README (C03). Padding decided by reading: no theorem closes from the library in one step, since nothing at the pins mentions these measures (C04 for the two instances).
- Overlap check: read FractalGeometry, DimensionOfMeasuresAndDigitSets, ProjectionsSlicesAndKakeya; nothing shared (FractalGeometry puts self-similar measures with overlaps outside itself; a search of all open heads and main for Bernoulli convolutions finds only this folder and an exclusion in FractionalPartsOfRationalPowers).
- Downstream use: Solomyak's theorem, 5 clauses: `ν_λ` → 0.1; almost every `λ ∈ (1/2, 1)` → Mathlib `volume.restrict`; `L²` density → Mathlib `MemLp`, `withDensity`; transversality → 4.2; convolution step → 2.2 and `TauCeti.lintegral_Lp_lintegral_le`. Downstream use: Erdős's theorem, 4 clauses: `ν_λ` → 0.1; Pisot → `TauCeti.IsPisot`; near-integer powers → ClassicalArithmeticCompletion §6.47; pure type → 2.1.
- Filed text: none found.

Source independence: 5 passages compared with 1 source (Var18), none shared; largest share Peres–Schlag–Solomyak 2000, 4 of 8 numbered locators; its contents could not be read, so the arrangement was not compared with it.

Research link: the headline targets are the theorems of Erdős (1939), Garsia (1962) and Solomyak (1995) that Varjú's survey (2016 preprint, read) presents as the base of the current work of Hochman, Shmerkin and Varjú on dimension and absolute continuity; rests on that survey, §§1–2.

Scope: mainstream mathematics — Jessen–Wintner, Trans. AMS 38 (1935); Erdős, Amer. J. Math. 61 (1939); Garsia, Trans. AMS 102 (1962); Solomyak, Ann. of Math. 142 (1995); Peres–Solomyak, Math. Res. Lett. 3 (1996). Venues read from Varjú's bibliography and the DOIs' publisher hosts; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Jessen–Wintner 1935, Theorem 35 (2.1): the publisher's host refused the request; the statement is confirmed by Var18 line 25, the theorem number is not.
- Garsia 1962, Theorem 1.8 (4.1): same host; statement confirmed by Var18 line 140, the number is not.
- Peres–Solomyak 1996, Theorem 1.1 and §§2–3 (4.2, 4.3): the publisher's host refused the request.
- Peres–Schlag–Solomyak 2000, §§2, 3, 4 and Theorem 2.1 (1.1, 3.1, 4.1, 4.3): paywalled; no author-page copy the sources service accepts.
- Solomyak 1995, Erdős 1939, Kershner–Wintner 1935, Wintner 1935: paywalled archive; cited without locators (C06).
- The value `≈ 0.6685` in the Check of 4.2 and the remark in 4.3 that absolute continuity at `λ = 2/3` is open: no source opened states either.

## Source issues

- none

## For the human reviewers

- Not tested: Peres–Schlag–Solomyak 2000 carries the largest share of numbered locators (4 of 8) and neither its text nor its table of contents could be read; the wording and arrangement checks were not made against it.
- Locators unconfirmed: the theorem numbers "Theorem 35" (Jessen–Wintner), "Theorem 1.8" (Garsia), "Theorem 1.1" (Peres–Solomyak) and "Theorem 2.1" (Peres–Schlag–Solomyak) were not checked against the papers.
