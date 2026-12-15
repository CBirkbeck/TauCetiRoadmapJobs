# Review of KontorovichLebedevTransform (pull request #6135 at e48f169)

**Verdict:** accepted

**Summary.** Accepted: the inversion theorem of the Lebedev–Skalskaya transform (8.1) is now stated for `0 < ν < 1/2`, the range its route supports, and the two new Checks were recomputed and agree. There is one small correction (at `ν = 0` the norm limit fails for `p = 1` only, so the sentence on where the printed range fails says slightly too much) and no format note. The human reviewers are left the unread books, among them the page of Yakubovich on which the README now reports an error.

## C01 — At `ν = 0` the norm limit fails for `p = 1`, not for every `p`

The Inversion bullet of 8.1 (README line 622), the docstring of `tendsto_lebedevSkalskayaRegularizedInverse` and the pull request's "Source issues found" each say "the norm limit fails for `−1 < ν ≤ 0`". For `−1 < ν < 0` that holds for every `p ≥ 1`: with `f(y) = y 1_{(0,1)}(y)` the regularized inverse is of order `x^ε` at `0` and `∫₀ x^{(ε+ν)p−1} dx = ∞` for `ε ≤ −ν`. At `ν = 0` the same `f` gives failure for `p = 1` only, which is the case the Check computes. For `p = 2` the norm of `I^{Re}_ε 𝓚^{Re} f − f` in `L_{0,2}` is `0.2842`, `0.1358`, `0.0689`, `0.0437` at `ε = 0.1, 0.02, 0.005, 0.002`, decreasing like `ε^{1/2}`; and in the variable `u = −log x` the tail operator is `g ↦ ε e^{−εu} ∫₀^u g`, bounded on `L^p(du)` uniformly in `ε` for `p > 1` by Hardy's inequality (`ε u e^{−εu} ≤ 1/e`). The wording of the previous review of this folder had the same imprecision.

A reader would take `ν = 0`, `p > 1` to be refuted, which the Checks do not show. Writing "fails for `−1 < ν < 0`, and at `ν = 0` for `p = 1`" in the three places, and "(`ν = 0`, `p = 1`)" in the second sentence of the negative-control Check, makes them exact. The stated theorem (`0 < ν < 1/2`) is not affected.

## Previous findings

- R01 — repaired: "for `0 < ν < 1/2`, `p ≥ 1` and `f ∈ L_{ν,p}`, `I^{Re}_ε 𝓚^{Re} f → f` in `L_{ν,p}` and almost everywhere"; `(hν₀ : 0 < ν)` in Lean; the `𝓚^{Im}` bullet and the route follow; negative-control Check added (see C01 for its wording at `ν = 0`).
- N01 — repaired: the `*Needs:*` lines of 2.1, 5.2 and 8.1 list SpecialFunctionsBessel §2.2 and Tau Ceti's Minkowski and maximal-function files; both files and `TauCeti.lintegral_Lp_lintegral_le` exist at the pin.
- N02 — repaired: "phases `h(r) = r ± T α(r)`", "`|h″| ≍ 1/T`", "`|h′|` is bounded below".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.1 inversion, range `0 < ν < 1/2` | `f = y·1_{(0,1)}` in `L_{1/4,1}`, `ε = 0.1, 0.05, 0.02, 0.01` | norm of `I f − f`: `0.31155`, `0.20450`, `0.10687`, `0.06262`; README `0.3116`, `0.2045`, `0.1069`, `0.0626` | agrees, tends to `0` | none |
| 8.1 negative control, `ν = −1/2`, `p = 1` | closed form at `ε = 0.1`, `x = 10⁻², 10⁻³, 10⁻⁴`; limit constant | `0.032882`, `0.020202`, `0.015499` (README the same); `≈ 0.03876 x^{0.1}` with `∫₀¹(K_0+K_1)y dy = 1.21958` | agrees; norm `∞` for `ε ≤ 1/2` | none |
| 8.1 negative control, `ν = 0` | same `f`; `p = 1` at `ε = 0.1, 0.02, 0.005`; `p = 2` at `ε = 0.1, 0.02, 0.005, 0.002` | `p = 1`: `0.5750`, `0.4640`, `0.4159`, limit `≥ 1.21958/π − δ > 0`; `p = 2`: `0.2842`, `0.1358`, `0.0689`, `0.0437` | fails for `p = 1`, holds for `p = 2` | C01 |
| 8.1 route: kernel bound and masses | `sup z K_1(z)`, `sup z K_0(z)`; mass of `(sin ε/π)(1+t)t^{−ν}/r²` at `ν = 1/4`; at `ν = 0` cut at `T` | `0.99974` (`→ 1` at `0`), `0.46651`; `1.0486`, `1.0050`, `1.0005` at `ε = 0.1, 0.01, 0.001`; `ν = 0`: `1.151`, `1.371`, `1.810` at `T = 10³, 10⁶, 10¹²` | agrees: mass `→ 1` for `ν > 0`, log-divergent at `ν = 0` | none |
| 8.1 route: `x^ε` for `x > 1` | `r ≥ sin 2ε` (or `≥ 1`); `x^ε (xr) K_1(xr) ≤ r^{−ε} sup z^{1+ε}K_1(z)` | `(sin 2ε)^{−ε} → 1`; `sup z^{1+ε}K_1` finite | agrees | none |
| `tendsto_lebedevSkalskayaRegularizedInverse` (Lean) | binders against README | `(hν₀ : 0 < ν) (hν : ν < 1/2) (hp : 1 ≤ p)`, measure `powerMeasure (ν p − 1)`; README `0 < ν < 1/2`, `p ≥ 1`, `L_{ν,p}` | same generality | none |

The rows for the untouched statements stand as in the previous review, of `307fe63`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SpecialFunctionsBessel §2.2 | yes (main) | yes | leading behaviour at `0`, DLMF 10.30.1–10.30.3; `K_0(z) ∼ −ln z` |
| 5.1 | SpecialFunctionsBessel §1.4 | yes (main) | yes | DLMF 10.27.8 (`K_ν(z) = ½πi e^{νπi/2} H⁽¹⁾_ν(iz)`, `ph z ≤ π/2`) and 10.4.1–10.4.8, which include 10.4.4 |
| 5.1 | SpecialFunctionsBessel §2.2 | yes (main) | yes | 10.30.3 along `𝓝[slitPlane] 0` gives the logarithmic bound on `K_0` near `0`; continuity covers the rest of the closed half unit disc minus `0` |
| 5.1 | SpecialFunctionsBessel §5.1 | yes (main) | yes | Bessel's integral 10.9.1–10.9.2 bounds `J_0` by `1` in absolute value on the real axis; 10.32.9 gives agreement of `K_ν` with the cosh form on `(0, ∞)` |
| 5.1 | SpecialFunctionsBessel §6.1 | yes (main) | yes | `K_ν` expansion in the sector of half-angle `π − δ` with `N = 0` gives `K_0(z) = O(z^{−1/2})` at infinity in `Re z ≥ 0` |
| 5.1 | SpecialFunctionsBessel §6.2 | yes (main) | yes | 10.17.3 for `J_ν` in the sector of half-angle `π − δ`: `J_0(r) = O(r^{−1/2})`, and `J_1` leading term with remainder `O(r^{−3/2})` |
| 5.1 | AnalyticNumberTheoryPartIII §7.3 | yes (main) | yes | two-sided Laplace form: `h = e^{−cu} g` integrable, `g` of bounded variation near `u₀`; at `c = 0`, `u₀ = 0` the limit is `(g(0⁻) + g(0⁺))/2` |
| 5.2 | SpecialFunctionsBessel §2.2 | yes (main) | yes | same; small-argument behaviour of `K_0`, `K_1` |
| 8.1 | SpecialFunctionsBessel §2.2 | yes (main) | yes | same |

- Source locators checked against the text: 0 new (the diff adds one locator, Yakubovich p. 178, not readable).
- Library declarations opened at the pin: `TauCeti.lintegral_Lp_lintegral_le` (`TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean`, `1 ≤ p`, s-finite measures, a.e.-measurable kernel) and `TauCeti.maximalFunction` with its API (`TauCeti/MeasureTheory/Integral/MaximalFunction.lean`).
- Cross-roadmap citations resolved: 9 rows above; MehlerFockAndOtherIndexTransforms (open) read as the consumer the README now names: it cites this roadmap's §§1.1, 1.2 and 2.1, as the new sentence says.
- Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings, the `#check` output and nothing else; the changed signature was compared with the README.
- Nothing outside the folder is changed by the pull request.
- Pull request text: the description states the new range, the correction and the two added Tau Ceti modules; 22 Lean-named theorems as counted.

Overlap check: read MehlerFockAndOtherIndexTransforms, FourierCosineSineAndHankelTransforms, MellinTransformOnWeightedSpaces, SpecialFunctionsBessel; `K_{iτ}` and the transform are owned here (MehlerFock consumes them and owns the Mehler–Fock and other index transforms, SpecialFunctionsBessel lists the transform as outside it), the Mellin transform of `K_ν` by SpecialFunctionsBessel §11.4, cosine inversion by FourierCosineSineAndHankelTransforms §1.2; nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources (the added route and Checks of 8.1 cite Yakubovich p. 178, not readable; their content is the roadmap's own estimate); largest share Yakubovich, 31 of 71 locators as before; neither text nor table of contents could be read; the diff adds, removes and reorders no layer.

Research link: Lebedev's inversion theorem (5.1) is the transform pair DLMF 10.43.30–10.43.31, which cites Lebedev (1965); Layers 2, 5.2, 6 and 8 are the `L_{ν,p}` and `L²` theory the README attributes to Yakubovich (1996); the open roadmap MehlerFockAndOtherIndexTransforms uses Layers 1–2. Rests on the README and DLMF §10.43.

## Not verifiable

- Yakubovich, *Index Transforms* (1996), p. 178: that Theorem 6.3 prints `−1 < ν < 1/2`, and that its proof uses a bound `|R̂(x, t, ε)| < C` with a factor `1 + cos 2ε + t sin 2ε`; the book is not legally readable, so these two sentences about the source rest on the author. That the range `−1 < ν < 0` (and `ν = 0`, `p = 1`) fails for the transform as defined here is computed above.
- The other locators of Yakubovich, Sneddon, Lebedev, Oberhettinger and Davies: unverified, as in the previous review.

Automatic checks set aside as false positives: the section comment "Mathlib and Tau Ceti suppliers named in the README" of `Suggested.lean` was reported as having no declaration under it; it heads the `#check` lines that pin library declarations.

## Source issues

- none

## For the human reviewers

- Not tested: Yakubovich's *Index Transforms* has the largest share of the locators (31 of 71) and Sneddon the next (27); neither text nor table of contents was readable, so wording and arrangement were not compared with them.
- Licence: the README's "Prior formalization" section says the author's project lean-SFIT (Apache 2.0, commit `33d8c89`) states the same targets; `Suggested.lean` was not compared with it.
- Not tested: README 8.1 and the description report an error in Yakubovich, Theorem 6.3, p. 178 (range `−1 < ν < 1/2`, bound on `R̂`). The mathematics was recomputed; what the page prints was not read, so no errata entry is recorded.
