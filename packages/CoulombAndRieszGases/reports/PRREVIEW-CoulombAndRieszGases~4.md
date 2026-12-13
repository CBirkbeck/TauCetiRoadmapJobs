# Review of CoulombAndRieszGases (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** Accepted: the two passages changed since the previous review are correct. The two-term expansion of §1.7 is now stated for `m ≥ 3`, which is what the estimate gives (`m = 2` reaches only `μ_θ − f₀` at order `θ⁻¹`), and the Check of §2.2 now states the local rate `β/4` with the neighbourhood shrinking after the limit in `N`, which is what the principle gives. No finding; four small corrections and one format note are carried over unrepaired from the previous review, none blocking, with one question for the author. Three points are left for the human reviewers.

## C01 — In the expansion of §1.7 the constant depends on `m`, and one letter `C` cannot stand both in front of and inside the exponential

Unchanged since the previous review. The list of §1.7 opens with "there is `C` depending only on `V` and `d`" (line 754), and the expansion item (line 780) bounds the error by `Cθ^{(n+γ′)/2}exp(−C log²(θdist(x, ∂Σ)²)) + Cθ^{1+n−m+γ′/2}`. [AS22, Proposition 6.1] gives a constant depending on `V`, `d`, `n`, and its proof ends with constants that depend on `m` ((6.11)); inside the exponential the proof has a small constant, while the prefactor is large, so with a single `C` the factor `exp(−C log²(…))` is a stronger bound than the source proves. Write `C_m θ^{(n+γ′)/2}exp(−log²(θdist(x, ∂Σ)²)/C_m) + C_m θ^{1+n−m+γ′/2}` with `C_m` depending on `V`, `d` and `m`. The sentence added at this head ("for `m ≥ 3` (take `m = 3`, `n = γ′ = 0`)") is unaffected: it uses one value of `m`.

## C02 — The module docstring says the Ginibre bridge lacks a carrier, but the Ginibre matrix law is in the pinned Tau Ceti

Unchanged since the previous review. The last sentence of the docstring's list (`Suggested.lean`, line 37) puts "the bridge to the Ginibre ensemble (§2.2)" among the targets that "lack a carrier at the pinned revisions". What it names as missing, RandomMatrices §5.4's eigenvalue density, is a theorem; the carrier `ginibreComplex` is defined in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin. Move the bridge to the targets left out by choice, with §5.4 named as what its proof uses (or state it).

## C03 — The parenthesis on the Bakry–Émery criterion in §2.4 describes only the case `s ≥ 0`

Unchanged since the previous review. The Poincaré and logarithmic Sobolev item (line 1075) glosses the supplier's theorem as the criterion "for a density vanishing on the boundary of a convex domain". For `−1 ≤ s < 0`, `g(0) = 0`, so the density of the ordered gas is positive on the walls `x_i = x_{i+1}`. The item is unaffected (MarkovDiffusionOperators §9.2 takes any log-concave `h`). Say "for a log-concave density on a convex domain, vanishing on its boundary or not".

## C04 — Two page numbers of [S] are off by one

Unchanged since the previous review. In the Conventions, the hypotheses on `V` are given as "([S], pp. 31, 33, 49, 51)" (line 90): (A5) is displayed at the foot of p. 50, and p. 51 opens with Lemma 2.18. In the same list, "([S, (2.2.3)–(2.2.4)], p. 39)" (line 69): (2.2.4) is on p. 40. Write "pp. 31, 33, 49, 50" and "pp. 39–40".

## N01 — Twenty-two proposed names are still in code font

The "Names" paragraph of the Conventions says which names are declared; the proposed ones (for example `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `IsThermalEquilibrium.density_boundary_layer`) are still typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would settle it at the place of use.

## Questions for the author

- §1.7 and `IsThermalEquilibrium.abs_gasPotential_sub_le` state the bounds for every `θ > 2`, as [S, Theorem 2.2] does. [AS22] uses the kernel `|x|^{2−d}` with `c_d = d(d − 2)|B₁|` ((1.5)), while the README and [S, (1.1.11)] use `|x|^{2−d}/(d − 2)` with `c_d = |S^{d−1}|`; so [AS22]'s `(V, β)` is the README's `((d − 2)V, θ/(d − 2))`, and [AS22, Theorem 1] for `β > 2` covers `θ > 2(d − 2)`. For `d ≥ 4`, is the range `2 < θ ≤ 2(d − 2)` meant to rest on [S]'s statement alone, or on a remark that the threshold in [AS22] is arbitrary (its Lemma 3.3 takes `β ≥ 1`)? What stopped me: checking it needs the proofs of [AS22, §§3–5] reread with a lower threshold, which I did not do.

## Previous findings

The previous review, of `7344e82`, had no finding (no R01). Its small corrections, format note and question, at this head:

- C01 (constants of the expansion) — not repaired: "`Cθ^{(n+γ′)/2}exp(−C log²(θdist(x, ∂Σ)²)) + Cθ^{1+n−m+γ′/2}`" under "`C` depending only on `V` and `d`"; C01 above.
- C02 (Ginibre docstring) — not repaired: "the bridge to the Ginibre ensemble (§2.2) needs RandomMatrices §5.4's eigenvalue density" is still among the missing carriers; C02 above.
- C03 (Bakry–Émery gloss) — not repaired: "for a density vanishing on the boundary of a convex domain"; C03 above.
- C04 (pages of [S]) — not repaired: "pp. 31, 33, 49, 51" and "p. 39"; C04 above.
- C05 (description) — repaired: the sentence asking to review only the second commit is gone; the description reads "Builds on #5419 (RieszPotentialTheory, merged), which it consumes", and RieszPotentialTheory is on main.
- N01 (proposed names in code font) — not repaired; N01 above.
- The question on the range of `θ` for `d ≥ 4` is not answered in the text; asked again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.7 two-term expansion (changed) | `m = 3`, `n = γ′ = 0`; `m = 2`, `n = 0`; `m = 4`, `n = 0` | `μ_θ − f₁`, error `θ^{1+0−3} = θ⁻²`; `μ_θ − f₀`, `θ^{1−2} = θ⁻¹`; `f₂ − f₁ = O(θ⁻²)`, `n = 0 ≤ 2m − 4` | `m ≥ 3` needed and sufficient; `m = 2` sentence true | none |
| 1.7 "well inside `Σ`" (changed) | `dist ≥ θ^{ε−1/2}` | `log²(θ^{2ε}) = 4ε² log²θ`, so the exponential term is `o(θ^{−k})` for every `k` | absorbed in `O(θ⁻²)` | none |
| 1.7 Check `V = |x|²/2` against the changed sentence | `ΔV = d` | `f₀ = f₁ = d/|S^{d−1}| = |B(0,1)|⁻¹`, `Δ log f₀ = 0` | consistent | none |
| 2.2 Check, local rate (changed) | `d = 1`, `s = 0`, `V = x²/4`; translate by `t` | interaction unchanged; `∫((x+t)² − x²)/4 dμ = t²/4`; `t = 1`: `¼`; speed `βN²` gives `β/4` at speed `N²`; `β = 2`: `½` | true | none |
| 2.2 Check, shrinking after the limit (changed) | open `U ∋ ν`, lower semicontinuous rate `I` | `−inf_U I ≤ liminf ≤ limsup ≤ −inf_{Ū} I`; both bounds `→ −I(ν)`; fixed `U` holds a translate with `t < 1`, `t²/4 < ¼` | true | none |
| 2.2 Check against RandomMatrices §9.3 | its `V = x²/2`, rate `(β/2)(E_V − ¾)`; translate by `1` | `∫((x+1)² − x²)/2 dμ = ½`; `(β/2)·½ = β/4` | same value on both sides | none |

The rows for the untouched statements stand as in the previous review, of `7344e82`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 | PDE §§3.2, 5.3, 5.4 | yes | yes | maximum principles, Schauder, De Giorgi–Nash–Moser |
| 2.2 | RandomMatrices §5.4 | yes (this pull request) | yes | `ginibreComplex_eigenvalue_density` |
| 2.2 | LargeDeviations §1.2 | yes (this pull request) | yes | `normalize`, `tendsto_log_measure_univ`, `ae_tendsto_infEDist_zero` |
| 2.2 | LargeDeviations §§1.4–1.5 | yes | yes | weak principle from balls, exponential tightness |
| 2.2 | LargeDeviations §6.2 | yes | yes | `isExponentiallyTight_empiricalLaw` |
| 2.2 (Checks) | RandomMatrices §§9.3, 9.4, 10.3 | yes | yes | `gaussianEnsemble_spectralMeasure_ldp`, speed `(n+1)²`, rate `(β/2)(E_V − ¾)` |

- Source locators checked against the text: [S, (2.5.30)–(2.5.32)], printed p. 55 (S lines 2454–2472): `m ≥ 2`, even `n ≤ 2m − 4`, and the expansion "up to an order dictated by the regularity", which the README's `m ≥ 3` makes precise.
- Cross-roadmap citations resolved: 6 rows, all found at this head; the changes to LargeDeviations, RandomMatrices and MarkovDiffusionOperators since `7344e82` leave every cited section and name in place (LargeDeviations moves its tail limit to a new §4.5, not cited here; MarkovDiffusionOperators §9.2 gains a theorem number for Caffarelli's contraction).
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folders the pull request names.
- Elaboration: `Suggested.lean` is unchanged since `7344e82` and elaborates with `sorry` the only warning (60 theorems); no `set_option`, no `lemma`.
- Automatic checks: only the form check on 22 proposed names in code font (N01), and the note on `import Mathlib`.
- Pull request text: the title and description agree with this head; the two edits of this head change no section, headline or supplier.

Overlap check: read RieszPotentialTheory, LargeDeviations, CapacityAndFinePotentialTheory, LogConcaveFunctionalInequalities, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (and RandomMatrices, MarkovDiffusionOperators); Riesz kernels with `s > 0` without field: RieszPotentialTheory; planar logarithmic equilibrium without field: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (on main), agreements here as Checks; one-dimensional β-ensemble principle: RandomMatrices §9.3; exponential tightness of i.i.d. empirical laws and Sanov's theorem: LargeDeviations §§6.2–6.3; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2; the equilibrium problem with a field, its obstacle problem and the gas: this roadmap. The change adds no object.

Source independence: changed passages only: 2 passages compared with 1 source ([S]), none shared beyond the formula of (2.5.32); largest share [S], 85 of 155 locators; contents not compared again (the change adds, removes or reorders no layer; the previous review found them independent). [BHS] and its table of contents could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures (Theorem 3.3), after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022, Theorem 1); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023, Theorem 2.4). Rests on the README's sources, which the previous review read.

## Not verifiable

- [BHS] (25 locators): a Springer monograph behind a paywall; no legal copy read.
- [L] (5 locators): Springer Grundlehren, not readable; the statements are those RieszPotentialTheory quotes.
- [SZ]: read in its arXiv version; the numbering of the EMS book was not compared.
- [CS07], [Fre72], [Caf98], [PSU], [CSS08], [BGL], García-Zelada: cited for attribution or route; not read.
- [S, (2.5.25)] and [AS22, (1.23)]: the text extraction does not show whether the two sides carry `θ/C` or `θC`.

## Source issues

- **Error** in S at (2.5.23), printed p. 55, and in AS22 at (1.21) and (3.8): the source says the planar tail bound has `log|x|` in the exponent for every `x`; it should be `log max(1, |x|)`, as in the proof's (3.9), the printed bound vanishing at the origin; affects a stated result.
- **Error** in S at (2.5.31), printed p. 55, and in AS22 at (1.29) and (6.4): the source says a norm over the whole droplet is bounded by a quantity depending on the point; it should be a local bound at points at distance at least a multiple of `θ^{−1/2}` from the boundary; affects a stated result.
- **Gap** in S at the proof of Theorem 3.3, Step 3, printed p. 70: the source says Sanov's upper bound on the complement of an entropy sublevel gives exponential tightness; it should use the exponential tightness of i.i.d. empirical laws, that complement being dense with probability one; affects the proof.
- **Error** in S at Theorem 3.3, first item, printed p. 65: the source says the low-temperature principle holds for finite-valued lower semicontinuous potentials; it should assume the potential continuous, since changing it on a null segment changes the rate but not the Gibbs measure; affects a stated result.
- **Error** in S at Example 2.12, printed pp. 34–35: the source says the potential `|x|²` gives the uniform law on the unit disc; it should be `|x|²/2` for the energy (2.0.2), the density being `ΔV/c_d`; affects nothing.

## For the human reviewers

- Not tested: [BHS] carries 25 of 155 locators and neither its text nor its table of contents could be read; wording and arrangement were compared with [S], [AS22] and [DOSW] only.
- Scope and arrangement: the description presents the roadmap as "after Serfaty, *Lectures on Coulomb and Riesz gases* (Chapters 2–3)"; Layers 1 and 2 cover those two chapters, with four sections (§§1.1, 1.5, 2.3, 2.4) that have no counterpart there.
- Sources: the README departs from [S] and [AS22] in places it documents (continuity in Theorem 3.3, the tail and expansion bounds of Theorem 2.2, the tightness step, the constants of (1.1.13), the range `−1 ≤ s < d − 2`); the first four were recomputed in the previous review.
