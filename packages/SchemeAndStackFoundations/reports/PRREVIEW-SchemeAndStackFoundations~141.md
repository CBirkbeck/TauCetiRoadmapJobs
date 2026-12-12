# Review of SchemeAndStackFoundations (pull request #2450 at 3c18bfc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 169 changed lines since `d39b787`. The change adds §1.28 (effective descent of schemes with a compatibly descended relatively ample invertible module) and §1.29 (twists by torsors of schemes with a linearized relatively ample module), with their scope, consumer, contract and reference lines; its mathematics is that of the two sections the previous review accepted under the numbers 1.26 and 1.27, now renumbered so that they no longer collide with the WeightedBlowUps pull request. It was checked again at this head: §1.28 against SGA1, Exposé VIII, Proposition 7.8 (p. 174), §1.29 along its route and in its field case, the six Checks recomputed, every Tau Ceti and Mathlib declaration the two sections and the contract paragraph name opened at the pins, and the cross-roadmap citations resolved. Accepted, with no finding and no small correction; one format note, not blocking, and nothing left for a human to decide.

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.28 (line 4397) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.29 (line 4489) uses the relative Proj of §0.3; neither *Needs:* line (lines 4383, 4466) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `2bc86d6`) had no finding.
- Its small correction C01 (the description named §§1.26–1.27 without saying that WeightedBlowUps, which merges first in this folder, takes those numbers) is repaired: the sections are now §1.28 and §1.29 in the README, in QuasicoherentSheavesOnPrestacks §8.4 and its Dependencies and contracts, and the description says "The two sections take the numbers 1.28 and 1.29 because the open pull request #4787 (WeightedBlowUps) … adds sections numbered 1.26 and 1.27 to it; main's §1.31 and §1.32 follow them." The WeightedBlowUps head (`fd575f2`) adds §1.26 and §1.27 and nothing numbered 1.28–1.30; no citation of the old numbers for these sections remains in this README or in QuasicoherentSheavesOnPrestacks.
- Its format note N01 is not repaired: the two *Needs:* lines are unchanged. It is N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.28 against SGA1 VIII Prop. 7.8 | clause by clause (SGA1 line 6972; running head "174", line 6966) | source: faithfully flat quasi-compact `g`, `L′` ample relative to `S′`, isomorphism of the two pullbacks with transitivity; `L` ample over `S`. README: same, action form | agrees | none |
| §1.28, locator arithmetic | PDF page 190, printed 174 | 190 − 16 = 174, as the References entry says | agrees | none |
| §1.28, carrier of ampleness | `LineBundleClass.IsRelativelyAmple` at the pin | library: ample over every affine open of the base; `.quasiCompact`, `.quasiSeparated` follow; README's parenthesis says the same | sound | none |
| §1.28, cited local step | `TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple` | library: `[IsAffine S] [IsAffine S'] [Flat p] [Surjective p]`, invariant sections of `a ^ n i`, `0 < n i`, loci cover; README sentence: same | matches | none |
| §1.28 Check 1, `p` an isomorphism | `S′ ×_S X′ ≅ X′` | unit law forces `act = pr₂`; module datum `ψ∘ψ = ψ`, so `ψ = id`; `X = X′`, `L = L′` | true | none |
| §1.28 Check 2, affine `X′` | `isRelativelyAmple_of_isAffineHom`; `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` | first: only an affine morphism, any class; second: surjective flat quasi-compact `p`, any base: §1.28's hypotheses | consistent | none |
| §1.28 Check 3, conic over `ℝ` | `x²+y²+z²=0`, degrees 2 and 1 | `O_{ℙ²}(1)\|_C` has degree 2; degree 1, genus 0: `h⁰ = 1+1−0 = 2`, zero divisor of degree 1 is a real point; `C(ℝ) = ∅` | true | none |
| §1.29 linearization cocycle | points `(g,h,x)`, `(e,e,x)` | left `L_{ghx} → L_x`; right `L_{g(hx)} → L_{hx} → L_x`; at `(e,e,x)`: `φ_e² = φ_e`, so `φ_e = id` | consistent | none |
| §1.29 route, affine cover `U′` | affine open `U`, fppf trivializing covering | `UniversallyOpen.of_flat`: `[Flat f] [LocallyOfFinitePresentation f]`, images open; `U` quasi-compact: finitely many; affine over affine: separated, so finitely presented | holds | none |
| §1.29 route, gluing | `Scheme.OpenCover.exists_hom_mem_nonempty_representableBy` | library: Zariski sheaf on schemes over `S` represented over each member of an open cover is represented; an fppf sheaf is a Zariski sheaf | holds | none |
| §1.29, ampleness on the base | `isRelativelyAmple_iff_of_iSup_eq_top`, `IsRelativelyAmple.of_isPullback` | first: iff over opens with supremum `⊤`; second: arbitrary base change; README uses them so | holds | none |
| §1.29, flat and finitely presented | `Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib `DescendsAlong @LocallyOfFinitePresentation` | both along `Surjective ⊓ Flat ⊓ QuasiCompact`; `U′ → U` is such; quasi-compact, quasi-separated from the relatively ample class | holds | none |
| §1.29 field case | `k` field, `G₀`, `X₀` finite type, `R` any `k`-algebra | finite type over a field: flat, finitely presented; base change keeps both; `isRelativelyAmple_iff_isAmple` needs an affine base: `Spec k`, `Spec R` affine | holds | none |
| §1.29 Check, trivial torsor | `P = G` | `[g,x] ↦ g⁻¹x` invariant under `(hg,hx)`: `Y = X`, `L_P = L` | true | none |
| §1.29 Check, `ℤ/2` over `ℚ` | `P = Spec ℚ(i)`, `X = G` | `(hp,hg) ↦ (hg)⁻¹hp = g⁻¹p`; inverse `p ↦ [p,e]`; `#Y(ℚ) = 0`, `#X(ℚ) = 2` | true | none |
| §1.29 Check, `GLₙ` on lines of `Rⁿ` | `g·ψ = ψ∘g⁻¹`; `n = 1` | `(ψ∘g⁻¹, gv) ↦ ψ(v)`; `n = 1`: `Y = Spec R`; lines of `E` = rank-one quotients of `E^∨`, `relativeProj (Sym E^∨)` | true | none |
| scope sentence | the three named roadmaps on `main` | StableReduction §2.8: étale, polarized; ModularCurves 0E = its Layer 0.5 by its table; AlgebraicModuli… §3.5 `polarizedDescentComparison`: fppf, proper finitely presented, with comparisons | true | none |
| consumer line | QuasicoherentSheavesOnPrestacks §8.4 at this head | consumer: "`P ×^G X` is a scheme, flat and quasi-projective over R", cites §1.29; §1.29's field case concludes that | matches | none |
| numbering against the record and open work | main's Layer 1; WeightedBlowUps head | main: 1.25 then 1.31, 1.32; WeightedBlowUps adds 1.26, 1.27; this head adds 1.28, 1.29: no id reused, none removed | sound | none |

- Source locators checked against the text: 1 (SGA1, Exposé VIII, Proposition 7.8, printed p. 174 read from the running head). The 15 targets of the seeded sample lie in untouched text that the change neither cites nor affects; the changed text flags no locator as unverified.
- Library declarations opened at the pins: 14 in Tau Ceti (`Descent/Ample.lean`, `Descent/Fpqc.lean`, `LineBundle/RelativelyAmple.lean`, `LineBundle/Ample.lean`, `GroupScheme/ContractedProduct.lean`, `CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`, `Sites/Big/Representability.lean`, `Morphisms/Flat/Descent.lean`) and 2 in Mathlib (`Morphisms/UniversallyOpen.lean`, `Morphisms/LocalFlatDescent.lean`); every name and file of the contract paragraph exists as cited. The pinned library has no relatively ample descent theorem beyond the affine local step, so §1.28 is not already proved there.
- Cross-roadmap citations resolved: 4 (StableReduction §2.8, ModularCurves 0E, AlgebraicModuliForArithmeticGeometry §3.5 on `main`; QuasicoherentSheavesOnPrestacks §8.4 at this head). Internal references resolved: Convention 3, §§0.3, 1.1, 1.13, 1.15, 1.16, 1.28, 3.3.
- Record: no layer or item removed, renumbered or retitled; the 4 deleted lines are the reworded scope, deferral and contract sentences.
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, no error. The change touches no Lean file, so no signature comparison or padding probe applies; §§1.28–1.29 are README-only targets, not headline theorems.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's fibre of `[X/G] → BG`, 5 clauses: field and group of finite type → §1.29's field case; linearized ample `L` → §1.29; torsor over `Spec R` → §1.15; `P ×^G X` → §1.16; flat quasi-projective scheme with ample twisted module → §1.29 through §1.28.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and StackPointsAndResidualGerbes (main) and the WeightedBlowUps pull request's change to this folder (open); nothing shared with the first three. Ample-sheaf descent: §1.28 owns the general statement; StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope records. Twists by torsors with a linearized relatively ample module: this roadmap alone. WeightedBlowUps changes the same README (other subjects, §§1.26–1.27) and its head conflicts textually with this one; the description states the order (WeightedBlowUps first) and the numbering that follows from it.

Source independence: changed passages only; 6 passages compared with 1 source and 3 Tau Ceti docstrings (§1.28's statement against SGA1 VIII 7.8, its local-step sentence, §1.29's statement, route and affine-case sentence, the contract paragraph), none shared beyond forced lists of hypotheses; largest share of the added locators SGA1, 1 of 1; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.28 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8); §1.29 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of quotient stacks `[X/G]` in characteristic zero. Rests on README §§1.28–1.29, its consumer line and the SGA1 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
