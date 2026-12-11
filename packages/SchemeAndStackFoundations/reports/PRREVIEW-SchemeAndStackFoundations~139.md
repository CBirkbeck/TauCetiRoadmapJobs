# Review of SchemeAndStackFoundations (pull request #2450 at 2bc86d6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 169 changed lines since `c62fffa`. The pull request's own change to this folder is line for line the one the previous review accepted (the head differs only by text merged from `main`, which moves Artin's bootstrap to §1.14a and homotopy invariance to §5.13 and touches nothing §§1.26–1.27 cite), and it was checked again: §1.26 against SGA1, Exposé VIII, Proposition 7.8 (p. 174), §1.27 along its route and in its field case, the six Checks recomputed, every Tau Ceti and Mathlib declaration of the two sections and the contract paragraph opened at the pins, and the four cross-roadmap citations resolved. Accepted, with no finding; one small correction to the description (the section numbers 1.26 and 1.27 are also taken by an open pull request that merges first) and one format note, neither blocking, and nothing left for a human to decide.

## C01 — The description does not say that §§1.26–1.27 will take new numbers once WeightedBlowUps merges

The description says SchemeAndStackFoundations "gains, at the end of its Layer 1, §1.26 … and §1.27", and its shared-folder line puts the open WeightedBlowUps pull request (#4787) before this one in this folder. That pull request's head also adds a §1.26 (coarse moduli spaces of quotients by finite locally free groupoids) and a §1.27 (graded quasi-coherent algebras on stacks) to this README, and its own description says it keeps the two numbers and that this pull request's sections "take the next free numbers". A reader of this description alone learns the order but not that the numbers it names, and every citation of them, will change.

A sentence after the paragraph on SchemeAndStackFoundations would do: "WeightedBlowUps, which merges first in this folder, also adds sections numbered 1.26 and 1.27; after it merges, the two sections added here take the next free numbers, and the citations of them follow: QuasicoherentSheavesOnPrestacks §8.4 and its Dependencies, and in this README the *Needs:* line of the second section, the consumer sentence, the Scope and ownership sentence and the contract paragraph."

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.26 (line 4365) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.27 (line 4457) uses the relative Proj of §0.3; neither *Needs:* line (lines 4351, 4434) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `595adc5`) accepted with no finding and no small correction; there is nothing to repair. The folder's change against its merge base is identical, line for line, to the change that review read.
- Its format note N01 (Check-only references missing from two *Needs:* lines) is not repaired: the two lines are unchanged. It is N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.26 against SGA1 VIII Prop. 7.8 | clause by clause (SGA1 line 6972; running head "174") | source: faithfully flat quasi-compact `g`, `L′` ample relative to `S′`, isomorphism of the two pullbacks with transitivity; `L` ample over `S`. README: same, action form | agrees | none |
| §1.26, locator arithmetic | PDF page 190, printed 174 | 190 − 16 = 174, as the References entry says | agrees | none |
| §1.26, carrier of ampleness | `LineBundleClass.IsRelativelyAmple` at the pin | library: ample on the preimage of every affine open; `.quasiCompact`, `.quasiSeparated` follow; README's parenthesis says the same | sound | none |
| §1.26, cited local step | `TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple` | library: `[IsAffine S] [IsAffine S'] [Flat p] [Surjective p]`, invariant sections of `a ^ n i`, `0 < n i`, loci cover; README sentence: same | matches | none |
| §1.26 Check 1, `p` an isomorphism | `S′ ×_S X′ ≅ X′` | unit law forces `act = pr₂`; module datum `ψ∘ψ = ψ`, so `ψ = id`; `X = X′`, `L = L′` | true | none |
| §1.26 Check 2, affine `X′` | `isRelativelyAmple_of_isAffineHom`; `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` | first: only `[IsAffineHom f]`, any class; second: `[Surjective p] [Flat p] [QuasiCompact p]`, any base: §1.26's hypotheses | consistent | none |
| §1.26 Check 3, conic over `ℝ` | `x²+y²+z²=0`, degrees 2 and 1 | `O_{ℙ²}(1)\|_C` has degree 2; degree 1, genus 0: `h⁰ = 1+1−0 = 2`, zero divisor of degree 1 is a real point; `C(ℝ) = ∅` | true | none |
| §1.27 linearization cocycle | points `(g,h,x)`, `(e,e,x)` | left `L_{ghx} → L_x`; right `L_{g(hx)} → L_{hx} → L_x`; at `(e,e,x)`: `φ_e² = φ_e`, so `φ_e = id` | consistent | none |
| §1.27 route, affine cover `U′` | affine open `U`, fppf trivializing covering | `UniversallyOpen.of_flat`: `[Flat f] [LocallyOfFinitePresentation f]`, images open; `U` quasi-compact: finitely many; affine over affine: separated, so finitely presented | holds | none |
| §1.27 route, gluing | `Scheme.OpenCover.exists_hom_mem_nonempty_representableBy` | library: Zariski sheaf on `Over S` represented over each member of an open cover is represented, with any target-local `P`; fppf sheaf is a Zariski sheaf | holds | none |
| §1.27, ampleness on the base | `isRelativelyAmple_iff_of_iSup_eq_top`, `IsRelativelyAmple.of_isPullback` | first: iff over opens with supremum `⊤`; second: any pullback square, no hypothesis on `g`; README uses them so | holds | none |
| §1.27, flat and finitely presented | `Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib `DescendsAlong @LocallyOfFinitePresentation` | both along `Surjective ⊓ Flat ⊓ QuasiCompact`; `U′ → U` is such; quasi-compact, quasi-separated from the relatively ample class | holds | none |
| §1.27 field case | `k` field, `G₀`, `X₀` finite type, `R` any `k`-algebra | finite type over a field: flat, finitely presented; base change keeps both; `isRelativelyAmple_iff_isAmple` needs `[IsAffine S]`: `Spec k`, `Spec R` affine | holds | none |
| §1.27 Check, trivial torsor | `P = G` | `[g,x] ↦ g⁻¹x` invariant under `(hg,hx)`: `Y = X`, `L_P = L` | true | none |
| §1.27 Check, `ℤ/2` over `ℚ` | `P = Spec ℚ(i)`, `X = G` | `(hp,hg) ↦ (hg)⁻¹hp = g⁻¹p`; inverse `p ↦ [p,e]`; `#Y(ℚ) = 0`, `#X(ℚ) = 2` | true | none |
| §1.27 Check, `GLₙ` on lines of `Rⁿ` | `g·ψ = ψ∘g⁻¹`; `n = 1` | `(ψ∘g⁻¹, gv) ↦ ψ(v)`; §1.15 has `g·φ := φ∘g⁻¹`; `n = 1`: `Y = Spec R`; lines of `E` = rank-one quotients of `E^∨` | true | none |
| scope sentence | the three named roadmaps on `main` | StableReduction §2.8: étale, cites the same Proposition 7.8; ModularCurves 0E = its Layer 0.5 by its table; AlgebraicModuli… §3.5: fppf, proper finitely presented, with comparisons | true | none |
| consumer line | QuasicoherentSheavesOnPrestacks §8.4 at this head | consumer: "`P ×^G X` is a scheme, flat and quasi-projective over R", descended module ample; §1.27's field case concludes that | matches | none |
| §§1.26–1.27 against the text merged from `main` | §1.14a, §5.13, §1.2, §1.17 | new sections cite §§0.3, 1.1, 1.13, 1.15, 1.16, 3.3 only; §1.15 now needs §1.14a, no cycle with §1.26–1.27 | unaffected | none |

- Source locators checked against the text: 1 (SGA1, Exposé VIII, Proposition 7.8, printed p. 174 read from the running head). The 15 targets of the seeded sample lie in untouched text that the change neither cites nor affects; the changed text flags no locator as unverified.
- Library declarations opened at the pins: 14 in Tau Ceti (`Descent/Ample.lean`, `Descent/Fpqc.lean`, `LineBundle/RelativelyAmple.lean`, `LineBundle/Ample.lean`, `GroupScheme/ContractedProduct.lean`, `CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`, `Sites/Big/Representability.lean`, `Morphisms/Flat/Descent.lean`) and 2 in Mathlib (`Morphisms/UniversallyOpen.lean`, `Morphisms/LocalFlatDescent.lean`); every name and file of the contract paragraph exists as cited. The pins are those of the previous head.
- Cross-roadmap citations resolved: 4 (StableReduction §2.8, ModularCurves 0E, AlgebraicModuliForArithmeticGeometry §3.5 on `main`; QuasicoherentSheavesOnPrestacks §8.4 at this head). Internal references resolved: Convention 3, §§0.3, 1.1, 1.13, 1.15, 1.16, 3.3.
- Record: no layer or item removed, renumbered or retitled by the pull request; its 4 deleted lines are the reworded scope, deferral and contract sentences.
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, no error. The change touches no Lean file, so no signature comparison or padding probe applies; §§1.26–1.27 are README-only targets, not headline theorems.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's fibre of `[X/G] → BG`, 5 clauses: field and group of finite type → §1.27's field case; linearized ample `L` → §1.27; torsor over `Spec R` → §1.15; `P ×^G X` → §1.16; flat quasi-projective scheme with ample twisted module → §1.27 through §1.26.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and StackPointsAndResidualGerbes (main) and the WeightedBlowUps pull request's change to this folder (open); nothing shared with the first three. Ample-sheaf descent: §1.26 owns the general statement; StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope records. Twists by torsors with a linearized relatively ample module: this roadmap alone. WeightedBlowUps adds other subjects under the same two numbers; the order is stated in both descriptions (C01).

Source independence: changed passages only; 6 passages compared with 1 source and 3 Tau Ceti docstrings (§1.26's statement against SGA1 VIII 7.8, its local-step sentence, §1.27's statement, route and affine-case sentence, the contract paragraph), none shared beyond forced lists of hypotheses; largest share of the added locators SGA1, 1 of 1; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.26 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8); §1.27 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of quotient stacks `[X/G]` in characteristic zero. Rests on README §§1.26–1.27, its consumer line and the SGA1 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
