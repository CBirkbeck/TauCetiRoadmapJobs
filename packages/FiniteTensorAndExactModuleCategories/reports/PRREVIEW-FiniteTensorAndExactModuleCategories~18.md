# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at a584646)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 60 lines changed since `b7ef552`: the comparison of the source's additive, abelian and direct-sum conventions with Mathlib's, and the projective tensor-action formulas added to §0.5. The formulas are correct with both dual conventions as written and agree with the sources; every Mathlib declaration the comparison names exists at the pin and says what the text uses. One small correction (the locator of the new formulas) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The new formulas of §0.5 are located by TeX labels, which no reader of the cited paper can find

In §0.5 (line 199) and in the new reference entry (line 413) the projective-action formulas are cited as "[EO] §2, original TeX labels `tensprod` and `tensprod1`". Those labels exist only in the paper's TeX source; the arXiv PDF and the journal print neither, so the locator cannot be followed. Both formulas are the two halves of one numbered statement: [EO] Proposition 2.2 (in §2.2), taken with `Z=S_j`; the same statement is [EGNO] Proposition 6.1.2, and the bimodule structure on `K₀` of projectives is [EGNO] Proposition 6.1.1. Writing "[EO] Proposition 2.2 (= [EGNO] Proposition 6.1.2)" in both places would repair it. The reference entry could also give the journal, which EGNO's own bibliography lists as Moscow Math. Journal 4 (2004).

## N01 — Three Mathlib names in the comparison paragraphs stand without their namespace

`hasBinaryBiproduct_of_total` and `biprodIso` are in `CategoryTheory.Limits`, `monoidalOfHasFiniteCoproducts` in `CategoryTheory`; the `Abelian.*` and `CartesianMonoidalCategory.*` names are already qualified up to `CategoryTheory`.

## Previous findings

The previous report (of `b7ef552`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5 (new): `P_i⊗S_j ≅ ⊕_l N_(l,d(j))^i P_l`, `d(j)` with coev `𝟙→S_j⊗S_d(j)` | `Vec_{ℤ/3}`, `j=1,i=1`; Sweedler `H₄`, `i=𝟙,j=χ`; `Rep_k(C_p)`, char `p` | `ℤ/3`: `l+2=1`, `l=2`, and `S_1⊗S_1=S_2` ✓ (variant `N_(l,j)` gives `l=0` ✗); `H₄`: `[S_l⊗χ:𝟙]=δ_(l,χ)`, `P_𝟙⊗χ=P_χ` ✓; `C_p`: `P⊗𝟙=P` ✓ | holds; `Hom(P_i⊗S_j,S_l)=Hom(P_i,S_l⊗S_d(j))`, dimension `[S_l⊗S_d(j):S_i]` over algebraically closed `k` | none |
| §0.5 (new): `S_j⊗P_i ≅ ⊕_l N_(e(j),l)^i P_l`, `e(j)` with ev `S_j⊗S_e(j)→𝟙` | `Vec_{ℤ/3}`, `j=1,i=1`; `H₄` | `ℤ/3`: `2+l=1`, `l=2` ✓; `H₄`: `χ⊗P_𝟙=P_χ`, `[χ⊗S_l:𝟙]=δ_(l,χ)` ✓ | holds; `Hom(S_j⊗P_i,S_l)=Hom(P_i,S_e(j)⊗S_l)` | none |
| §0.5 (new): Cartan map `[P_i]↦Σ_l[P_i:S_l][S_l]` intertwines both actions | `H₄` | `[P_𝟙]↦1+χ`; `[P_𝟙⊗χ]=[P_χ]↦χ+1=(1+χ)χ` ✓ | holds (both sides are the class of `P⊗X` in `Gr(C)`) | none |
| Conventions (new): cross composites vanish from `p₁i₁=id`, `p₂i₂=id`, `i₁p₁+i₂p₂=id` | general; `ℤ⊕ℤ` | `p₁=p₁(i₁p₁+i₂p₂)=p₁+p₁i₂p₂`, so `p₁i₂p₂=0`; then `p₁i₂=p₁i₂p₂i₂=0`; symmetric for `p₂i₁` | holds | none |
| Conventions (new): `Preadditive` alone gives neither A2 nor A3 | one-object category of the ring `ℤ` | preadditive; `End=ℤ≠0`, so no zero object and no biproduct `X⊕X` (would need `ℤ≅ℤ²` as right modules) | true | none |
| Conventions (new): common-image decomposition ⇔ invertible coimage–image comparison | general | `I=Coker(k)=Ker(c)` gives `coimage≅I≅image`, composite is the comparison (`i` epi, `j` mono, `ji=φ`); conversely transport along `Abelian.coimageIsoImage` | holds | none |

The rows for the untouched statements stand as in the previous review, of `b7ef552`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 (changed) | no other roadmap in the added sentences (*Needs:* line unchanged) | n/a | n/a | the Conventions comparison cites Mathlib only |

- Source locators checked against the text: 5. EGNO Definition 1.2.1 (EGNO lines 575–599: A1–A3 as the README assigns them), Definition 1.3.1 (lines 626–642), Example 2.3.2 (line 1717), Proposition 6.1.2 (lines 6102–6114); EO Proposition 2.2 (EO lines 131–134), with EO's dual convention (line 127) matching `d(j)`.
- Library declarations opened at the pin: `CategoryTheory.Limits.hasBinaryBiproduct_of_total` (Mathlib/CategoryTheory/Preadditive/Biproducts.lean), `BinaryBicone` with its four equations and `biprodIso : prod X Y ≅ coprod X Y` (Limits/Shapes/BinaryBiproducts.lean), `Abelian` class, `Abelian.coimageIsoImage`, `Abelian.ofCoimageImageComparisonIsIso` (Abelian/Basic.lean), `Abelian.image`/`coimage` (Abelian/Images.lean), `monoidalOfHasFiniteCoproducts` (Monoidal/OfHasFiniteProducts.lean), `CartesianMonoidalCategory.ofHasFiniteProducts` (Monoidal/Cartesian/Basic.lean): 8, all present and as described.
- Cross-roadmap citations: BasedRingsAndFusionGradings (its §1 text and *Needs:* lines) cites the projective-action comparison of §0.5, which this head now states.
- Change against main: 74 lines of the README, one heading added (§0.6), none removed; no layer removed or retitled; `Suggested.lean` unchanged. Nothing changes outside the pull request's ten roadmap folders.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. Automatic checks: all passed.
- Dependency check output: `depcheck: 39 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the description's sentences on this folder (projective tensor-action and Cartan matrices; the last paragraph on EGNO 1.2.1, 1.3.1 and the direct-sum example; "all 13 existing numbered statements" — 0.1–0.6, 1.1–1.2, 2.1–2.2, 3.1–3.3) agree with this head.
- Overlap: the one other open pull request changing this folder merges cleanly; no cited id dropped, none dropped here.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; nothing shared.

Source independence: changed passages only; 4 passages compared with 2 sources (EGNO Definitions 1.2.1, 1.3.1, Example 2.3.2; EO Proposition 2.2), none shared beyond the forced formulas; largest share EGNO, 25 of 33 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Not verifiable

- That `tensprod` and `tensprod1` are the labels of Proposition 2.2 in the TeX source of [EO]: the source was read as PDF text only (see C01).

## Source issues

- none

## For the human reviewers

- none
