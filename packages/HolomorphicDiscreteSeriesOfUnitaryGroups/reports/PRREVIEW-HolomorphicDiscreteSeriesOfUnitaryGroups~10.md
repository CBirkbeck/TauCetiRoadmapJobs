# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 173 changed lines since `c5393aa`. Checked: the new route of 9.5 (b) through DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3, including the compact-dual normalisation of `μ^c` at the identity; the new definition of the root cone in 4.1 (c) and its equivalence with the old criterion; the smoothness criterion of 4.1 (e); the identification of `𝔤𝔩_n`-modules with Mathlib's Lie modules; and the revised paragraphs of 1.1, 2.5, 4.2, 7.4 and 9.3. All of them were computed, or elaborated at the pins, and hold. Accepted with two small corrections (an identification paragraph in 4.1 (c) that the *Needs:* line does not cover, and a hypothesis of 9.5 (b) that the new route no longer uses) and three format notes, none blocking. The two points for the human reviewers are unchanged from the previous review.

## C01 — The new identification paragraph in 4.1 (c) uses AutomorphicFormsOnReductiveGroups §§2.2, 2.4 and the Casimir operator of 4.2 (a), and 4.1's *Needs:* line lists none of them

The family index says that only a paragraph headed **In standard terms** creates no dependency. A reader, or the tool that builds the goal from *Needs:* lines, therefore cannot tell whether this paragraph is part of what 4.1 asks to prove. The paragraph (lines 1007–1012) says that `λ` "is a Harish-Chandra parameter of `G` … in the sense of AutomorphicFormsOnReductiveGroups §2.4", and that `κ_λ` is the scalar by which "the Casimir operator `Ω` of 4.2 (a)" acts under "`χ_λ` of AutomorphicFormsOnReductiveGroups §2.2". The *Needs:* line (line 1062) is "1.1; RepresentationTheory/LieGroups §2.2". Listing 4.2 there would create a cycle, since 4.2 needs 4.1. The statements themselves are true: for `l = (3, 1)` the scalar `κ_λ = 2` is the value of `Ω` on `det`, as in the Check of AutomorphicFormsOnReductiveGroups §2.2. The smallest repair would be to move these sentences into 4.1's existing **In standard terms** paragraph, which already cites §2.4, or to give them that heading.

## C02 — 9.5 (b) keeps the hypothesis "large gap `10n⁵`", which its new proof route no longer uses

The statement asks more of `l` than its proof needs, so a consumer with a smaller gap is turned away for no reason. The old route went through 7.4 (a), which needs `10n⁵`. The new route (lines 2335–2350) uses (a), which holds under the section's large gap `A`; §8.3, which holds for every regular parameter; and 7.1 (b), which holds "for … `l` a parameter (any gap)". For `n = 2` and large gap `0` (gap 4000), the route proves `d(π_λ) = dim(λ)`, but (b) as stated does not apply. Would you state (b) under the standing hypothesis of 9.5, or keep `10n⁵` and say in one clause that it matches 7.4 (a)?

## N01 — Two lists of cited roadmaps are incomplete

- In the overview (lines 70–73), RepresentationTheory/LieGroups appears only "for Layer 9", although 4.1 now has LieGroups §2.2 on its *Needs:* line.
- "Results taken from other roadmaps" still omits DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (on the *Needs:* line of 9.8), WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d) (on the *Needs:* line of 9.9) and RowTowerAndRallisIdentities §5.2a (compared in 9.4).

## N02 — `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only after `attribute [local instance] LieRing.ofAssociativeRing`

At the pin, Mathlib makes the commutator Lie ring a local instance only. Without it, Lean fails to synthesize `LieRing (Matrix n n ℂ)`. One clause saying so, in 4.2 (a) or in the `Suggested.lean` docstring (line 41), would save an implementer a failed elaboration.

## N03 — Untouched text: README 9.4, *Needs:* line (line 2325)

The *Needs:* line omits 5.3. The proof route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which is 5.3 (a) and (c). This was raised in the previous review and is unchanged.

## Previous findings

The previous review had no finding (R) and no small correction. Its two format notes:

- N01 (lists of cited roadmaps): partly repaired. The overview now lists "`DiscreteSeriesCoefficientsAndAutomorphicMetrics`", and "Results taken from other roadmaps" gains "§8.3 (used by 9.5 (b)) … §2.4a (b) (used by 9.3 (e))". §6.8, Weil §§10.3, 10.7 (d) and RowTowerAndRallisIdentities §5.2a are still missing; carried over as N01.
- N02 (*Needs:* of 9.4): not repaired. The line still reads "*Needs:* 5.4, 6.1, 9.3."; carried over as N03 (untouched text).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1, In standard terms: `μ^c_J` carries §8.3's normalisation | `U(1,1)`, `J = diag(1, −1)` | chart density at `1`: `1/vol U(2) = 1/(4π³)`; §8.3 Check: `c_{1,1}·(2π)⁻² = (1/π)(1/4π²) = 1/(4π³)` | agrees |
| 1.1: carry over to general `J` by 1.2 (b) | `a = u*`, `b = u`, `t = 1`, `u*Ju = diag ε` | `b*Jb = diag ε`; `u*gu ∈ U(diag ε)`; conjugation by `u` commutes with `X ↦ −X*` and preserves `U(n)` | holds |
| 9.5 (b): `X ↦ X_𝔨 + iX_𝔭` preserves `dS` | `n = 2`, `ε = (+, −)`, `S = [[is₁, z], [−z̄, is₂]]` | `JS ↦ [[is₁, iz], [iz̄, −is₂]]`: coordinates `(s₁, −s₂, −Im z, Re z)`, `|det| = 1` | holds |
| 9.5 (b): `∏⟨ρ, α^∨⟩ = ∏_{i<n} i!` | `n = 3`, `n = 4` | `1·2·1 = 2 = 0!1!2!`; `1·2·3·1·2·1 = 12 = 0!1!2!3!` | holds |
| 9.5 (b): `d(π_λ) = dim(λ)` | `U(1,1)`, `l = (3, −3)` | §8.3: `3/1 = 3`; `dim(λ) = 3`, the dimension for highest weight `(1, −1)` of `U(2)`; §8.3 Check `k − 1 = 3` for `k = 4` | agrees |
| 9.5 (b): hypothesis "large gap `10n⁵`" | `n = 2`, gap `4000` (large gap `0`) | the route needs only 9.3's gap, regular `λ` (§8.3) and any gap (7.1 (b)); the extra `10n⁵ = 320` is unused | C02 |
| 4.1 (c): root cone ⇔ old criterion | `n = 3`, `l = (2, 0, −2)`, `β = (1, −2, 1)` and `(1, 0, −1)` | first: partial sums `(1, −1)`, outside; `o = (0, 1, 3)` gives `o·β = 1 > 0`. Second: sums `(1, 1)`, inside; `o·β = o₁ − o₃ < 0` | equivalent |
| 4.1 (c): `κ_λ` is the Casimir scalar on the Verma module `λ − ρ` | `n = 2`, `l = (1, −1)` and `(3, 1)` | `κ = 0`, and `Ω` acts by 0 on the trivial module; `κ = 9/4 + 1/4 − 1/2 = 2`, and `Ω` acts by 2 on `det` | holds |
| 4.1 (c): `Λ = λ + ρ_n − ρ_c`, `λ ∈ ρ + ℤ^n` | `U(1,1)`, `l = (3, −3)`; `n = 3`, `l = (4, 0, −2)` | `Λ = (2, −2)`, `Λ₁ − Λ₂ = 4 = k` for HC parameter `3`; `l − 2ρ = (2, 0, 0) ∈ 2ℤ³` | holds |
| 4.1 (e): smoothness criterion | `U(1,1)`; `f = 1/det` | `g*Jg = J` gives `|det g| = 1`, so `G` is closed in `M₂(ℂ)`; `f` is smooth on `G` and extends by a cutoff near `|det| = 1` | holds |
| 4.2 (a): Mathlib's Lie modules | scratch elaboration at the pin | with the local instance, `⁅XY − YX, v⁆ = ⁅X, ⁅Y, v⁆⁆ − ⁅Y, ⁅X, v⁆⁆` by `rw [← Ring.lie_def, lie_lie]`; without it, `LieRing (Matrix n n ℂ)` is not found | holds; N02 |
| 4.2, In standard terms: vectors must lie in `𝓕` | Weil §§2.1, 3.4, 6.4 at this head | `𝓕 = M(β_ε, e)`, complete in `L¹`; real insertion `v ⊗ f` is defined for `v ∈ 𝓕`; lifts are on `𝒮(V)`; the `⟨,⟩`-completion is `ℬ_ι` | holds |
| 9.3 (d): `⟨ν′, β⟩ ≥ 0`, so `β = 0` | `n = 2`, `l = (3, −3)`, `ν = (−2, 2)` | `ν′ = (2, −2)`, `⟨ν′, e₁ − e₂⟩ = 4 > 0`; `β = (−4, 4)` is outside the cone; `8 = 8 − 32 + 32` | holds |
| 2.5: the cut need not be smooth | SecondMoments §3.10, `χ_R` | `χ_R` has kinks at `R/2` and `R`, and `W♭ = 0` for `ℓ ≥ R`; §3.3 requires both functions of a cut pair to be Bessel functions | holds |
| 2.5: `uι(h) ↦ ψ_∞(σ(u))π_K(h)` is a character of `S` | 2.2 (d), (e); 2.5 (b) | `S` normalises `𝖴`; `σ` is additive on `S` and zero on `H`; `𝖴 ∩ H ⊆ 𝖴⁰ ∩ ι(U(k)) = {1}` | holds |
| 7.4: "9.5 (b) carries this out" | 9.5 (b) route | measures matched (rows above), and `c_λ` is the coefficient by 9.3 (d) | holds |
| Headline 6.2 (a), `integral_mul_translate_eq_zero_of_idempotent_kernel` (unchanged) | `#check @` in scratch | binders `G`, `μ`, `e`, `H`, `ℓ`, `D`, `f` all present; the conclusion is not among the hypotheses | matches 6.2 (a) |

- Source locators checked against the text: 0. The changed passages add no locator into a text, and the two they repeat (Harish-Chandra 1966, Thm 16; Knapp 1986, Thm 12.7) are paywalled. Seeded targets in changed or affected text: 9.3 (route (d)), and 1.2 (b), (c) and 1.4 (b), which 9.5 (b) and 1.1 rely on. These were read as statements; none of their locators changed.
- Library declarations opened at the pins: `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed` (TauCeti/Geometry/Lie/Subgroup/Embedded.lean); `LieRingModule`, `LieModule` (Mathlib/Algebra/Lie/Basic.lean); `LieRing.ofAssociativeRing` (a def, local instance only) and `LieAlgebra.ofAssociativeAlgebra` (Mathlib/Algebra/Lie/OfAssociative.lean).
- Cross-roadmap citations resolved: DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a (b), 8.3 (on main, and with the same text at the head of its open revision); AutomorphicFormsOnReductiveGroups §§2.2, 2.4; RepresentationTheory/ClassicalGroups §3.2; RepresentationTheory/LieGroups §2.2; SecondMomentsOfPoincareSeries §§3.3, 3.10 and WeilRepresentationsOnBanachSpacesOfData §§2.1, 3.4, 6.4, 7.2 at this head. Suppliers on main are unchanged since the merge base apart from progress files.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8. No declaration changed, so the one-tactic probe was not repeated.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. A local rerun without the family's folder list flagged only the 33 files of the family's other folders and index, which are this pull request's own. Every changed file lies under `TauCetiRoadmap/ShortGRH/`.
- Record: 0 headings removed and 0 layer ids changed. The former definitions of the root cone (4.1 (c)) and of smoothness (4.1 (e)) stay as criteria to prove. The removed closing paragraph of 9.5 was a remark, and its content is now proved in the route and stated in 1.1.
- Title and description read against the folder's change: the table row "4.1: LieGroups", the listing of 9.5 (b) among the derivations written in comparison layers, and the statements that no section, lettered statement or Lean declaration is removed all agree with the head.

Downstream use: 9.5 (b), `d(π_λ) = dim(λ)` for `μ^c`, 5 clauses: `π_λ` → 9.3, AutomorphicFormsOnReductiveGroups §2.4; `d(·)` → VonNeumannAlgebras Layer 9 via 9.5 (a); normalisation of `μ^c` → 1.1 (c), 1.2 (c), 1.4 (b) and the route; the product formula → DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3; `dim(λ)` as a `U(n)` dimension → 4.1 (c), 7.1 (b), 9.2 (b).

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics, ThetaKernelsForUnitaryDualPairs, BesselPoincareSeriesAndGramBounds, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, PairsOfFramesAtOnePlace and SecondMomentsOfPoincareSeries. The change adds no owned object. Owners: the formal-degree formula with the compact-dual measure, DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 (cited); the dominance cone, ClassicalGroups §3.2; the closed-subgroup theorem, LieGroups §2.2; projectors of integrable discrete series, RowTowerAndRallisIdentities §5.2a (cited by 9.4, unchanged). Bessel functions of a type on `G₁` are defined in 2.5 here and again in SecondMomentsOfPoincareSeries §3.3, both on main and untouched as definitions. This roadmap supplies that one, and the new sentence of 2.5 records the shared notion.

Source independence: changed passages only. 9 changed passages were read; none restates a source at a locator, since they cite roadmap sections and library declarations. 0 passages were compared with source texts: the two text locators they repeat (Harish-Chandra 1966; Knapp 1986) are paywalled. Largest share of pointers `[ShortProof]`, as in the previous reviews. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`. 9.5 (b) now derives its formal degree from Harish-Chandra's formula (Harish-Chandra 1966) with the compact-dual measure. Rests on the README's Origin lines.

## Not verifiable

- Harish-Chandra, *Discrete series for semisimple Lie groups II*, Acta Math. 116 (1966), Thm 16 (the 9.5 Origin line, repeated from 7.4): its DOI resolves only to a paywalled publisher page.
- Knapp, *Representation theory of semisimple groups* (1986), Thm 12.7: a book with no legal open copy.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Knapp 1986, Godement 1947, Li 1990, Weil 1965) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening (lines 3–6) states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
