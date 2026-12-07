# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 173 changed lines since `c5393aa`. The folder's two files are the same as at the head the previous review read, so its remarks are unrepaired; I recomputed the changed passages independently: the route of 9.5 (b) through DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 with the compact-dual normalisation of `μ^c` (checked against that section's constant `c_{p,q}` for every signature), the root cone of 4.1 (c) and its criterion, the smoothness criterion of 4.1 (e), the Lie modules of 4.2 (a) (elaborated at the pin), and the revised paragraphs of 1.1, 2.5, 4.2, 7.4 and 9.3. All hold. Accepted with two small corrections (an identification paragraph in 4.1 (c) that the *Needs:* line does not cover, and a hypothesis of 9.5 (b) that its new route does not use) and three format notes, none blocking. Two points for the human reviewers, unchanged.

## C01 — The identification paragraph of 4.1 (c) uses AutomorphicFormsOnReductiveGroups §§2.2, 2.4 and the Casimir operator of 4.2 (a), none of which is on 4.1's *Needs:* line

The family index says that only a paragraph headed **In standard terms** names a standard theorem without making it a prerequisite, so a reader, and the tool that builds the goal from *Needs:* lines, cannot tell whether this paragraph is part of what 4.1 asks to prove. The paragraph (lines 1007–1012) says that `λ` "is a Harish-Chandra parameter of `G` … in the sense of AutomorphicFormsOnReductiveGroups §2.4" and that `κ_λ` is the scalar of "the Casimir operator `Ω` of 4.2 (a)" under `χ_λ` of §2.2; the *Needs:* line (line 1062) reads "1.1; RepresentationTheory/LieGroups §2.2". Listing 4.2 there would make a cycle, since 4.2 needs 4.1. The statements are true: `Ω = Σ E_abE_ba` acts on a highest weight vector of weight `μ = λ − ρ` by `|μ|² + 2⟨μ, ρ⟩ = |λ|² − |ρ|²`; for `l = (3, 1)` this is `2`, the value on `det`. The smallest repair would be to move these sentences into 4.1's existing **In standard terms** paragraph, or to give them that heading.

## C02 — 9.5 (b) keeps the hypothesis "large gap `10n⁵`", which its new route does not use

A consumer with a smaller gap is turned away for no reason. The former route went through 7.4 (a), which needs `10n⁵`. The route as written (lines 2335–2350) uses (a), under the section's large gap `A`; §8.3, which holds for every regular Harish-Chandra parameter; and 7.1 (b), stated for "`l` a parameter (any gap)". For `n = 2`, `10n⁵ = 320`: a parameter with large gap `0` gets `d(π_λ) = dim(λ)` from the route, but (b) as stated does not apply to it. Would you state (b) under the standing hypothesis of 9.5, or keep `10n⁵` and say in one clause that it is the hypothesis of 7.4 (a)?

## N01 — Two lists of cited roadmaps are incomplete

- The overview (lines 74–76) lists RepresentationTheory/LieGroups only "for Layer 9", although 4.1 now has LieGroups §2.2 on its *Needs:* line.
- "Results taken from other roadmaps" omits DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (on the *Needs:* line of 9.8), WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d) (on that of 9.9) and RowTowerAndRallisIdentities §5.2a (compared in 9.4).

## N02 — `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only with `attribute [local instance] LieRing.ofAssociativeRing`

At the pin `LieRing.ofAssociativeRing` is a `def` made an instance only locally; without it Lean fails to synthesize `LieRing (Matrix n n ℂ)`. One clause in 4.2 (a), or in the `Suggested.lean` docstring where it names these Lie modules, would save an implementer a failed elaboration.

## N03 — Untouched text: README 9.4, *Needs:* line (line 2325)

The route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which with `e_λ = deg_λ·conj c_λ` is 5.3 (a) and (c); the line reads "*Needs:* 5.4, 6.1, 9.3." and omits 5.3.

## Previous findings

The previous review read a head at which this folder was identical (no line of its two files has changed since). It had no finding. Its remarks stand as written there and are carried over under the same numbers:

- C01 (the identification paragraph of 4.1 (c) and the *Needs:* line "1.1; RepresentationTheory/LieGroups §2.2"): not repaired.
- C02 ("if `l` has large gap `10n⁵`, then `d(π_λ) = dim(λ)`"): not repaired.
- N01 (lists of cited roadmaps), N02 (the local instance), N03 (*Needs:* of 9.4, untouched text): not repaired.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1, In standard terms: `μ^c_J` has §8.3's normalisation | `U(1,1)`; general `(p, q)` | density at `1`: `1/vol U(2) = 1/(4π³)`; §8.3: `c_{1,1}/(2π)² = 1/(4π³)`. General: `vol U(p)·vol U(q)/vol U(n) = c_{p,q}` exactly | agrees |
| 1.1 (b): `vol U(n)` is the volume in `dS` coordinates | `n = 1, 2`; general | `2π`; `4π³`; `(2π)^{n(n+1)/2}·2^{−n(n−1)/2}/∏(k−1)! = ∏ 2π^i/(i−1)!` | holds |
| 1.1: carry over to general `J` by 1.2 (b) | `a = u*`, `b = u`, `t = 1` | `b*Jb = diag ε`; `g ↦ u*gu` maps `U(J)` onto `U(diag ε)` and preserves `U(n)` | holds |
| 9.5 (b): `JS ∈ 𝔲(J)`, and `X ↦ X_𝔨 + iX_𝔭` preserves `dS` | general `ε`; entry `(a, b)`, `ε_a ≠ ε_b` | `X*J + JX = −S + S = 0`; image entries `iε_aS_ab` and `iε_a·conj S_ab`: skew-hermitian, each coordinate multiplied by a unit scalar | holds |
| 9.5 (b): `∏⟨ρ, α^∨⟩ = ∏_{i<n} i!` | `n = 3, 4` | `1·1·2 = 2 = 0!1!2!`; `1·1·1·2·2·3 = 12 = 0!1!2!3!` | holds |
| 9.5 (b): `d(π_λ) = dim(λ)` | `U(1,1)`, `l = (3, −3)` | `(λ₁ − λ₂)/1 = 3`; §8.3 Check: `k − 1 = 3` for `Λ₁ − Λ₂ = k = 4` | agrees |
| 9.5 (b): §8.3's hypotheses for `G = U(p, q)` | — | connected; centre `U(1)` compact, so `A_G = 1`; diagonal torus compact Cartan; `K = U(p) × U(q) ⊂ U(n)` connected | hold |
| 9.5 (b): hypothesis "large gap `10n⁵`" | `n = 2`, large gap `0` | route needs 9.3's gap, regular `λ`, any gap (7.1 (b)); `10n⁵ = 320` unused | C02 |
| 4.1 (c): root cone ⇔ criterion | `n = 3`, `l = (2, 0, −2)`; `β = (1, −2, 1)`, `(1, 0, −1)`, `(1, 0, 0)` | partial sums `(1, −1)`: out, `o = (0, 1, 3)` gives `o·β = 1`; `(1, 1)`: in, `o·β = o₁ − o₃ < 0`; `Σβ = 1`: `o + c` gives `o·β + c`, unbounded | equivalent |
| 4.1 (c): `κ_λ` is the Casimir scalar | `n = 2`, `l = (1, −1)`, `(3, 1)` | `0` (trivial module); `9/4 + 1/4 − 1/2 = 2` and `|μ|² + 2⟨μ, ρ⟩ = 2 + 0` for `μ = (1, 1)` | holds |
| 4.1 (c): `Λ = λ + ρ_n − ρ_c` | `U(1,1)`, `l = (3, −3)` | `ρ_c = 0`, `Λ = (2, −2)`; AutomorphicFormsOnReductiveGroups §2.4 gives `λ + ρ_n − ρ_c` | agrees |
| 4.1 (e): smoothness criterion | `G_ε` in `M_n(ℂ)` | `g*Jg = J` gives `|det g|² = 1`, so the closed set lies in `GL_n(ℂ)`; closed embedded submanifold, extension by slice charts | holds |
| 4.2 (a): Mathlib's Lie modules | scratch elaboration at the pin | with the local instance, `⁅XY − YX, v⁆ = ⁅X, ⁅Y, v⁆⁆ − ⁅Y, ⁅X, v⁆⁆` by `rw [← Ring.lie_def, lie_lie]`; without it `LieRing (Matrix n n ℂ)` is not synthesized | holds; N02 |
| 4.2, In standard terms: vectors must lie in `𝓕` | Weil §§3.4, 7.2 at this head | real insertion is defined for `v` in the Fock space and `f ∈ 𝒮(V)`; §7.2 forms `∫ e_λ(x)ω(x, 1)Φ dx` in the space of data | holds |
| 9.3 (d): `⟨ν′, β⟩ ≥ 0` forces `β = 0` | `n = 2`, `l = (3, −3)`, `ν = (−2, 2)` | `ν′ = (2, −2)`; `β = (−4, 4)`: partial sum `−4`, outside the cone; inside the cone `0 = 2⟨ν′, β⟩ + |β|²` gives `β = 0` | holds |
| 2.5: `uι(h) ↦ ψ_∞(σ(u))π_K(h)` is a representation of `S` | 2.2 (d), (e); 2.5 (b) | `σ(huh⁻¹) = σ(h) + σ(u) − σ(h) = σ(u)`; `|ψ_∞| = 1`; `𝖴⁰ ∩ ι(U(k)) = 1` | holds |
| 2.5: the cut need not be smooth | SecondMoments §§3.3, 3.10 | `χ_R(t) = max(0, min(1, 2 − 2t/R))`: kinks at `R/2`, `R`; a cut pair needs both functions Bessel of type `ρ` | holds |
| 7.4: "9.5 (b) carries this out" | route of 9.5 (b) | measures matched (rows 1–4), coefficient by 9.3 (d) | holds |
| 9.4 route (untouched): `e_λ(x⁻¹)/e_λ(1) = c_λ(x)` | `e_λ = deg_λ·conj c_λ` | `conj c_λ(x⁻¹)/conj c_λ(1) = c_λ(x)/1` by 5.3 (c), (a) | holds; N03 |
| Headline 6.2 (a), `integral_mul_translate_eq_zero_of_idempotent_kernel` (unchanged) | `#check @`; `first \| simp \| rfl \| simp_all` | all binders present (`G`, `μ`, `e`, `H`, `ℓ`, `D`, `f`); the one-tactic probe leaves the goal unsolved | matches 6.2 (a); not padding |

- Source locators checked against the text: 0. The changed passages add no locator into a text; the two they repeat (Harish-Chandra 1966, Thm 16; Knapp 1986, Thm 12.7) are paywalled. Of the seeded sample, 4.2 and 9.5 fall in changed text: 4.2's Origin is "definitions and conventions" (no locator), 9.5's are those two.
- Library declarations opened at the pins: `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed` (TauCeti/Geometry/Lie/Subgroup/Embedded.lean); `LieRing.ofAssociativeRing` (a `def`, local instance only) and `LieAlgebra.ofAssociativeAlgebra` (Mathlib/Algebra/Lie/OfAssociative.lean); `LieRingModule`, `LieModule`.
- Cross-roadmap citations resolved on main: DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a, 6.8, 8.3; AutomorphicFormsOnReductiveGroups §§2.2, 2.4; RepresentationTheory/LieGroups §2.2; RepresentationTheory/ClassicalGroups §3.2; GanGrossPrasadUnitaryGroups §1.2; EndoscopicTransferAndUnitaryTraceComparison §2.3; VonNeumannAlgebras Layer 9; RowTowerAndRallisIdentities §5.2a. At this head: SecondMomentsOfPoincareSeries §§3.3, 3.10; WeilRepresentationsOnBanachSpacesOfData §§2.1, 3.4, 6.4, 7.2, 10.3, 10.7 (both folders unchanged since the previous review).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head.
- Record: 0 headings removed, 0 layer ids changed, 0 Lean declarations removed or restated. The former definitions of the root cone and of smoothness stay as criteria to prove; the removed closing paragraph of 9.5 was a remark whose content the route now proves and 1.1 states.
- Title and description against the folder's change: the table row "4.1: LieGroups", 9.5 (b) among the derivations written in comparison layers, and "no section … removed" and "no Lean declaration is removed or restated" agree with the head.

Downstream use: 9.5 (b), `d(π_λ) = dim(λ)` for `μ^c`, 5 clauses: `π_λ` → 9.3 and AutomorphicFormsOnReductiveGroups §2.4; `d(·)` → VonNeumannAlgebras Layer 9 via 9.5 (a); normalisation of `μ^c` → 1.1 (c), 1.2 (c), 1.4 (b); the product formula → DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3; `dim(λ)` as a dimension for `U(n)` → 4.1 (c), 7.1 (b), 9.2 (b).

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics, RowTowerAndRallisIdentities, SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace and SiegelWeilAndRallisFormulasOnUnitaryGroups (scope and the sections cited). The change adds no owned object. Owners: the formal-degree formula with the compact-dual measure, DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3 (cited); the dominance cone, ClassicalGroups §3.2 (cited); the closed-subgroup theorem, LieGroups §2.2 (cited); projectors of integrable discrete series, RowTowerAndRallisIdentities §5.2a (cited by 9.4, untouched). Bessel functions of a type on `G₁` are defined in 2.5 here and used under the same name in SecondMomentsOfPoincareSeries §3.3, both on main and untouched as definitions; the new sentence of 2.5 records the shared notion.

Source independence: changed passages only; 9 changed passages read, none restates a source at a locator (they cite roadmap sections and library declarations); 0 passages compared with source texts, the two text locators they repeat (Harish-Chandra 1966; Knapp 1986) being paywalled. Largest share of pointers: `[ShortProof]`. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`; 9.5 (b) derives its formal degree from Harish-Chandra's formula (Harish-Chandra 1966) for the compact-dual measure. Rests on the README's Origin lines.

## Not verifiable

- Harish-Chandra, *Discrete series for semisimple Lie groups II*, Acta Math. 116 (1966), Thm 16 (Origin line of 9.5): its DOI resolves only to a paywalled publisher page.
- Knapp, *Representation theory of semisimple groups* (1986), Thm 12.7: a book with no legal open copy.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Knapp 1986, Godement 1947, Li 1990) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
