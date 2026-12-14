# Review of CoulombAndRieszGases (pull request #5420 at e2d4d11)

**Verdict:** accepted

**Summary.** Accepted: the one passage changed since the previous review, the interior expansion of §1.7, is correct. Its bound now carries constants `C_m`, `c_m` depending on `V`, `d` and `m`, with a separate small constant inside the exponential, which is what [AS22, (6.11)] proves. No finding; three small corrections and one format note are carried over unrepaired from the previous review, none blocking, with one question for the author. Three points are left for the human reviewers.

## C01 — The module docstring says the Ginibre bridge lacks a carrier, but the Ginibre matrix law is in the pinned Tau Ceti

Unchanged since the previous review. The last sentence of the docstring's list (`Suggested.lean`, line 37) puts "the bridge to the Ginibre ensemble (§2.2)" among the targets that "lack a carrier at the pinned revisions". What it names as missing, RandomMatrices §5.4's eigenvalue density, is a theorem; the carrier `ginibreComplex` is defined in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin. Move the bridge to the targets left out by choice, with §5.4 named as what its proof uses (or state it).

## C02 — The parenthesis on the Bakry–Émery criterion in §2.4 describes only the case `s ≥ 0`

Unchanged since the previous review. The Poincaré and logarithmic Sobolev item (line 1075) glosses the supplier's theorem as the criterion "for a density vanishing on the boundary of a convex domain". For `−1 ≤ s < 0`, `g(0) = 0`, so the density of the ordered gas is positive on the walls `x_i = x_{i+1}`. The item is unaffected (MarkovDiffusionOperators §9.2 takes any log-concave `h`). Say "for a log-concave density on a convex domain, vanishing on its boundary or not".

## C03 — Two page numbers of [S] are off by one

Unchanged since the previous review. In the Conventions, the hypotheses on `V` are given as "([S], pp. 31, 33, 49, 51)" (line 90): (A5) is displayed at the foot of p. 50, and p. 51 opens with Lemma 2.18. In the same list, "([S, (2.2.3)–(2.2.4)], p. 39)" (line 69): (2.2.4) is on p. 40. Write "pp. 31, 33, 49, 50" and "pp. 39–40".

## N01 — Twenty-two proposed names are still in code font

The "Names" paragraph of the Conventions says which names are declared; the proposed ones (for example `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `IsThermalEquilibrium.density_boundary_layer`) are still typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would settle it at the place of use.

## Questions for the author

- §1.7 and `IsThermalEquilibrium.abs_gasPotential_sub_le` state the bounds for every `θ > 2`, as [S, Theorem 2.2] does. [AS22] uses the kernel `|x|^{2−d}` with `c_d = d(d − 2)|B₁|` ((1.5)), while the README and [S, (1.1.11)] use `|x|^{2−d}/(d − 2)` with `c_d = |S^{d−1}|`; so [AS22]'s `(V, β)` is the README's `((d − 2)V, θ/(d − 2))`, and [AS22, Theorem 1] for `β > 2` covers `θ > 2(d − 2)`. For `d ≥ 4`, is the range `2 < θ ≤ 2(d − 2)` meant to rest on [S]'s statement alone, or on a remark that the threshold in [AS22] is arbitrary (its Lemma 3.3 takes `β ≥ 1`)? What stopped me: checking it needs the proofs of [AS22, §§3–5] reread with a lower threshold, which I did not do.

## Previous findings

The previous review, of `e81d409`, had no finding (no R01). Its small corrections, format note and question, at this head:

- C01 (constants of the expansion) — repaired: "`C_mθ^{(n+γ′)/2}exp(−c_m log²(θdist(x, ∂Σ)²)) + C_mθ^{1+n−m+γ′/2}`, with positive constants `C_m, c_m` depending only on `V`, `d` and `m`, and not uniform in `m`"; the opening sentence excepts the expansion from its `C`.
- C02 (Ginibre docstring) — not repaired: "the bridge to the Ginibre ensemble (§2.2) needs RandomMatrices §5.4's eigenvalue density" is still among the missing carriers; C01 above.
- C03 (Bakry–Émery gloss) — not repaired: "for a density vanishing on the boundary of a convex domain"; C02 above.
- C04 (pages of [S]) — not repaired: "pp. 31, 33, 49, 51" and "p. 39"; C03 above.
- N01 (proposed names in code font) — not repaired; N01 above.
- The question on the range of `θ` for `d ≥ 4` is not answered in the text; asked again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.7 expansion bound, constants (changed) | [AS22, (6.11)] against the README's bound; `k = m − 2 − n/2` | source: `C exp(−c log²(βr²)) + Cβ^{−(k+1)}`, "constants which now depend on `m`"; README: `C_m`, `c_m > 0` on `V`, `d`, `m`; `θ^{n/2}·θ^{−(k+1)} = θ^{1+n−m}` | agrees; no longer stronger than the source | none |
| 1.7 bound at the edge of its range | `dist = Kθ^{−1/2}`, `n = γ′ = 0` | `C_m exp(−c_m log²(K²)) + C_mθ^{1−m}`: an `O(1)` bound, no decay claimed at that scale | consistent with the boundary layer | none |
| 1.7 "gives back (2.5.33)" with `c_m` | `dist ≥ θ^{ε−1/2}` | `exp(−4c_mε² log²θ) = θ^{−4c_mε² log θ}`, below every power of `θ` for any `c_m > 0` | uniform bounds follow | none |
| 1.7 "the restriction is needed" with `c_m` | `d = 2`, `V = |x|²/2`, `|x| = 1 − 1/θ`, `m ≥ 2`, `n = γ′ = 0` | `θdist² = 1/θ`; bound `C_m exp(−c_m log²θ) + C_mθ^{1−m} → 0`; `f₀ = 1/π` against `μ_θ(x) ≤ e^{−a²/16}/π` | bound would fail there; restriction needed | none |
| 1.7 two-term expansion, `m = 3` | `n = γ′ = 0`, one value of `m` | error `C₃θ⁻²` plus a term below every power; one fixed `C₃`, so non-uniformity in `m` is harmless | true | none |

The rows for the untouched statements stand as in the previous review, of `e81d409`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 | PDE §§3.2, 5.3, 5.4 | yes (main) | yes | maximum principles; divergence-form Schauder; De Giorgi–Nash–Moser |

- Source locators checked against the text: [AS22, Proposition 6.1 and (6.4)] (AS22 lines 961–964: constant on `V`, `d`, `n`, `β` large depending on `m`), [AS22, (6.11)] (AS22 lines 1057–1062: small constant `c` in the exponential, constants depending on `m`), [S, (2.5.30)–(2.5.31)] (S lines 2454–2462).
- Cross-roadmap citations resolved: 1 row (three sections of PDE on main); the diff adds no citation.
- Dependency check: `depcheck: 25 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folders the pull request names; none outside this folder since `e81d409`.
- Elaboration: `Suggested.lean` is unchanged since `e81d409` and elaborates with `sorry` the only warning (60 theorems); no `set_option`, no `lemma`. The expansion item has no Lean statement (its name is a proposed one), so no signature is touched.
- Automatic checks: only the form check on the proposed names in code font (N01), and the note on `import Mathlib`.
- Pull request text: the title and description agree with this head; the edit changes no section, headline, declaration or supplier.

Overlap check: read RieszPotentialTheory, LargeDeviations, CapacityAndFinePotentialTheory, LogConcaveFunctionalInequalities, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (and RandomMatrices, MarkovDiffusionOperators); Riesz kernels with `s > 0` without field: RieszPotentialTheory; planar logarithmic equilibrium without field: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (on main), agreements here as Checks; one-dimensional β-ensemble principle: RandomMatrices §9.3; exponential tightness of i.i.d. empirical laws and Sanov's theorem: LargeDeviations §§6.2–6.3; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2; the equilibrium problem with a field, its obstacle problem and the gas: this roadmap. The change adds no object.

Source independence: changed passages only: 1 passage compared with 2 sources ([S], [AS22]), none shared beyond the formula of the bound; largest share [S], 85 of 155 locators; contents not compared again (the change adds, removes or reorders no layer; an earlier review found them independent). [BHS] and its table of contents could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures (Theorem 3.3), after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022, Theorem 1); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023, Theorem 2.4). Rests on the README's sources, which an earlier review read.

## Not verifiable

- [BHS] (25 locators): a Springer monograph behind a paywall; no legal copy read.
- [L] (5 locators): Springer Grundlehren, not readable; the statements are those RieszPotentialTheory quotes.
- [SZ]: read in its arXiv version; the numbering of the EMS book was not compared.
- [CS07], [Fre72], [Caf98], [PSU], [CSS08], [BGL], García-Zelada: cited for attribution or route; not read.
- [S, (2.5.25)] and [AS22, (1.23)]: the text extraction does not show whether the two sides carry `θ/C` or `θC`.

## Source issues

- **Error** in S at (2.5.23), printed p. 55, and in AS22 at (1.21) and (3.8): the source says the planar tail bound has `log|x|` in the exponent for every `x`; it should be `log max(1, |x|)`, as in the proof's (3.9), the printed bound vanishing at the origin; affects a stated result.
- **Error** in S at (2.5.31), printed p. 55, and in AS22 at (1.29) and (6.4): the source says a norm over the whole droplet is bounded by a quantity depending on the point; it should be a local bound at points at distance at least a multiple of `θ^{−1/2}` from the boundary; affects a stated result.
- **Misprint** in AS22 at (6.4) and (1.29), and in S at (2.5.31), printed p. 55: the source says one constant stands before and inside the exponential, depending on `V`, `d`, `n`; it should be a small constant inside, as in (6.11), both depending on `m`; affects a stated result.
- **Gap** in S at the proof of Theorem 3.3, Step 3, printed p. 70: the source says Sanov's upper bound on the complement of an entropy sublevel gives exponential tightness; it should use the exponential tightness of i.i.d. empirical laws, that complement being dense with probability one; affects the proof.
- **Error** in S at Theorem 3.3, first item, printed p. 65: the source says the low-temperature principle holds for finite-valued lower semicontinuous potentials; it should assume the potential continuous, since changing it on a null segment changes the rate but not the Gibbs measure; affects a stated result.
- **Error** in S at Example 2.12, printed pp. 34–35: the source says the potential `|x|²` gives the uniform law on the unit disc; it should be `|x|²/2` for the energy (2.0.2), the density being `ΔV/c_d`; affects nothing.

## For the human reviewers

- Not tested: [BHS] carries 25 of 155 locators and neither its text nor its table of contents could be read; wording and arrangement were compared with [S], [AS22] and [DOSW] only.
- Scope and arrangement: the description presents the roadmap as "after Serfaty, *Lectures on Coulomb and Riesz gases* (Chapters 2–3)"; Layers 1 and 2 cover those two chapters, with four sections (§§1.1, 1.5, 2.3, 2.4) that have no counterpart there.
- Sources: the README departs from [S] and [AS22] in places it documents (continuity in Theorem 3.3, the tail and expansion bounds of Theorem 2.2, the tightness step, the constants of (1.1.13), the range `−1 ≤ s < d − 2`); the first four were recomputed in an earlier review.
