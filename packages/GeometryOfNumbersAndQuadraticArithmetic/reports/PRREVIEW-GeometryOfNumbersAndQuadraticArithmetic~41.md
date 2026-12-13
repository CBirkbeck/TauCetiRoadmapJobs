# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The 12 changed lines each narrow a citation of EnhancedDerivedSheaves E5:spectra-comparison to one of the two sections this pull request gives that layer (.1 for the Eilenberg–Mac Lane ring and the module comparison, .2 for the comparison with concrete spectra and towers); each was read against the supplier at this head and points at the section that states the object used. No statement, layer, item or declaration changes, and the folder and its supplier are unchanged since the previous review. There are no findings; one small correction (in untouched text) and one format note remain, neither blocking, and one licence fact is left for the human reviewers.

## C01 — Untouched text: README overview (line 64), §6.8 *Needs:* (line 2618) and the supplier contracts (lines 3141 and 3176) still carry `gap:finite-quadratic-arf`, although GeometricTopology states the algebra

A reader is told that GeometricTopology has yet to provide the finite quadratic Arf algebra over `𝔽₂`. GeometricTopology §4.3.1, paragraph **Finite quadratic Arf algebra** (present on `main` and at this head), states every clause of the "What GeometricTopology must provide" sentence at line 3141: the Arf invariant `Σ q(aᵢ)q(bᵢ)` on a symplectic basis with basis independence, isometry invariance and additivity; the hyperbolic/anisotropic plane decomposition and the classification by dimension and Arf; the zero count `2^(2m−1) + (−1)^Arf·2^(m−1)` for m ≥ 1; and Arf 0 exactly when `q` vanishes on a subspace of dimension m.

The repair is to drop the token at the four places and to open the sentence at line 3141 with "GeometricTopology §4.3.1 (**Finite quadratic Arf algebra**) states: …", keeping the list. It belongs in a separate pull request and does not block this one.

## N01 — The *Needs:* line of **Spectra and stable equivalences** in §6.1a (line 1923) still cites the whole layer E5:spectra-comparison

Its text now names only E5:spectra-comparison.1's Eilenberg–Mac Lane objects, so the line could read "E5:spectra-comparison.1" if nothing of .2 is meant. The *Needs:* of **C₂ actions** (line 1934) names one object of each section (`symmetricSpectra_equiv_spectra` of .2, `eilenbergMacLane` of .1); it would be clearer as ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`", though the layer citation reaches both.

## Previous findings

- The previous review of this folder (round 39, of this pull request at 233ef48) had no finding. Since that head this folder and EnhancedDerivedSheaves are unchanged; the four READMEs changed since (AdicCoefficientsAndComparisons, EllipticCohomology, EllipticCurveModularityTotallyReal, EllipticCurves) are not cited by this roadmap.
- Its C01 (the inherited `gap:finite-quadratic-arf`): not repaired; it lies in untouched text the change does not affect, and is C01 above.
- Its N01 (two *Needs:* lines citing the whole layer): not changed; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.1.6 `groupCompletion_pi0`, transport now cited as E5:spectra-comparison.2 | finite sets under ⊔; trivial groupoid; ℕ in G2.8 | iso classes ℕ, Grothendieck group ℤ; trivial: monoid 0, group 0; G2.8 Check: ℕ special, completion π₀ = ℤ | agree; .2 states the `DK(SpΣ, W_st) ≃ Sp` equivalence the transport uses | none |
| §6.1a Spectra paragraph, Eilenberg–Mac Lane objects now cited as .1 | Hℤ; ΣHℤ | .1's `eilenbergMacLane_homotopy`: π_n HR = R for n = 0, else 0; so π₀Hℤ = ℤ, π₁ΣHℤ = ℤ, π₀ΣHℤ = 0 | .1 states the object | none (N01) |
| §6.1a derived two-adic completion, tower comparison now cited as .2 | Hℤ; H𝔽₂; H(ℤ/3) | lim ℤ/2^a = ℤ₂, lim¹ = 0 (surjective transitions); cofibre of 2^a on 𝔽₂ is 𝔽₂ ⊕ 𝔽₂[1], transitions (id, 2 = 0), limit 𝔽₂, as .2's 𝔽_p Check; 2^a invertible on ℤ/3, cofibres 0 | agree with .2's tower with (p, id) transitions | none |
| §6.8a perfect derived Hom, module comparison now cited as .1 | ℤ/p ⊗ᴸ_ℤ ℤ/p; X = ℚ[0], Y = cone(id_ℚ) | Tor₁(ℤ/p, ℤ/p) = ℤ/p, Tor₀ = ℤ/p, as .1's and .2's Checks; Hom complex into acyclic Y: H⁰ = H¹ = 0 | agree; .1 states unit, tensor, shift and mapping spectra | none |
| Contract rows at lines 3162–3165 | names per section | .1 "Provide" list: `eilenbergMacLane`, `moduleSpectra_equiv_derived`, `moduleSpectra_equiv_derived_unit`; .2 holds `symmetricSpectra_equiv_spectra`, `symmetricSpectra_towerComparison` | every name lies in the section cited | none |
| C01: inherited contract against GeometricTopology §4.3.1 | m = 1: xy, x²+xy+y²; m = 2: two anisotropic planes | zeros 3 = 2¹+2⁰ and 1 = 2¹−2⁰; Arf 1+1 = 0, zeros 1·1+3·3 = 10 = 2³+2¹ | the supplier states every clause | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes, at this head (the heading is this pull request's; `main` has the layer only) | yes: symmetric monoidal `DK(SpΣ, W_st) ≃ Sp` preserving `Σ^∞ ⊣ Ω^∞`, shifts and mapping spectra | formerly the bare layer |
| 6.1.6 (*Needs:*) | GeneralizedCohomology G2.8 | yes: "2.8 Multiplicative infinite-loop construction (G2.8)" | yes: Γ-objects, special/very special, group completion (Check: ℕ ↦ π₀ = ℤ) | untouched words on a changed line |
| 6.1 (items 6.1.1–6.1.5 and 6.1.7, text and *Needs:*) | GeneralAlgebraicKTheory §§1.1–1.7, 2.1–2.6, 3.1–3.5, 3.12, 5.2–5.11, 8.4, 10.10–10.11, 11.5–11.16, 12.10 | yes, on `main` (the pull request does not change that folder): headings 1.1–1.7, 2.1–2.6, 3.1–3.5, 3.12, 5.2, 5.11, 8.4, 10.10, 10.11, 11.5, 11.16, 12.10 all present | yes: §2.1 `Q(A)`; §2.4 `π₁(BQ(E),0) = ExactK₀(E)`; §1.4 Quillen's criteria; §8.4 `δ_A6([u]) = ∂[u⁻¹] = −∂[u]`, the sign 6.1.7 states; §10.10 `ΛE = ΩL(E)` with the product by `[t]` | untouched words; the sign `∂{t,[R]} = +[R]` is fixed in §9.17, on which §10.11 rests |
| 6.1 (6.1.7, text and *Needs:*) | AlgebraicKTheory A0–A2, A5, A6 | yes, on `main`: Layers 0, 1, 2, 5 and 6 carry the ids A0, A1, A2, A5, A6 | yes: right modules as left `Rᵐᵒᵖ`-modules acting on columns (Conventions); A2 matrix K₁; A5 Steinberg groups and K₂; A6 `δ([u]) = [M(u)] − [Dⁿ]` with `M(u) = {(a,b) : uπ₁(a) = π₂(b)}`, and `δ(1) = 0` | untouched words |
| 6.1 (6.1.7, *Needs:*) | GrothendieckEulerForms Layers 1–2 | yes, on `main`: "Layer 1: the small presentation and universal additive invariants", "Layer 2: split, exact, abelian, and triangulated Grothendieck groups" | yes: Layer 2 defines `TauCeti.ExactK0 E` and the comparison `TauCeti.ExactK0.fromSplit E` sending `[X]` to `[X]` (Check: split K₀ of finite-dimensional spaces is ℤ, `[k²] = 2[k]`) | untouched words |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes: "E5:spectra-comparison.1 Eilenberg–Mac Lane rings and the module comparison" | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | *Needs:* cites the layer (N01) |
| §6.1a Spectra paragraph (*Needs:*) | EnhancedDerivedSheaves E5:presentability.2; BordismFormalGroups F6.5 | yes: "E5:presentability.2 Presentable categories, their limits and spectra"; F6.5's categorical model resolves to GeneralizedCohomology G2.11 | yes: *spectra*, *stabilization*, *omegaInfinity*, *sigmaInfinity*, `stabilization_stable` in its "Provide" line | untouched words |
| §6.1a two-adic completion (text and *Needs:*) | E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes, in .2 | yes: G3.8 tower limits with projections; `E/p^r` tower with (p, id) transitions, maps from E and completion unit | |
| §6.1a two-adic completion (*Needs:*) | GeneralizedCohomology G3.8–G3.9 | yes: "3.8 Spectral homotopy limits and Postnikov covers", "3.9 Integral localization and derived prime completion" | yes: Milnor sequence `0→lim¹→π_n holim→lim→0` (G3.8); `spectrumDerivedPrimeCompletion E p = holim E/p^r` (G3.9) | untouched words |
| §6.8a perfect derived enhancement (text and *Needs:*) | E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes, in .1 | yes: for commutative R, `Mod_{HR}(Sp) ≃ D(R)`, HR ↦ R[0], ⊗ ↦ ⊗ᴸ, shift, mapping spectra ↔ derived Hom | commutativity is assumed in the text ("For commutative R") |
| §6.8a (*Needs:*) | EnhancedDerivedSheaves E0.6, E5:abstract.4 / `idemCompletion`, E5:presentability.2; DGAInfinity Layers 1, 5–7; BordismFormalGroups F6.5 (relative localization) | yes: "E0.6 The dg nerve and its comparisons"; *idemCompletion* stands in E5:abstract.4; DGAInfinity Layers 1, 5, 6, 7 present; relative localization is in G2.11 | yes, as on `main` | untouched words |
| Supplier contracts, lines 3115 and 3117 | .1 (`eilenbergMacLane`, `moduleSpectra_equiv_derived`); .2 (`symmetricSpectra_equiv_spectra`, `symmetricSpectra_towerComparison`) | yes | yes: units, shifts, derived tensor and mapping spectra are in .1's statement and Checks; the completion unit is in .2's tower statement | |
| Supplier contracts table, lines 3162–3165 | .1 / three names; .2 (three rows) | yes | yes | |

- Changed lines: 12, each changing only an id (E5:spectra-comparison → .1 or .2); 0 headings, layers, items or declarations changed or removed, so the record against the merge base is kept.
- Cross-roadmap citations resolved at this head: 17 (EnhancedDerivedSheaves 7 section ids, GeneralizedCohomology G2.8, G2.11, G3.8, G3.9, BordismFormalGroups F6.5, DGAInfinity layers, GeometricTopology §4.3.1, and section 6.1's citations of GeneralAlgebraicKTheory, AlgebraicKTheory and GrothendieckEulerForms); source locators checked: 0 (the changed lines carry none).
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by this pull request): 21 `sorry` warnings, no error, no other warning.
- Automatic checks: all passed; one supplier gap inherited from `main` (C01).
- Dependency check: `depcheck: 31 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's own folders: none; the 87 changed files are READMEs of folders the pull request owns.
- The pull request's text agrees with the head for this folder: its change falls under "Citations elsewhere that name a single section's title or object now name that section", and "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier's two sections. The merge-order block states the rule for the three other open pull requests that change this folder (whichever merges second is rebased onto the first).
- Downstream use and headline statements: not re-examined; the change alters no statement and no declaration.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, HermitianFormsAndLattices as listed closest; the change adds no object, so nothing new is shared. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Source independence: changed passages only; the 12 changed lines carry ids only, with no source locator and no new prose, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture via Ratner-type rigidity (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988); Layer 6 is Schlichting's hermitian K-theory of exact categories (Schlichting 2010), used by Berrick–Karoubi–Schlichting–Østvær 2015. Rests on the README's Summary and References.

## Not verifiable

- None of the fifteen seeded sample targets has a statement or locator in the changed or affected text, and the changed lines hold no source locator; no source text was read this round.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.
