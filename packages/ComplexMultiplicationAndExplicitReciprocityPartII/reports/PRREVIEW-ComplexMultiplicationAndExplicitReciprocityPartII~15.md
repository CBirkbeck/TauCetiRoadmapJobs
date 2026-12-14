# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. They are §4.2's new clause fixing the regularization of Φ(f) by GrossZagierAndArithmeticHeightsPartII §12.13, and the matching *Needs:* entry. The clause is true: [A] §4.7 defines Φ(f) by Bruinier–Yang 2009, (4.7)–(4.8), which use the same truncated domain, the same unrescaled regulator v^(−s) and the same constant coefficient at s = 0 as §12.13. That normalization is what the constant c_f(0,0)·log(4πe^γ) of §4.2a depends on. No finding. There are three small corrections: the new supplier is missing from the Layer 4 Dependencies and the supplier contracts; five supplier gaps are carried from `main`; and, in untouched text, §4.2 admits a wider class of forms than the source. There are five format notes, one of which settles an open point of the description, and nothing is left for a human to decide.

## C01 — GrossZagierAndArithmeticHeightsPartII §12.13 is cited in §4.2's *Needs:* line but named neither in the Layer 4 Dependencies nor in the supplier contracts

A reader who takes this roadmap's suppliers from the Layer 4 Dependencies (README line 634) or from `## Exact supplier contracts` does not learn that Layer 4 now rests on GrossZagierAndArithmeticHeightsPartII. The Dependencies paragraph ends with OrthogonalSpinGroups, and the contracts have no subsection for that roadmap (their headings run from line 948 to line 1082). The description's bookkeeping paragraph says that Dependencies and supplier contracts name the new sections, which does not hold in this folder.

Would append "; GrossZagierAndArithmeticHeightsPartII §12.13" to the Layer 4 Dependencies, and add a subsection `### From TauCetiRoadmap.GrossZagierAndArithmeticHeightsPartII`. For example: "Consume §12.13, the regularized integral over SL₂(ℤ)∖ℍ of a continuous SL₂(ℤ)-invariant function whose constant term is a finite sum of powers of v plus O(v^(1−ε)). It is the constant coefficient at s = 0 of lim_t ∫_(F_t) F·v^(−s) dμ, with the regulator not rescaled. §4.2 applies it to ⟨f(τ), θ_L(τ, z)⟩."

## C02 — Five supplier gaps are carried from `main`

The README still declares `gap:absolute-hodge-padic-comparison` (AutomorphicBundles §1.3), `gap:narrow-cm-norm-different` (ClassFieldTheory Layer 13, the sign identity χ_E/F(d_F) = (−1)^(g/2)), `gap:etale-order-discriminant` (GlobalNumberFields Layer 11), `gap:quantitative-cm-torus-orbit` (ShimuraVarieties §§4.1–4.6) and `gap:quantitative-siegel-hermitian-reduction` (GeometryOfNumbersAndQuadraticArithmetic §2.7). The same 14 gap tokens stand at the merge base and at this head; this pull request adds none. For each, the repair is to state it in the named supplier as a new section at the end of the named layer and cite it, or to state it here where it is special to this roadmap. Not blocking.

## C03 — Untouched text: §4.2 (README line 505, the clause as it stands on `main`) admits every harmonic weak Maass form, while [A] constructs Φ(f) only for those whose shadow is a cusp form

The clause "For a harmonic weak Maass form f of weight 1−n/2 in the lattice Weil representation" takes its term from QSeriesPartitionsAndMockModularForms §8.3 through the *Needs:* line. There H_k allows exponential growth and polar shadows (its §8.5 Check computes one), and H_k⁺ is the subspace whose shadow is cuspidal. [A] §4.7 (p. 453) takes H_(1−n/2) in the sense of Bruinier–Yang 2009, §3, the space that its sequence (4.7.3) on p. 454 maps onto cusp forms of weight 1+n/2. Bruinier–Yang (arXiv 0807.0502, §3.1) define it by f − P_f = O(e^(−εv)) and note that it is Bruinier–Funke's H⁺. GrossZagierAndArithmeticHeightsPartII §12.12, which proves the integrand regularizable, also assumes H⁺. Would write "a harmonic weak Maass form f ∈ H⁺ of weight 1−n/2 (its shadow a cusp form)". The QSeriesPartitionsAndMockModularForms contract already names both spaces. Not blocking.

## N01 — The rewritten §4.2 paragraph keeps two locators into a text extraction

Line 505 still cites "A line 2487" and "A line 2574". A reader of the published paper cannot resolve them, and "§4.6, p. 452" and "(4.7.4)", p. 454, already stand beside them, so both could be dropped.

## N02 — Untouched text: 64 further extraction-line locators

The same holds for 64 locators of the form "A line N" (and the like for the other sources) across Layers 0–13 and the contracts. Each already has a theorem number or printed page beside it.

## N03 — Untouched text: line numbers after Tau Ceti names in "From Tau Ceti" have drifted

`TauCeti.AlgebraicGeometry.AbelianVariety` is given at line 95 of `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`; at the pin the structure stands at line 78. The names and files suffice.

## N04 — Untouched text: §2.6 could name the declaration that proves Q₀ positive definite

`TauCeti.StarLinearSelf.normForm_posDef` in `TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.lean` states that the norm form is positive definite, which §2.6 uses. An *In Tau Ceti:* line after its statement would record it.

## N05 — §4.2 could identify Φ(f) with the lift of GrossZagierAndArithmeticHeightsPartII §12.12, which settles the open point the description lists

The description says that Φ(f) is not identified with §12.12's lift because the paper fixing its normalization was not read. That paper is Bruinier–Yang 2009, which [A] §4.7 cites for Φ(f). Its theta function (2.4) is v·Σ e(Q(x_(z⊥))τ + Q(x_z)τ̄)·φ(x). Its pairing (3.1) is bilinear. Its (2.9) gives ρ_L(T)φ_μ = e(Q(μ))φ_μ, with inputs of type ρ̄_L. Its regularization (4.8) is that of §12.13. These are exactly §12.12's θ_L, pairing, type ρ_(L⁻) and integral. So on the component of the identity Φ(f) = Φ_L(·, f), and on the other components the same holds for the lattice h·L. If wanted, "Φ(f) is GrossZagierAndArithmeticHeightsPartII §12.12's Φ_L(·, f) on each component" could replace the reference to §12.13 alone.

## Previous findings

- none: the previous report on this folder had no finding. Its remarks on untouched text are N02–N04 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.2 new clause: Φ(f) regularized as in GrossZagierAndArithmeticHeightsPartII §12.13 | [A] §4.7 → Bruinier–Yang (4.7)–(4.8) | Both: F_T = {\|u\|≤1/2, \|τ\|≥1, v≤T}; regulator v^(−s), unrescaled; constant coefficient at s=0 | agree |
| §12.13, F = 1 (normalization anchor) | constant term a₀ = 1, m = 0 | ∫_(F₁)dμ = 2·arcsin(1/2) − 1 = π/3 − 1 ≈ 0.047; plus ∫₁^∞ v^(−2)dv = 1; total π/3 ≈ 1.047, the area | holds |
| §12.13, F = j − 744 | Stokes with (j−744)Ê₂ dτ | constant term of (j−744)E₂ = −24; top edge gives +24 = −(3/π)∫; ∫ = −8π ≈ −25.13 | holds |
| Regulator sensitivity, which §4.2a depends on | a₀ = c·v, regulator (λv)^(−s) | constant coefficient shifts by −c·log λ; λ = 4π shifts Φ by −c_f(0,0)·log 4π, altering c_f(0,0)·log(4πe^γ) | unrescaled regulator needed; Bruinier–Yang's is unrescaled |
| Type and pairing of the integrand | L⋄ = U⊕U⊕⟨1⟩, μ = 1/2, Q(μ) = 1/4 | f exponents in −1/4+ℤ (type ρ̄_L, (L,−Q)); theta exponents in 1/4+ℤ; product in ℤ | invariant; matches README contract and §12.12 ρ_(L⁻) |
| f = 0 | ⟨0, θ⟩ ≡ 0 | a₀ = 0, m = 0, ∫^reg = 0; Z(0) = 0, Φ(0) = 0 | agrees with §4.2's second Check |
| Regularizability at generic z, f ∈ H⁺ | §12.12 constant term | a₀(v) = c⁺(0,0)·v + O(e^(−δv)): α = 1, residue c⁺(0,0), Φ = constant coefficient | in §12.13's class |
| §4.2 metric Check | Q = −x²−y², z = (1, i) | Q(z) = 0; Q(z+z̄) = Q(2,0) = −4 = B(z,z̄); ‖z‖² = 4 | holds |
| §4.2a constant (affected) | [A] Theorem 4.8.1, pp. 454–455 (A line 2585) | n ≥ 3, multiple kf, Ψ(f) in ω^(c_f(0,0)), Φ = −log‖Ψ‖² + c_f(0,0)·log(4πe^γ); README identical | agrees |
| §4.3 (sampled, affected) | [A] Proposition 9.5.1, pp. 522–523 (A line 5642) | source: (1/2d)Σ(h_Falt − h_Col) ≈ [Ê⋄(f):Y]/(4c_f(0,0)·deg_C Y); README: same, coefficient 1/4 | agrees |
| §4.2 input class (C03) | [A] (4.7.3); Bruinier–Yang §3.1; QSeries §8.3 | source: ξ onto cusp forms, f − P_f = O(e^(−εv)) = H⁺; README term via §8.3: H_k ⊋ H_k⁺ | wider than source |
| `relative_class_number_growth`, `distant_cm_isogenies` | elaboration at this head | two `sorry` warnings (lines 50, 72), nothing else; file unchanged since `c5d46a6` | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | GrossZagierAndArithmeticHeightsPartII §12.13 | yes, "12.13 Borcherds regularized integral", added by this pull request at the end of Layer 12 | yes: ∫^reg of a continuous SL₂(ℤ)-invariant regularizable F, unrescaled v^(−s), constant coefficient at s=0 | equals Bruinier–Yang (4.8); not in the Layer 4 Dependencies or contracts (C01) |
| §4.2 | ShimuraVarieties §§6.1–6.2 | yes, 6.1 and 6.2 "Canonical models of Hodge type" | yes | unchanged item |
| §4.2 | AbelianSchemesAndArithmeticModuli §§A4.3, A6.38 | yes, "First de Rham cohomology", "The Hodge line bundle" | yes | this pull request does not touch either section |
| §4.2 | MetaplecticAutomorphicForms Layers 4–7 | yes | yes | unchanged item |
| §4.2 | QSeriesPartitionsAndMockModularForms §§8.3, 8.5 | yes | yes, H_k, H_k⁺, Fourier parts, ξ | class to be named: C03 |
| §4.2 | OrthogonalSpinGroups milestones 1A–1C | yes, under `Completed/` | yes | unchanged item |
| §4.2 | ArakelovGeometryAndAbelianHeights §§1.3, 1.11 | yes | yes | unchanged item |

- Source locators checked against the text: 5 in [A] (§§4.1–4.7, pp. 431–454; §4.6, p. 452; (4.7.4), p. 454; Theorem 4.8.1; Proposition 9.5.1); Bruinier–Yang 2009 (2.4), (2.9), (3.1), §3.1, (4.7)–(4.8), read on arXiv 0807.0502.
- Library declarations opened at the pins: Mathlib `ModularGroup.truncatedFundamentalDomain`, `ModularGroup.isCompact_truncatedFundamentalDomain` (`Mathlib/NumberTheory/Modular.lean`), `UpperHalfPlane.volume_def`, `EisensteinSeries.E2`, `EisensteinSeries.E2_slash_action`, `EisensteinSeries.E2_eq_tsum_cexp`; Tau Ceti `TauCeti.ModularForm.j`, `TauCeti.ModularForm.j_smul_SL2Z`, `TauCeti.StarLinearSelf.normForm_posDef`, `TauCeti.AlgebraicGeometry.AbelianVariety`.
- Cross-roadmap citations resolved: the 7 of §4.2's *Needs:* line (table). This pull request also edits sections this README cites: AbelianSchemesAndArithmeticModuli §§A4.CR.7.2, A6.25, A6.37 and GrossZagierAndArithmeticHeights §6.20a(e). Those edits only add text or change routes; the statements consumed here are unchanged.
- Record: the README at `c5d46a6` against this head differs in 2 lines; no heading, layer or item is removed; 10 layers at both.
- Dependency check: `depcheck: 24 roadmaps, 119 edges, 0 problem(s)`. GrossZagierAndArithmeticHeightsPartII is on `main`, earlier in the merge order, and cites nothing of this roadmap.
- Automatic checks: the worker's run passed every check (a note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. No file outside this pull request's own roadmap folders changed.
- Overlaps: the other open pull request that changes this folder, #5417, merges cleanly with this one. No open pull request drops an id this README cites, and this pull request drops no id.
- Pull request text: its two sentences on this roadmap agree with the head. One of them names the regularization from §12.13; the other is the open point on §12.12, which N05 settles. Its bookkeeping sentence does not hold here (C01).

Overlap check: read ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, ComplexMultiplicationAndExplicitReciprocity (scope sections; none defines a regularized theta integral or lift), GrossZagierAndArithmeticHeights and GrossZagierAndArithmeticHeightsPartII. The Borcherds regularized integral is owned by GrossZagierAndArithmeticHeightsPartII §12.13 (cited) and the Borcherds products over ℚ by GrossZagierAndArithmeticHeights §6.20a(e) (cited); MetaplecticAutomorphicForms §5.8 regularizes a different integral. Nothing else is shared.

Source independence: changed passages only. 2 passages (the new clause of §4.2 and its *Needs:* entry) were compared with 2 sources ([A] §4.7 and Bruinier–Yang 2009 §4). The longest shared run is 4 words, "integral … regularized as in", a stock phrase. The largest share is A, 42 of 80 bracketed locators. No layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018), also proved by Yuan–Zhang (2018). Layers 10–12 give Tsimerman's (2018) Galois-orbit lower bounds for CM points, used for André–Oort for A_g. Layer 13 gives the Pila–Tsimerman CM height bounds used by Masser–Zannier (2020). This rests on the README summary and on A and T as read.

## Not verifiable

- The sampled targets 1.6, 3.7, 3.8, 4.1, 4.4, 4.5, 10.2, 10.3, 11.1, 12.2, 12.4, 12.5, 13.2 and 13.4 lie outside the changed and affected passages; their locators were not reopened in this review of the change.
- Whether [A] §4.7 writes the type of its forms as ω_L or as its conjugate: the extraction drops the overbars (A lines 2537–2541). The README's contract, Bruinier–Yang (2.9) and §12.12 agree on the type of (L, −Q).

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand without the pull request's list of its own folders, flagged the 25 other roadmap folders this pull request revises. Each of them belongs to the pull request and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
