# Review of FunctorOfPoints (pull request #2465 at 85fad51)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: faithfully flat descent of modules as a stack on the algebraic fpqc site, the central theorem of Layer 2, is statable at the pins with one four-line definition, yet `Suggested.lean` omits it and its module docstring says it needs new carriers. No false mathematics was found in the README; every sampled locator supports its statement, and the earlier finding (two specifications in one folder) is repaired. There are five small corrections and three format notes, none blocking. The relation of the native development to Mathlib's scheme theory is left for the human reviewers.

## R01 (P2) — The fpqc stack theorem for modules is statable at the pins, and `Suggested.lean` says it is not

The acceptance test for Layer 2 is empty: the module docstring of `Suggested.lean` (lines 18–20) lists "Layer 2's coherent module families, ordinary-descent/coalgebra comparison and stack theorem" among the targets "requiring new roadmap carriers", so an implementation of §2.3 is tested against nothing. The stack theorem of step 4 of §2.3 (README line 342, the theorem the pullback equivalence is deduced from) needs no new carrier. On a scratch copy of the file the following elaborates at the pins, `sorry` the only warning:

```lean
/-- `A ↦ ModuleCat A` with extension of scalars, on the affine site (§1.5). -/
noncomputable def moduleFamily (R : Type u) [CommRing R] :
    Pseudofunctor (LocallyDiscrete ((CommAlgCat.{u} R)ᵒᵖ)ᵒᵖ) Cat :=
  ((unopUnop (CommAlgCat.{u} R) ⋙
      forget₂ (CommAlgCat.{u} R) CommRingCat.{u}).toPseudofunctor).comp
    CommRingCat.moduleCatExtendScalarsPseudofunctor

/-- Faithfully flat descent of modules (§2.3, step 4). -/
theorem moduleFamily_isStack (R : Type u) [CommRing R] :
    (moduleFamily R).IsStack (fpqcTopology R) := by
  sorry
```

It uses Mathlib's `Functor.toPseudofunctor` (`CategoryTheory/Bicategory/Functor/LocallyDiscrete.lean:114`), `Pseudofunctor.comp`, `CommRingCat.moduleCatExtendScalarsPseudofunctor` (`Algebra/Category/ModuleCat/Pseudofunctor.lean:60`), `Pseudofunctor.IsStack` (`CategoryTheory/Sites/Descent/IsStack.lean:49`) and the file's own `fpqcTopology`. The statement is the intended one in the degenerate cases: the empty family covers only the zero algebra, where `ModuleCat 0` and the descent category of the empty family are both terminal; `ℤ → ℚ` is not a cover, so the failure of faithfulness in the third Check of §2.3 is no counterexample.

The smallest change: add the definition and the theorem under a `Layer 2` section comment (any name; the README's is `moduleCatExtendScalarsPseudofunctor_isStack`), and remove "and stack theorem" from the docstring's list. The point-indexed `Module F` and the pullback equivalence do need a new category and may stay in that list.

## C01 — `formallyEtale_iff` holds by unfolding the three definitions

In `Suggested.lean` (lines 239–245) the theorem is proved in five lines by splitting `Function.Bijective` into its two halves, so as a target it asks an implementer for nothing; it is also the only statement in the file that uses `liftingMap`, `FormallySmooth`, `FormallyUnramified` or `FormallyEtale`. If it is a sanity check on the three definitions, mark it as one. A statement that would test them, and elaborates at the pins on a scratch copy: for `f : X ⟶ Y` over `Spec R`, Mathlib's `AlgebraicGeometry.FormallyUnramified f.left` iff `FormallyUnramified ((pointsFunctor R).map f)`. That is the README's `formallyUnramified_iff_points` of §5.3, which the docstring wrongly groups with the comparisons that wait for SchemeAndStackFoundations §4.1: the unramified class is Mathlib's (`AlgebraicGeometry/Morphisms/FormallyUnramified.lean:54`).

## C02 — `fractionMap` and `valuativeMap` are used by no statement of the file

`Suggested.lean` keeps definitions only to make a headline statable; these two (lines 250–261) occur in no theorem, and the two Layer 6 theorems are stated with Mathlib's `ValuativeCommSq` instead. The comparison of §6.1 that they stand for is statable, and elaborates on a scratch copy: for `f : X ⟶ Y` over `Spec R`, `ValuativeCriterion.Existence f.left` iff `valuativeMap ((pointsFunctor R).map f) V` is surjective for every valuation ring `V : CommAlgCat R`. (Mathlib's `ValuativeCommSq`, `AlgebraicGeometry/ValuativeCriterion.lean:54`, takes any fraction field `K` of `R`, so the two sides agree up to the isomorphism `K ≅ FractionRing V`.) State it, or say in the docstring that the two definitions are prototypes for the README's native criteria.

## C03 — Two names of §6.2 denote the native statement in the README and the LRS statement in the Lean file

README lines 1140–1146 give `universallyClosed_iff_isClosedMap_affineSpace` and `universallyClosed_iff_dvr` to theorems about morphisms `F ⟶ G` of locally representable functors; `Suggested.lean` (lines 264–275) declares theorems of those names for `X Y : Scheme`, with docstrings calling them "the LRS comparison target". A reader matching prose to formal statement finds a different carrier, and an implementer can discharge the Lean statements from Mathlib's scheme theory without touching the native criteria the README asks for. Either give the Lean declarations names of their own (and one sentence in §6.2 stating the LRS forms as comparison targets), or move the README's names to the comparison paragraph. The hypotheses agree with Stacks 05JX (quasi-compact) and 05JY (finite type, locally Noetherian target) in both files.

## C04 — `algSpecHomEquivAlgHom` is listed as a Mathlib supplier

"Exact supplier contracts", From Mathlib, LRS comparisons (README line 1431) lists `algSpecHomEquivAlgHom` beside `algSpec`; §4.1 (line 762) correctly calls it Tau Ceti's. At the pins it is declared only in Tau Ceti (`TauCeti/AlgebraicGeometry/Scheme/SpecOver.lean:106`). Move it to the From Tau Ceti list.

## C05 — The Zariski tangent space comparison of §5.1 needs the base to be the field

README lines 991–993 say "For `k` a field, `X` any LRS-scheme over `k` and `x` a `k`-rational point" while `pointsFunctor` and `tangentSpace` are taken over the roadmap's standing base `R`. With `R ≠ k` the statement fails: for `R = ℚ`, `k = ℚ(t)`, `X = Spec k` and `x` the identity, `tangentSpace` is `Der_ℚ(k, k)`, of dimension one, and the stalk is the field `k`, with cotangent space zero. Write "For `R = k` a field"; this is the hypothesis `κ(x) = κ(s)` of Stacks 0B2E.

## N01 — Mandatory routes and wording that describes a state of the text

A proof sketch names a route without making it mandatory; several sentences forbid routes ("do not reprove effective module descent … through LRS-schemes", line 321; "do not prove these closure results by transporting through §4.4", line 610; "the native proof must not use their LRS versions", line 690). Others read as history: "Keep `generate_away_mem_zariskiTopology` …" (line 164; these three names exist nowhere at the pins), "Use this native name until the comparison … is proved" (line 155), "The existing proposed Lean carrier" (line 56), "work to be supplied" (line 351). Whether the independence is a requirement is for the human reviewers (below); the wording would be timeless as "the native route uses only …".

## N02 — Sections that state theorems without a locator

§§2.5, 2.6, 3.1, 3.4, 3.5, 3.7, 4.1–4.3, 4.5, 4.6, 5.2, 7.1 and 7.4 carry no source locator at their claims.

## N03 — "Scope and ownership" lists the formal lifting properties of Layer 5 in two consecutive bullets

Lines 1321–1326: the first bullet ends with "the points form of formal smoothness, unramifiedness and étaleness", the second opens with the same three. One bullet would do.

## Questions for the author

- Step 3 of §2.3 asks for a module-specific equivalence between comonad coalgebras and ordinary descent data. The header of Mathlib's `CategoryTheory/Sites/Descent/DescentDataAsCoalgebra.lean` announces the general comparison (for a pseudofunctor to adjunctions, when pullbacks exist and base-change maps are isomorphisms) as planned work. Is the general statement, with modules as its instance, the intended target? I could not tell from the text, and did not search Mathlib's open pull requests.

## Verified sound

Previous review (head 0753224), finding by finding. R01 (two specifications in the folder): repaired; the folder holds `README.md`, `Suggested.lean`, `metadata.toml`, and the README is the revised specification. C01 (finite generation in §7.2): repaired, "Finite generation of `M` is not required" (line 1194) and no `Module.Finite` in the Lean statement. C02 (chart locus): repaired, "the ideal-valued algebraic chart locus" (line 1198). C03 (Check that could not fail): repaired, "The inclusion `2ℤ → ℤ` becomes an isomorphism over `ℤ[1/2]` but not over `ℤ_(2)`" (line 357). C04 (order of deduction in the descent section): repaired, step 4 "Deduce the stack and presheaf statements". C05 (guide to the build): repaired, the sentence is gone. C06 (FlagVarieties, SchubertGeometry): repaired, "this does not assert a dependency" (line 1295). C07 (description): repaired, the description describes this head. N01: repaired by the Naming paragraph (lines 114–115). N02: repaired, the 33 tags cited in the text are those of References. N03: partly (N02 here). N04: repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 topologies; `affineTopology_le` | `R × R`; zero algebra, `n = 0`; `{ℤ→ℤ[1/p], ℤ→ℤ_(p)}`; `ℤ→ℚ`; probe | idempotent localizations; empty product faithfully flat only over `0`; `ℤ[1/f]` over `ℤ_(p)` only for `f = 0`, over `ℤ[1/p]` iff `p ∣ f`; not faithfully flat; probe fails | holds; 022A is Section 34.9 | none |
| 1.2 pseudofunctors and fibred categories | Mathlib `IsFibered (forget F)`, fibre equivalence | `FiberedCategory/Grothendieck.lean:77`, `:134`: both at the pin, as the README says | holds; 02XJ is Section 4.33 | none |
| 1.3 discrete stacks | field with 2, 3 elements | `kˣ` trivial, of order 2 | holds; 003S, 042Y are Sections 4.35, 8.6 | none |
| 2.2 affine case | Strickland Proposition 2.47 | equivalence by evaluation at the tautological point of an affine functor (strickland-formal-schemes line 645) | holds; source supports it | none |
| 2.3 fpqc invariance; stack theorem | `ℝ→ℂ`; `ℤ→ℤ[1/2]×ℤ_(2)`; `ℤ→ℚ`; zero algebra; statability | involution; `ℤ/2 ⊗ ℤ_(2) = ℤ/2 ≠ 0`; `id` and `0` on `ℤ/2` both go to `0`; terminal categories; elaborates | holds; statable and absent | R01 |
| 2.4 module finiteness | `k[x_i]/(x_i)`; `⊕_ℕ k`; extension of f.p. by f.p. | cyclic, kernel not f.g.; not f.g. after field extension; f.p. | holds; 00EO is Lemma 10.23.2, 08XB Subsection 35.4.23 | none |
| 2.6 affine morphisms | `F = ∗ = h_R` | `Module F ≌ ModuleCat R`; affine morphisms to `∗` are the `h_A`; fibre over `x` is `h_(𝒜_x)` | holds | none |
| 2.7 algebra finiteness | `A[t]`; `k[x_i]/(x_i)`; `A[t]/(tⁿ)` | f.p. algebra, not module-finite; module-finite, kernel not f.g.; free of rank `n` | holds; 00F2, 05N4 are Sections 10.6, 10.126 | none |
| 3.1 `V(I)`, `D(I)` | `B = 0`; `(xy) ⊂ k[x,y]`; `(2,x) ⊂ ℤ[x]`; `I*J` against `I⊓J` | `V(⊤)(0)` one point; `V(I⊓J) ⊆ V(IJ)`; complement of a codimension-two point; `D(I)⊓D(J) = D(IJ)` | holds | none |
| 3.2 open, closed subfunctors | units, `{0}`, nilradical in `𝔸¹`; idempotents `h_(R×R)` | `I = (t)`; `I = (t)`; neither; `e = 0` is `V(e) = D(1−e)` | holds (`R ≠ 0`) | none |
| 3.3, 3.5 `IsLocallyRepresentable`, pullback | empty cover; `F` representable; `H` not a sheaf; probe | empty functor passes with `ι` empty; cover `⊤`, `I = ⊤`; `hH` needed; probe fails | holds | none |
| 3.6 LFT, LFP, colimit criterion | `⊔_ℕ h_R`; `R[t_i]`; identity of `h_(R[t_i])`; two forms of the relative criterion | idempotent partitions are finite data; not LFP; cartesian square; equivalent by passing to the diagram under `A_i` | holds; 01ZC is Proposition 32.6.1 (affine `T_i`, no hypothesis on `f`), 049I Section 70.3 | none |
| 4.1 points functor; full, faithful; three topology equalities | `∅`; `Spec R ⊔ Spec R` at `R×R`, `0`; affine fpqc and fppf covers; probe | one point only at `0`; 4, 1; refined by finite flat (finitely presented) affine families; probe fails | holds | none |
| 4.2 sheaf equivalence | `𝔸¹`, `𝔾_m`; infinite disjoint union | `A`, `Aˣ`; limit over affine opens is a product | holds | none |
| 4.3 immersion dictionary | `∅ → X`; `ℙ¹` at `k[x]`; `V(t²)`; probe | `I = ⊥`; `x`, `1−x` non-units, charts on `A_x`, `A_(1−x)`; `V(t²) ≠ V(t)`; probe fails | holds | none |
| 4.4 `isLocallyRepresentable_iff`, `pointsFunctor_isLocallyRepresentable` | `R = 0`; `ι : Type u`; probe | empty scheme and zero algebra only; gluing indexed in `Type u`; probe fails | holds; 01JJ is Lemma 26.15.4, hypotheses match | none |
| 4.5 absolute comparison | `specULiftZIsTerminal` | Mathlib `AlgebraicGeometry/Limits.lean:50` | holds | none |
| 5.1 tangent spaces | `μ_p/𝔽_p`; cusp; `R = ℚ`, `k = ℚ(t)`, `X = Spec k` | `k`; `k²`; `Der_ℚ(k,k)` of dimension 1 against cotangent space 0 | holds with `R = k`; 0B2E is Lemma 33.16.5 with `κ(x) = κ(s)` | C05 |
| 5.3 lifting maps; `formallyEtale_iff` | origin of `𝔸¹` at `k[ε]`; `k[t]/(t²)`; `μ₂`, `𝔽₂[u]/(u⁴)`; unfolding | `ε` does not lift; `0`, `ε` collide; `(1+u+cu²+du³)² = 1+u² ≠ 1`; proved in file | holds; padding | C01 |
| 5.4 smooth, étale, unramified | `𝔸¹`; `A[1/f]`; origin; `ℤ→ℚ` | smooth, `t ↦ t+ε` not unique; étale; unramified, not smooth; formally étale, not finitely presented | holds; 02H6, 02HM are Lemmas 37.11.7, 37.8.10; 02H7 Section 37.6 | none |
| 6.1 valuative maps | 01KF, 01KZ, 01L0, 0BX5 hypotheses; comparison with `ValuativeCriterion.Existence` | quasi-compact; none; quasi-separated; finite type and quasi-separated; elaborates | holds; definitions unused | C02 |
| 6.2 DVR criteria; `universallyClosed_iff_isClosedMap_affineSpace`, `universallyClosed_iff_dvr` | 05JX, 05JY, 0208, 0207, 00PH; `𝔸¹_ℤ` at `ℤ_(p)`; doubled origin; probe | quasi-compact; finite type, locally Noetherian; finite type; locally finite type; local domain not a field; `1/p` does not extend; two lifts; probe fails | holds; names shared by two carriers | C03 |
| 7.2 Grassmannian; `Module.Grassmannian.isLocallyRepresentable` | `M = 0`, `k = 1`; `k = 0`; `⊕_ℕ R`, `k = 1`; `ℤ_(p)`; probe | empty functor (point at `0`); `h_R`; point with only `e_n ≠ 0` in one chart; `(p)` no point; probe fails | holds; 089T is Lemma 27.22.1 | none |
| 7.3 projective space | `n = 0`; `A = 0`; `(2,1+√−5) ⊂ ℤ[√−5]`; `Spec Sym(L)` over `ℙ¹` | one point; one point; non-free quotient of `A²`; total space of `𝒪(−1)`, blow-up of `𝔸²` | holds; 01NE, 01NG are Lemmas 27.13.1, 27.13.3 | none |
| 7.4 Weil restriction | `ℂ/ℝ`, `𝔾_m`; `A[ε]/A`, `D(t)` | `ℂˣ`; `t₀+t₁ε` unit iff `t₀` unit | holds | none |
| Supplier contracts | `algSpecHomEquivAlgHom`; `pointsSheaf_obj`; `DescentDataAsCoalgebra` | Tau Ceti `Scheme/SpecOver.lean:106`; `rfl` at `Algebra/Category/CommAlgCat/Fppf.lean:165`; comparison with `DescentData` is announced, absent | one misattribution | C04 |

- Source locators checked against the text: 36 (33 Stacks tags by number and title, 16 of them by statement; strickland-formal-schemes Definition 2.42 line 595, Proposition 2.47 line 645, Proposition 3.3 line 1260).
- Library declarations opened at the pin: 31 (Mathlib `fpqcPrecoverage` `AlgebraicGeometry/Sites/Fpqc.lean:61`, `comonadicExtendScalars` `ModuleCat/Descent.lean:62`, `coalgebraEquivalence` `Descent/DescentDataAsCoalgebra.lean:144`, `descentDataEquivalence` `Descent/DescentDataPrime.lean:320`, `universallyClosed_eq_universallySpecializing` `Morphisms/UniversallyClosed.lean:168`, `ValuativeCommSq` `ValuativeCriterion.lean:54`, `Module.Grassmannian.functor`; Tau Ceti `fppfTopology` `Algebra/Category/CommAlgCat/Fppf.lean:61`, `pointsSheaf` `:155`, `schemeHomEquiv` `Grassmannian/Points.lean:405`, `exists_map_eq_of_isLocalized_span` `RingTheory/Grassmannian/Localization.lean:220`, `SchemePresheaf` `AlgebraicSpace/Basic.lean:68`, `qcohPseudofunctor`, among others). Neither pin has the 05JX or 05JY criterion, nor a stack theorem for modules.
- Cross-roadmap citations resolved: 15 (SchemeAndStackFoundations §§1.1, 1.3, 1.22, 2.9, 4.1, 4.6, 4.14; AlgebraicModuliForArithmeticGeometry §§1.1, 1.3, 3.4; ModularCurves §§0.6–0.7; AlgebraicVectorBundles sections; ReductiveGroups Layers 1–2; SemiringSchemes §§4.1, 5.3 at its open head, which cites §§0.1, 3.2–3.3, 4.1, 4.4–4.5 here, all present).
- Automatic checks: the targeted build passes; no `set_option`, no sorry'd data, no change outside the folder; one form check failed (seven backticked names, below).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (15 admitted theorems, 1 proved). The elaborated types of all 36 declarations were compared with the README: no binder lost.
- One-tactic probe on a scratch copy (`rfl`, `infer_instance`, `simp`, `constructor <;> simp`, `exact?`): fails on all 15 admitted theorems.
- Headline theorems: the topology comparisons, full faithfulness, the two immersion criteria, the FOP/LRS characterization, closure under fibre products, the Grassmannian and the two LRS criteria of Layer 6 are stated; the module stack theorem is statable and absent (R01); the native geometric criteria, the tangent module structure, `moduleEquivQuasicoherent` and the LFP criterion are named in the docstring with what they lack.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations (main), SchemeAndStackFoundationsPartII (open), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry (main), StackPointsAndResidualGerbes (main); the generic theory of schemes over a site with basic open immersions is SemiringSchemes §4.1's, which consumes this roadmap's ring case in one direction; scheme-level fpqc descent `qcoh_fpqc_descent`, stacks in groupoids and stackification are SchemeAndStackFoundations §§1.1, 1.18's (this roadmap owns the affine-site module stack and the comparison); derived quasi-coherent complexes are QuasicoherentSheavesOnPrestacks'; projective bundles and general Weil restriction are AlgebraicModuliForArithmeticGeometry §§1.1, 3.4's; nothing else shared. No declaration of `Suggested.lean` has the name of a declaration in another roadmap.

Source independence: 19 passages compared with 2 sources (Stacks project, strickland-formal-schemes), none shared; largest share Stacks project, 34 of 41 in-text locators; contents compared with the Stacks project: independent (the tags lie in Chapters 4, 8, 10, 26, 27, 29, 32, 33, 34, 35, 37, 41, 70, in no common order with the layers). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II and Bosch–Lütkebohmert–Raynaud could not be read.

Research link: Layers 0–3 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), consumed by the SemiringSchemes roadmap; Layer 2 is the module theory over functors of Strickland (1999), §2.6 and §3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel I.1.3.6, I.2.4.1, I.1.3.11 (§§3.2, 3.3): no legal copy found.
- Jantzen I.1.7, I.1.12 (§3.2): no legal copy found.
- Eisenbud–Harris Theorem VI-14 (§3.3): no legal copy found.
- EGA II, Théorème 7.3.8 (§6.2): not read; the sentence it supports is also Stacks 0208, which was read.
- Bosch–Lütkebohmert–Raynaud 7.6/4 (§7.4): paywalled; cited by locator.
- SemiringSchemes was read through the search over open heads, its checkout not being among those supplied.

Automatic checks set aside as false positives: of the seven backticked names reported as claimed declarations of this roadmap, two are library declarations cited as suppliers (Mathlib's closed-immersion lemma for a surjective ring map, Tau Ceti's properness of the Grassmannian); the other five are names the README's Naming paragraph declares to be proposed interfaces.

## Source issues

- **Misprint** in the Stacks project at Lemma 32.15.4 (tag 05JY), proof: the source says the discrete valuation ring inside the residue field of the upper point has the residue field of the lower point as fraction field; it should be the residue field of the upper point, as Algebra Lemma 10.119.13 gives; affects nothing.

## For the human reviewers

- Scope: README lines 63–72 and 37–40 require the native theory (quasi-compact, separated, proper, LFP, smooth, valuative criteria, Chevalley) proved without Mathlib's scheme theory, which already has these for `Scheme`; the repository README asks not to grow "a redundant theory" beside Mathlib.
- Scope: step 3 of §2.3 and SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`, "comonadicity … in the affine case") each need the affine descent theorem for modules; this roadmap states it, the one on main uses it unnamed.
- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the research articles in References are Toën–Vaquié 2009 and Strickland 1999.
- Licence: the description says the text is the author's draft from a `jamesborger/semirings` workspace, contributed under Apache 2.0, integrated with AI assistance; that workspace was not read.
- Not tested: Layers 2, 3 and 5 cite Demazure–Gabriel Chapitre I (§§1, 2, 4); its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks that review results go to James Borger and that nothing merge without his approval.
