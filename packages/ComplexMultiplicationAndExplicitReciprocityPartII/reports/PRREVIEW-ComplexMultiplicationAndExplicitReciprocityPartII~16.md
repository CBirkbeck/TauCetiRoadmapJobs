# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `c50442c`. They are §4.2's clause fixing the regularization of Φ(f) by GrossZagierAndArithmeticHeights §6.19a, the matching *Needs:* entry, and one sentence in the supplier contract; all three were checked against §6.19a as this pull request adds it and against [A] §4.7 with Bruinier–Yang 2009, (4.7)–(4.8), and the clause is true (same truncated domain, unrescaled regulator v^(−s), constant coefficient at s = 0). No finding. There are three small corrections (the Layer 4 Dependencies do not name §6.19a; five supplier gaps carried from `main`; in untouched text, §4.2 admits a wider class of forms than the source) and five format notes, none blocking, and nothing is left for a human to decide.

## C01 — The Layer 4 Dependencies cite GrossZagierAndArithmeticHeights §6.20a(e)–(f) but not §6.19a, which §4.2 now needs

A reader who takes Layer 4's suppliers from its Dependencies paragraph (README line 634) sees "GrossZagierAndArithmeticHeights §6.20a(e)–(f)" and does not learn that §4.2 rests on §6.19a as well; the *Needs:* line of §4.2 (line 521) and the supplier contract (line 1076) both name it. Would write "GrossZagierAndArithmeticHeights §§6.19a, 6.20a(e)–(f)" there.

## C02 — Five supplier gaps are carried from `main`

The README still declares `gap:absolute-hodge-padic-comparison` (AutomorphicBundles §1.3), `gap:narrow-cm-norm-different` (ClassFieldTheory Layer 13), `gap:etale-order-discriminant` (GlobalNumberFields Layer 11), `gap:quantitative-cm-torus-orbit` (ShimuraVarieties §§4.1–4.6) and `gap:quantitative-siegel-hermitian-reduction` (GeometryOfNumbersAndQuadraticArithmetic §2.7). The same 14 gap tokens stand at the merge base and at this head; this pull request adds none. For each, the repair is to state it in the named supplier as a new section at the end of the named layer and cite it, or to state it here where it is special to this roadmap. Not blocking.

## C03 — Untouched text: §4.2 (README line 505, the clause as it stands on `main`) admits every harmonic weak Maass form, while [A] and the cited supplier construct the lift only for those whose shadow is a cusp form

The clause "For a harmonic weak Maass form f of weight 1−n/2 in the lattice Weil representation" takes its term from QSeriesPartitionsAndMockModularForms §8.3, where H_k allows polar shadows and H_k⁺ is the subspace with cuspidal shadow. [A] §4.7 (pp. 453–454) takes the space in the sense of Bruinier–Yang 2009, §3, which its sequence (4.7.3) maps onto cusp forms of weight 1+n/2 (A lines 2541–2549); that is H⁺. GrossZagierAndArithmeticHeights §6.19b, which proves the integrand regularizable in the sense of §6.19a, also assumes H⁺. Would write "a harmonic weak Maass form f ∈ H⁺ of weight 1−n/2 (its shadow a cusp form)". Not blocking.

## N01 — The rewritten §4.2 paragraph keeps two locators into a text extraction

Line 505 still cites "A line 2487" and "A line 2574". A reader of the published paper cannot resolve them; "§4.6, p. 452" and "(4.7.4)", p. 454, already stand beside them, so both could be dropped.

## N02 — Untouched text: 64 further extraction-line locators

The same holds for the 64 other locators of the form "A line N" (and the like for the other sources) across the layers and the contracts.

## N03 — Untouched text: line numbers after Tau Ceti names in "From Tau Ceti" have drifted

Line 962 gives `TauCeti.AlgebraicGeometry.AbelianVariety` at line 95 of `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`; at the pin the structure stands at line 78. The names and files suffice.

## N04 — Untouched text: §2.6 could name the declaration that proves Q₀ positive definite

`TauCeti.StarLinearSelf.normForm_posDef` in `TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.lean` states that the norm form is positive definite, which §2.6 uses; the README does not name it. An *In Tau Ceti:* line after the statement would record it.

## N05 — §4.2 could identify Φ(f) with the lift of GrossZagierAndArithmeticHeights §6.19b, which settles the open point the description lists

The description says Φ(f) "is not identified with the lift of GrossZagierAndArithmeticHeights §6.19b, as the paper fixing its normalization was not opened". That paper is Bruinier–Yang 2009, which [A] §4.7 cites for Φ(f) (A line 2572). Its theta function (2.4), bilinear pairing (3.1), type ((2.9): ρ_L(T)φ_μ = e(Q(μ))φ_μ, inputs of the conjugate type) and regularization (4.8) are those of §6.19b: θ_L with the factor v, the bilinear pairing, type ρ_(L⁻), and the integral of §6.19a. So on the identity component Φ(f) = Φ_L(·, f), and on the others the same for the lattice h·L. If wanted, "Φ(f) is GrossZagierAndArithmeticHeights §6.19b's Φ_L(·, f) on each component" could replace the reference to §6.19a alone, with §6.19b added to the *Needs:* line.

## Previous findings

- none: the previous report on this folder had no finding. Its C01 (the supplier of the regularization missing from the Layer 4 Dependencies and the contracts) is partly repaired: the contract "From TauCetiRoadmap.GrossZagierAndArithmeticHeights" now reads "Consume §6.19a, the Borcherds regularized integral over SL₂(ℤ)∖ℍ, by which §4.2 regularizes its theta Green functions"; the Dependencies paragraph is C01 above. Its C02, C03 and N01–N05 stand as above (the regularized integral moved from GrossZagierAndArithmeticHeightsPartII §12.13 to GrossZagierAndArithmeticHeights §6.19a, and the citation followed).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.2 new clause: Φ(f) regularized as in GrossZagierAndArithmeticHeights §6.19a | [A] §4.7 → Bruinier–Yang (4.7)–(4.8) | Both: F_t = {\|u\|≤1/2, \|τ\|≥1, v≤t}; regulator v^(−s) unrescaled; constant coefficient at s=0 | agree |
| §6.19a, F = 1 | a₀ = 1, m = 0 | ∫_(F₁)dμ = ∫(1/√(1−u²) − 1)du = π/3 − 1; plus ∫₁^∞ v^(−2)dv = 1; total π/3, the area | holds |
| §6.19a, F = j − 744 | Stokes with (j−744)Ê₂ dτ | constant term of (j−744)E₂ = −24; ∫ = (π/3)(−24) = −8π ≈ −25.13 | holds |
| Regulator sensitivity (what §4.2a's constant depends on) | a₀ = c·v, regulator (λv)^(−s) | λ^(−s)·c/s has constant coefficient −c·log λ; λ = 4π would shift Φ by −c_f(0,0)·log 4π | unrescaled regulator needed; both sides use it |
| Regularizability of the §4.2 integrand, f ∈ H⁺ | §6.19b constant term | a₀(v) = c·v + O(e^(−δv)): α = 1, pole c/s, Φ the constant coefficient | in §6.19a's class |
| f = 0 | ⟨0, θ⟩ ≡ 0 | a₀ = 0, ∫^reg = 0; Z(0) = 0, Φ(0) = 0 | consistent |
| Type of the integrand | L = U⊕U⊕⟨1⟩, μ = 1/2, Q(μ) = 1/4 | f exponents in −1/4+ℤ (type of (L,−Q)); theta exponents in 1/4+ℤ; product in ℤ | invariant under T; matches contract "type ρ_Λ⁻" |
| §4.2 input class (C03) | [A] (4.7.3); §6.19b; QSeries §8.3 | source and supplier: H⁺ (ξ onto cusp forms); README term: H_k ⊋ H_k⁺ | wider than source |
| Contract sentence on §6.19a (line 1076) | §6.19a heading and domain | "Borcherds regularized integral" over SL₂(ℤ)∖ℍ: title and domain as in the supplier | true |
| `relative_class_number_growth`, `distant_cm_isogenies` | elaboration at this head | two `sorry` warnings (lines 50, 72), nothing else; file unchanged since the merge base | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | GrossZagierAndArithmeticHeights §6.19a | yes, "6.19a Borcherds regularized integral", added by this pull request in Layer 6 (not on `main`) | yes: ∫^reg of a continuous SL₂(ℤ)-invariant regularizable F, unrescaled v^(−s), constant coefficient at s=0 | equals Bruinier–Yang (4.8); absent from Layer 4 Dependencies (C01) |
| §4.2 | ShimuraVarieties §§6.1–6.2 | yes | yes | unchanged item |
| §4.2 | AbelianSchemesAndArithmeticModuli §§A4.3, A6.38 | yes | yes | unchanged item |
| §4.2 | MetaplecticAutomorphicForms Layers 4–7 | yes | yes | unchanged item |
| §4.2 | QSeriesPartitionsAndMockModularForms §§8.3, 8.5 | yes | yes, H_k, H_k⁺ | class to be named: C03 |
| §4.2 | OrthogonalSpinGroups milestones 1A–1C | yes | yes | unchanged item |
| §4.2 | ArakelovGeometryAndAbelianHeights §§1.3, 1.11 | yes | yes | unchanged item |

- Source locators checked against the text: [A] §4.7, pp. 453–454, (4.7.3), (4.7.4) and the citation of Bruinier–Yang (4.7) (A lines 2541–2574), reopened this round; Bruinier–Yang (2.4), (2.9), (3.1), (4.7)–(4.8) as read for the previous report.
- Library declarations opened at the pins: Mathlib `ModularGroup.truncatedFundamentalDomain`, `ModularGroup.isCompact_truncatedFundamentalDomain` (`Mathlib/NumberTheory/Modular.lean`), `UpperHalfPlane.volume_def` (`Mathlib/Analysis/Complex/UpperHalfPlane/Measure.lean`); Tau Ceti `TauCeti.StarLinearSelf.normForm_posDef`, `TauCeti.AlgebraicGeometry.AbelianVariety`.
- Cross-roadmap citations resolved: the 7 of §4.2's *Needs:* line (table); GrossZagierAndArithmeticHeightsPartII no longer has a §12.13 and this README no longer cites it.
- Record: the README at `c50442c` against this head differs in 3 lines; no heading, layer or item removed; 10 layers at both.
- Dependency check: `depcheck: 26 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. GrossZagierAndArithmeticHeights is on `main` and earlier in the merge order.
- Automatic checks: every check passed (a note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. No file outside this pull request's own roadmap folders changed.
- Overlaps: the other open pull request that changes this folder, #5417, merges cleanly with this one; no cited id is dropped by an open pull request and this one drops none.
- Pull request text: its sentence "§4.2 takes its regularization from GrossZagierAndArithmeticHeights §6.19a" agrees with the head; the open point on §6.19b is N05. Downstream use and the one-tactic probe were not repeated: no statement of `Suggested.lean` and no headline changed.

Overlap check: read ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, ComplexMultiplicationAndExplicitReciprocity and GrossZagierAndArithmeticHeights; the Borcherds regularized integral and the regularized theta lift are owned by GrossZagierAndArithmeticHeights §§6.19a–6.19b (cited), the Borcherds products over ℚ by its §6.20a(e) (cited); nothing else shared.

Source independence: changed passages only; 3 passages (the new clause of §4.2, its *Needs:* entry, the contract sentence) compared with 2 sources ([A] §4.7, Bruinier–Yang 2009 §4), none shared beyond a stock four-word phrase; largest share A; no layer added, removed or reordered, so contents not compared.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018), also proved by Yuan–Zhang (2018); Layers 10–12 give Tsimerman's (2018) Galois-orbit lower bounds for CM points, used for André–Oort for A_g; Layer 13 gives the Pila–Tsimerman CM height bounds used by Masser–Zannier (2020). Rests on the README summary and on A as read.

## Not verifiable

- The sampled targets 0.3, 1.2, 2.3, 2.5, 2.8, 3.3, 4.1, 4.2d, 10.2, 11.1, 12.2, 12.5, 13.1, 13.2 and 13.4 lie outside the changed and affected passages; their locators were not reopened in this review of the change.
- Whether [A] §4.7 writes the type of its forms as ω_L or as its conjugate: the extraction drops the overbars (A lines 2536–2541). The README's contract, Bruinier–Yang (2.9) and §6.19b agree on the type of (L, −Q).

## Source issues

- none

## For the human reviewers

- none
