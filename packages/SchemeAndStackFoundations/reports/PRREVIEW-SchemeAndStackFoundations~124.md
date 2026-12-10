# Review of SchemeAndStackFoundations (pull request #2450 at 6487559)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 117 changed lines since `8767275`. The two added sections were checked in full: the statement of §1.26 against SGA1, Exposé VIII, Proposition 7.8 (p. 174), every Tau Ceti and Mathlib declaration they cite at the pin, all six Checks recomputed, the route of §1.27 step by step, and the consumer line against QuasicoherentSheavesOnPrestacks §8.4. The mathematics is right. The one finding is about ownership: §1.26 makes this roadmap a second owner of effective polarized descent over a general base, which AlgebraicModuliForArithmeticGeometry §3.5 on main already claims, and neither text says which one owns it. There are also three small corrections (the generality of §1.27, the pull request's description, the order relative to a conflicting pull request) and two format notes; nothing is left for a human to decide.

## R01 (P2) — §1.26 makes this roadmap a second owner of effective polarized descent over a general base, which AlgebraicModuliForArithmeticGeometry §3.5 on main already claims, and neither text says which one owns it

Why it matters: once this merges, two roadmaps plan the same theorem. Three roadmaps on main (StableReductionPartII, PELModuli, LogicAndDefinabilityInNumberTheoryPartII) take it from AlgebraicModuliForArithmeticGeometry §3.5's `ModuliDescent.polarizedDescentComparison`, and QuasicoherentSheavesOnPrestacks will take it from §1.26 through §1.27. Implementers would then build it twice.

How I know: AlgebraicModuliForArithmeticGeometry/README.md, line 1642, states that for an fppf cover `S′ → S` and `Y′ → S′` proper and finitely presented, with a relatively ample `L′` carrying compatible descent data, the pair descends with `L` relatively ample, and adds "this general-base descent is proved here". Its scope (line 10235) lists "polarized descent over a general base". §1.26 (lines 4326–4336) gives the same conclusion for every `X′` with a relatively ample class, along every faithfully flat quasi-compact `p`. Proper finitely presented `Y′` over a quasi-compact fppf cover falls under both. AlgebraicModuliForArithmeticGeometry consumes this roadmap (its §3.5 *Needs:* SchemeAndStackFoundations §§1.2, 1.4, 1.8, 1.9, 1.11), so this roadmap comes earlier and is the right owner of the general statement. It cannot cite that roadmap, and §1.27 needs the quasi-projective, non-proper case, which §3.5 does not cover. The README records only the StableReduction case (line 4340). It does not mention AlgebraicModuliForArithmeticGeometry §3.5 or the projective relative curves of ModularCurves 0E. The untouched scope line 9636–9637 still assigns "descent of quasi-projective schemes along finite locally free coverings with a compatible ample sheaf" to StableReduction Layer 2 and ModularCurves 0E, although §1.26 now contains that case.

Smallest change: keep §1.26 and record its ownership in `## Scope and ownership` (or beside the existing AlgebraicModuliForArithmeticGeometry line in `## Downstream consumers`, so that no supplier edge points upward). One sentence would do, for example: "§1.26 owns effective descent of schemes with a compatibly descended relatively ample module along faithfully flat quasi-compact morphisms. StableReduction §2.8 (étale `p`), ModularCurves 0E (projective relative curves) and AlgebraicModuliForArithmeticGeometry §3.5 (`ModuliDescent.polarizedDescentComparison`, proper finitely presented schemes along fppf covers) state special cases." Lines 9636–9637 would then point to §1.26.

## C01 — §1.27 is stated over a field, although neither its route nor §1.26 uses one

A consumer that twists over a base that is not a field, such as a family over `S` or an integral model, cannot use the statement as written. The library's own affine case is already general.

The route uses `k` only to make `X_{R′} → Spec R′` flat and of finite presentation (lines 4400–4401). §1.26 holds over any `S`. The cited Tau Ceti affine case, `CategoryTheory.Sheaf.Torsor.exists_isAffineHom_nonempty_contractedProduct_representableBy` (`TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean`), holds over any scheme `S` for any group scheme `G` (its docstring: "No hypothesis on `G` is needed").

If the author wants the foundations statement in full, §1.27 could take: a scheme `S`, a group scheme `G` flat and locally of finite presentation over `S` (§1.15's standing hypothesis), `X → S` with an action, `L` a `G`-linearized module whose class is relatively ample for `X → S`, and a torsor `P`. The conclusion would be a scheme `Y → S` with `L_P` relatively ample, and `Y` flat, or of finite presentation, over `S` whenever `X` is. The proof is the same route, Zariski-locally on `S`. The present field statement is then the instance QuasicoherentSheavesOnPrestacks §8.4 uses. This is an offer, not a requirement.

## C02 — The pull request's description does not say that it revises SchemeAndStackFoundations

The description presents the pull request as adding one roadmap folder, "`TauCetiRoadmap/QuasicoherentSheavesOnPrestacks` (README, `Suggested.lean`, `metadata.toml`)". Its validation line also says that no file outside that folder changed, so a reader takes this roadmap's README to be untouched. In fact the pull request revises SchemeAndStackFoundations on main with 117 added lines and no deletions. A sentence would fix this: "It also revises SchemeAndStackFoundations, adding §1.26 (effective descent along a faithfully flat quasi-compact morphism of schemes carrying a compatibly descended relatively ample invertible module; SGA1 VIII 7.8), §1.27 (twists of quasi-projective schemes with a linearized ample module by torsors, used by QuasicoherentSheavesOnPrestacks §8.4), a consumer line and the SGA1 reference; no section is removed or renumbered."

## C03 — The order relative to #5133, which conflicts with this change in the same README, is not stated

#5133, by the same author, also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`. Its head conflicts with this one because both append to the end of `## References`. Neither description says which one is rebased on the other. One line in this description, naming the pull request that merges first, settles it.

## N01 — §1.27 sets three of this roadmap's README-only names in code font

`contractedProduct_baseChange`, `contractedProduct_trivial` (lines 4388, 4422) and `sheaf_stack` (line 4399) are not declared in `Suggested.lean`. Convention 5 sets such names in italics, as §1.27 already does for *GroupSpace.ofGroupScheme*.

## N02 — The declarations §§1.26–1.27 consume are not listed in `## Exact supplier contracts`

The contracts list §1.1a's descent declarations (lines 9877–9880). The new ones are not there: `TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple`, the `LineBundleClass.IsRelativelyAmple` lemmas, `contractedProductCompIsoOfSection`, `AlgebraicGeometry.Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`, and Mathlib's `UniversallyOpen.of_flat`.

## Previous findings

- The previous review read another pull request's head (#5133 at `0bd3bce`). It had no findings and no small corrections. Its two format notes, on the wording at the end of §2.23b and on an AutomorphicBundles consumer line for §2.23a, concern text this head neither contains nor touches, so they do not apply here.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.26 against SGA1 VIII Prop. 7.8 | hypotheses and conclusion, clause by clause | source: `g` fpqc and quasi-compact, `L′` ample relative to `S′`, transitivity, `L` ample over `S`; README: the same, with qc and qs of `X′→S′` from `IsRelativelyAmple` | agrees | none |
| §1.26, qc of `X′ → S′` | Tau Ceti `IsRelativelyAmple.quasiCompact`, `.quasiSeparated` | each preimage of an affine carries an ample class, so it is qc and qs, matching EGA II 4.6.1's standing qc | holds | none |
| §1.26 Check 1, `p` an isomorphism | `S′ ×_S X′` | `(s,x)` with `p s = p(πx)` forces `s = πx`, so `S′×_S X′ ≅ X′` and `lift_act` forces `act = pr₂`; module datum `ψ` with `ψ∘ψ = ψ`, so `ψ = id` | true | none |
| §1.26 Check 2, affine `X′` | `isRelativelyAmple_of_isAffineHom`; `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` | no hypothesis besides `IsAffineHom`; Tau Ceti needs surjective, flat, qc `p` and affine `X′`, as §1.26 gives | consistent | none |
| §1.26 Check 3, conic over `ℂ/ℝ` | `x²+y²+z²=0`, `M` of degree 1 | `O_{ℙ²}(1)|_C` pulls back to `O(2)` (degree 2); `χ(M) = 1 + 1 = 2`, so `h⁰ ≥ 2`; the zero divisor has degree 1, so it is a real point; `C(ℝ) = ∅` | true | none |
| §1.26 negative control | SGA1 VIII 7.10(i) | without `L′`: a non-effective datum on a smooth proper threefold over a quadratic extension; consistent with `L′` being needed | consistent | none |
| §1.27 linearization convention | points `(g,h,x)` | `(μ×1)^*φ : L_{(gh)x}→L_x`; `pr₂₃^*φ∘(1×a)^*φ : L_{g(hx)}→L_{hx}→L_x`; at `(e,e,x)`, `φ_e∘φ_e = φ_e`, so `φ_e = id` | agrees with EquivariantIntersectionTheory §1.1 | none |
| §1.27, trivial torsor | `P = G_R` | `[g,x] ↦ g⁻¹x` gives `Y = X_R`, `L_P = L_R` | true | none |
| §1.27 Check, `ℤ/2` over `ℚ` | `P = Spec ℚ(i)`, `X = G` | `(hp,hg) ↦ (hg)⁻¹hp = g⁻¹p`, invariant; `#Y(ℚ) = 0` against `#X(ℚ) = 2` | true | none |
| §1.27 Check, `GLₙ` on `ℙ(kⁿ)` | frame torsor, `g·ψ = ψ∘g⁻¹` | `(gh)·ψ = ψ∘h⁻¹g⁻¹ = g·(h·ψ)`; `(ψ∘g⁻¹, gv) ↦ ψ(v)`, invariant; lines of `E` = `relativeProj (Sym E^∨)`, as §5.4's `ℙ(E)` | true | none |
| §1.27 route, finite subcover | Mathlib `UniversallyOpen.of_flat` | needs `[Flat f] [LocallyOfFinitePresentation f]`, which fppf members have; `Spec R` qc gives finitely many affines; `R′ = ∏` is fp and faithfully flat | holds | none |
| §1.27 route, flat and fp descend | Tau Ceti `Flat.descendsAlong_…_quasicompact`; Mathlib LFP `DescendsAlong` instance | both along surjective, flat, qc; `Spec R′→Spec R` is such; qcqs from `IsRelativelyAmple`, so fp | holds | none |
| §1.27 generality (C01) | Tau Ceti affine case | library: any `S`, any `G`; README: field `k`, `G` affine of finite type | narrower than needed | C01 |
| consumer line | QuasicoherentSheavesOnPrestacks §8.4 at this head | §8.4: char-0 field, affine `G` of finite type, quasi-projective `X` with linearized ample `L`, torsor over `Spec R`; §1.27: same hypotheses | matches | none |
| R01 overlap | AlgebraicModuliForArithmeticGeometry §3.5 | §3.5: fppf cover, `Y′` proper fp, `L` relatively ample after descent; §1.26: fpqc qc `p`, any `X′`; common: proper fp over qc fppf | two owners | R01 |
| SGA1 page note | PDF page against printed page | PDF page 187 is printed 171; PDF page 190 is printed 174 | offset 16 | none |

- Source locators checked: 1 (SGA1, Exposé VIII, Proposition 7.8, printed p. 174, in the arXiv:math/0206203v2 text), and the page offset on two pages. The seeded sample's 15 targets lie in untouched text that the change neither cites nor affects.
- Library declarations opened at the pin: 17. Tau Ceti: `TauCeti.DescentDatum` (`CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean`), `exists_baseChange_hom_isIso_of_isAmple` (`AlgebraicGeometry/Descent/Ample.lean`), `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` (`Descent/Fpqc.lean`), `IsRelativelyAmple` with `isRelativelyAmple_of_isAffineHom`, `isRelativelyAmple_iff_isAmple`, `.of_isPullback`, `.quasiCompact` and `.quasiSeparated` (`LineBundle/RelativelyAmple.lean`), `IsAmple` (`LineBundle/Ample.lean`), `contractedProductCompIsoOfSection` (`CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`), `exists_isAffineHom_nonempty_contractedProduct_representableBy` (`AlgebraicGeometry/GroupScheme/ContractedProduct.lean`), `Flat.descendsAlong_surjective_inf_flat_inf_quasicompact` (`Morphisms/Flat/Descent.lean`). Mathlib: `UniversallyOpen.of_flat`, `MorphismProperty.DescendsAlong`, the `LocallyOfFinitePresentation` descent instance (`Morphisms/LocalFlatDescent.lean`) and `LocallyOfFinitePresentation`.
- Cross-roadmap citations resolved: StableReduction §2.8 (main, the étale case, as stated) and QuasicoherentSheavesOnPrestacks §8.4 (this head). Internal references resolved: Convention 3, §§0.3, 1.1, 1.13, 1.15, 1.16 and 3.3.
- Record: no layer or item is removed, renumbered or retitled. The ids 1.26 and 1.27 do not occur at the merge base. No line is deleted.
- Changes outside the folder: none beyond the pull request's own folders (QuasicoherentSheavesOnPrestacks, ReductiveGroups).
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 162 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`. The change touches no Lean file, so no padding probe applies, and §§1.26–1.27 are not headline theorems.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's base change of `[X/G] → BG`, 5 clauses: field and `G` → §1.27's hypotheses; linearized ample `L` → §1.27; torsor `P` over `Spec R` → §1.15; `P ×^G X` → §1.16; a flat quasi-projective scheme with ample descended module → §1.27, through §1.26.

Overlap check: read FunctorOfPoints, PurityForFlatCohomology and ModularCurves (main), and EtaleCohomologyFoundations, StackPointsAndResidualGerbes and VirtualFundamentalClassPartII (open). Ownership was also searched by object across every open head and main. Shared objects and their owners:
- Ample-sheaf descent: ModularCurves 0E owns the projective relative curve case and StableReduction §2.8 the étale case, both earlier and both special cases of §1.26. AlgebraicModuliForArithmeticGeometry §3.5 also claims it over a general base (R01).
- `G`-linearizations: EquivariantIntersectionTheory §1.1 owns the carrier, with the same convention `a^*L ≅ pr₂^*L`. §1.27 spells out the hypothesis without a carrier, and that roadmap consumes this one.
- Twists of quasi-projective schemes by torsors: this roadmap alone.

Source independence: changed passages only. 5 passages were compared with 1 source and 2 Tau Ceti docstrings: §1.26's statement against SGA1 VIII 7.8; its local-step sentence against `Descent/Ample.lean`; §1.27's affine-case sentence and route against `GroupScheme/ContractedProduct.lean`; and the reference entry. Nothing is shared with SGA1 beyond the forced list of hypotheses. One twelve-word run is shared with a Tau Ceti docstring that states the same theorem. The largest share of the locators the change adds is SGA1, 1 of 1. Contents were not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8). §1.27 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's (2010) perfectness of quotient stacks `[X/G]` in characteristic zero. This rests on README §§1.26–1.27, its consumer line, and QuasicoherentSheavesOnPrestacks §8.4 at this head.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
