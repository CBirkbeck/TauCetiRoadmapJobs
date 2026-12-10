# Review of SchemeAndStackFoundations (pull request #2450 at 595adc5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 169 changed lines since `8d192db`. The pull request's own change to this folder is line for line the one the previous review read (the head differs only by text merged from `main`), and it was checked again in full: §1.26 against SGA1, Exposé VIII, Proposition 7.8 (p. 174), §1.27 along its route over a general base and in its field case, every Tau Ceti and Mathlib declaration the two sections and the new contract paragraph name at the pins, all six Checks recomputed, the three roadmaps of the reworded scope sentence and the consumer's §8.4 read as they are now, and the linearization convention compared with the §2.23a that `main` has since added. Accepted, with no finding and no small correction; one format note, carried over from the previous review and not blocking, and nothing left for a human to decide.

## N01 — Two Checks use sections and declarations their targets' *Needs:* lines do not list

The conic Check of §1.26 (line 4355) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.27 (line 4447) uses the relative Proj of §0.3; neither *Needs:* line (lines 4341, 4424) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `ca60629`) accepted with no finding and no small correction. Its repaired items stay repaired at this head: the scope sentence owning §1.26 with StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 as cases ("along quasi-compact morphisms these are cases of §1.26"); §1.27 stated for a scheme `S` with "In particular, over a field"; the description's paragraph on this revision; the italic proposed names; the contract paragraph "for §§1.26–1.27, …".
- Its format note N01 (Check-only references missing from two *Needs:* lines) is not repaired: the two lines are unchanged. It is N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.26 against SGA1 VIII Prop. 7.8 | clause by clause (SGA1 line 6972, printed p. 174) | source: `g` faithfully flat quasi-compact, `L′` ample relative to `S′`, isomorphism of the two pullbacks with transitivity, `L` ample over `S`; README: the same in action form | agrees | none |
| §1.26, carrier of ampleness | `LineBundleClass.IsRelativelyAmple` at the pin | library: ample on preimage of every affine open; gives `QuasiCompact` and `QuasiSeparated`; source asks quasi-compact over the base: README hypothesis is not weaker | sound | none |
| §1.26, cited local step | `TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple` | library: `[IsAffine S] [IsAffine S'] [Flat p] [Surjective p]`, invariant sections of `a ^ n i`, `n i > 0`, loci cover; README sentence: same | matches | none |
| §1.26 Check 1, `p` an isomorphism | `S′ ×_S X′ ≅ X′` | `act_hom` and `lift_act` force `act = pr₂`; module datum `ψ∘ψ = ψ` gives `ψ = id`; `X = X′`, `L = L′` | true | none |
| §1.26 Check 2, affine `X′` | `isRelativelyAmple_of_isAffineHom`; `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` | library: only `[IsAffineHom f]`, any class; affine descent along surjective flat quasi-compact `p`, any base: the hypotheses of §1.26 | consistent | none |
| §1.26 Check 3, conic over `ℝ` | `x²+y²+z²=0`, modules of degree 2 and 1 | `O_{ℙ²}(1)\|_C` has degree 2; degree 1 on genus 0: `h⁰ = 1+1−0 = 2 > 0`, zero divisor of degree 1, a real point; `C(ℝ) = ∅` | true | none |
| §1.27 linearization cocycle | points `(g,h,x)`; `(e,e,x)` | left `L_{ghx} → L_x`; right `L_{g(hx)} → L_{hx} → L_x`; at `(e,e,x)`: `φ_e² = φ_e`, so `φ_e = id` | consistent | none |
| §1.27 against §2.23a (merged from `main`) | discrete `G`, `φ_g : g^*F ≅ F` | §2.23a: `φ_{gh} = φ_h ∘ h^*(φ_g)`, at `x`: `F_{ghx} → F_{hx} → F_x`; §1.27 at `(g,h,x)`: the same composite | same convention | none |
| §1.27 route, affine cover `U′` | affine open `U`, fppf trivializing covering | `UniversallyOpen.of_flat` needs `[Flat f] [LocallyOfFinitePresentation f]`: images open; `U` quasi-compact: finitely many; disjoint union affine, flat, finitely presented | holds | none |
| §1.27 route, gluing | `Scheme.OpenCover.exists_hom_mem_nonempty_representableBy` | library: Zariski sheaf on `Over S`, represented over each member of an open cover, is represented, with any target-local property; README uses it for affine opens | holds | none |
| §1.27, ampleness on the base | `isRelativelyAmple_iff_of_iSup_eq_top`, `IsRelativelyAmple.of_isPullback` | library: iff over opens with supremum `⊤`; stable under any pullback square; README: `L_{U′}` over `U′`, `L_{P,U}` over each `U` | holds | none |
| §1.27, flat and finitely presented | `Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib `DescendsAlong @LocallyOfFinitePresentation` | both along `Surjective ⊓ Flat ⊓ QuasiCompact`; `U′ → U` is such; quasi-compact and quasi-separated from the relatively ample class | holds | none |
| §1.27 field case | `k` field, `G₀`, `X₀` finite type, `R` any `k`-algebra | finite type over a field: flat, finitely presented; base change keeps both; `isRelativelyAmple_iff_isAmple` needs `[IsAffine S]`: `Spec k`, `Spec R` affine | holds | none |
| §1.27 Check, trivial torsor | `P = G` | `[g,x] ↦ g⁻¹x` invariant under `(hg,hx)`: `Y = X`, `L_P = L` | true | none |
| §1.27 Check, `ℤ/2` over `ℚ` | `P = Spec ℚ(i)`, `X = G` | `(hp,hg) ↦ (hg)⁻¹hp = g⁻¹p`; inverse `p ↦ [p,e]`; `#Y(ℚ) = 0`, `#X(ℚ) = 2` | true | none |
| §1.27 Check, `GLₙ` on lines of `Rⁿ` | `g·ψ = ψ∘g⁻¹`; `n = 1` | `(ψ∘g⁻¹, gv) ↦ ψ(v)`; agrees with §1.15's `g·φ := φ∘g⁻¹`; `n = 1`: `Y = Spec R`, `L_P = E^∨ = O(1)` of `Proj Sym E^∨` | true | none |
| scope sentence | the three named roadmaps on `main` | StableReduction §2.8: étale, cites the same Proposition 7.8; ModularCurves 0E = its Layer 0.5 by its numbering table; AlgebraicModuli… §3.5: fppf, proper finitely presented, comparison | true | none |
| consumer line | QuasicoherentSheavesOnPrestacks §8.4 at this head | consumer: "`P ×^G X` is a scheme, flat and quasi-projective over R", module descended from `L` ample; §1.27 field case concludes exactly that | matches | none |

- Source locators checked against the text: 1 (SGA1, Exposé VIII, Proposition 7.8, printed p. 174 read from the running head). The 15 targets of the seeded sample lie in untouched text that the change neither cites nor affects.
- Library declarations opened at the pins: 14 in Tau Ceti (`Descent/Ample.lean`, `Descent/Fpqc.lean`, `LineBundle/RelativelyAmple.lean`, `GroupScheme/ContractedProduct.lean`, `CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`, `Sites/Big/Representability.lean`, `Morphisms/Flat/Descent.lean`, `CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean`) and 2 in Mathlib (`Morphisms/UniversallyOpen.lean`, `Morphisms/LocalFlatDescent.lean`); every name and file of the new contract paragraph exists as cited. The pins are those of the previous head.
- Cross-roadmap citations resolved: 4 (StableReduction §2.8, ModularCurves 0E, AlgebraicModuliForArithmeticGeometry §3.5 on `main`; QuasicoherentSheavesOnPrestacks §8.4 at this head). Internal references resolved: Conventions 3 and 5, §§0.3, 1.1, 1.13, 1.15, 1.16, 3.3.
- Record: no layer or item removed, renumbered or retitled; the 4 deleted lines are the reworded scope and contract sentences. The change against the merge base is identical, line for line, to the change the previous review read.
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, and no error. The change touches no Lean file, so no signature comparison or padding probe applies; §§1.26–1.27 are README-only targets, not headline theorems.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's fibre of `[X/G] → BG`, 5 clauses: field and group of finite type → §1.27's field case; linearized ample `L` → §1.27; torsor over `Spec R` → §1.15; `P ×^G X` → §1.16; flat quasi-projective scheme with ample twisted module → §1.27 through §1.26.

Overlap check: read ModularCurves, FunctorOfPoints and PurityForFlatCohomology (main) and StackPointsAndResidualGerbes and PurityForFlatCohomology (open). Ample-sheaf descent: §1.26 owns the general statement; StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope records. Twists by torsors of schemes with a linearized relatively ample module: this roadmap alone. Nothing else shared. The two open pull requests whose heads conflict with this one in this folder are both named, with their order, in the description.

Source independence: changed passages only; 6 passages compared with 1 source and 3 Tau Ceti docstrings (§1.26's statement against SGA1 VIII 7.8, its local-step sentence, §1.27's statement, route and affine-case sentence, the contract paragraph), none shared beyond forced lists of hypotheses; largest share of the added locators SGA1, 1 of 1; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8); §1.27 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of quotient stacks `[X/G]` in characteristic zero. Rests on README §§1.26–1.27, its consumer line and the SGA1 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
