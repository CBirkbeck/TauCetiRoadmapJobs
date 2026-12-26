# Review of TensorEndomorphismLocalizations (pull request #6764 at b27cc32)

**Verdict:** needs changes

**Summary.** Changes are needed because §4.1 now consumes braiding unitarity from a supplier section that does not state it on main. The tower signature and finite-copower ownership repairs address the other two previous findings. There is one small correction to the pull request description and no format notes; the previous licence question remains for human reviewers.

## R01 (P2) — The braiding-unitarity theorem is consumed from CA2 but is absent from that layer on main

The unitary localization target has lost its planned proof of a necessary input. In `TauCetiRoadmap/TensorEndomorphismLocalizations/README.md`, lines 289–295 now direct §4.1 to consume the theorem, and lines 354–355 say “Layer CA2 supplies unitarity of every given braiding on a unitary fusion category.” On main, `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` has only CA2a (line 302) and CA2b (line 507) in that layer: tensor/duality interfaces and planar/module correspondences. Neither states this theorem. CA2a's sign law explicitly assumes a unitary braiding (lines 360–363). The theorem occurs instead in the CA2d addition of pull request #6785, line 851. An open revision of this existing supplier does not supply its theorem on main.

Make the theorem a scheduled target with one coordinated owner: add it at the end of CategoricalOperatorAlgebras' CA2 in this pull request and cite its new section in §4.1's Needs and supplier contract. Coordinate with #6785 so the second to merge cites the first theorem instead of adding another copy. Merely changing ownership prose does not repair the missing input. This is the unresolved part of the previous R02.

## C01 — The description still describes the previous ownership and Lean contents

The description says “explicitly owns the braiding-unitarity theorem in §4.1” and “no new Lean result is claimed.” The head instead consumes braiding unitarity and adds `exists_tensor_endomorphism_tower` in `TauCetiRoadmap/TensorEndomorphismLocalizations/Suggested.lean`, line 52. It also adds PivotalSpherical §6.5 as a supplier, which the description does not mention.

Replace those sentences with a description of the actual change: this adds a new localization roadmap, states native tensor-compatible tower existence in Lean, imports finite copowers from PivotalSpherical §6.5, and assigns braiding unitarity to CategoricalOperatorAlgebras. State the concrete supplier addition and coordination with #6785 when R01 is repaired.

## Previous findings

- R01 — repaired: `Suggested.lean` lines 52–73 state the native injective tensor-compatible tower theorem; the docstring separates it from the trace, dimension, localization and unitary refinements.
- R02 — partly repaired: README lines 289–295 and 307–308 assign the theorem to CategoricalOperatorAlgebras, but consume it without a supplying target on main; see this report's R01.
- R03 — repaired: README lines 115–120, 134 and 359–364 import finite copowers and basis independence from PivotalSpherical §6.5 and retain the additional comparisons here.

Previous C01 and N01 are repaired: `metadata.toml` has `core = true`; the process credits and fixed-pin sentence are removed, and the module title uses the requested form.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 finite copower and basis comparison | K=ℂ², U=ℂ³; change basis by diag(2,3); K=0 | K⊙U=ℂ⁶; comparison diag(2I₃,3I₃), inverse diag(I₃/2,I₃/3); zero copower=0 | same object, invertible comparison | previous R03 repaired |
| §0.2 tensor comparisons | U=ℂ², K=ℂ³, V=ℂ⁴; K=0 | all three dimensions 24; eᵢ⊗(fⱼ⊗gₖ) maps to (fⱼ⊗eᵢ)⊗gₖ; at K=0 all dimensions 0 | agrees in both directions | explicit comparisons |
| §0.2 endomorphism algebra | K=ℂ², U=ℂ³ | M₆≅M₂⊗M₃; dimensions 36=4·9; Eᵢⱼ⊗Eₐᵦ maps to E₍ᵢ,ₐ₎₍ⱼ,ᵦ₎ | multiplication preserved | retained construction |
| §0.2 injectivity | T=diag(2,3), U=ℂ³; U=0 negative control | T⊙1_U=diag(2,2,2,3,3,3); tensoring by 1_0 sends both T and 0 to 0 | nonzero-U hypothesis matters | retained construction |
| New tower theorem: existence and zero degree | Vec, X=ℂ², m=4, W=ℂ², Φₙ=id; X=0 | dimensions 1,2,4 at n=0,1,2; Φ₀(6)=6; X=0 excluded by hX | native hypotheses match | previous R01 repaired |
| New tower theorem: tensor direction | n=1,k=2; u=diag(2,3), v=diag(5,7,11,13) | both sides diag(10,14,22,26,15,21,33,39); swapped blocks instead start 10,15,14,21 | k+n matches native block isomorphism | added signature |
| Tower trace refinement cited by changed docstring | Ising X=σ, w=2, n=2, u=(a,b) | Φ₂(u)=diag(a,a,b,b); (2a+2b)/4=(a+b)/2; minimal projector gives 1/2 on both sides | consistent with separate refinement | docstring repair |
| §4.1 braiding unitarity and adjoints | sHilb odd simple f; c(f,f)=−1; scalar u=2+i | c†c=(−1)(−1)=1; Φ(u†)=2−i=Φ(u)† | mathematics true; supplier absent | R01 |

Untouched statements and their adversarial rows stand as in the previous review of `63e01f6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | BraidImageFiniteness §0.1 | yes, #6687 | yes | categorical braid actions and transport |
| §0.2 | PivotalSpherical §6.5 | yes, main | yes | finite copowers and basis-independent comparison, lines 285–289 |
| §0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5 | yes, main | yes | finite linear models, rigid exactness and FP character |
| §0.2 | BasedRingsAndFusionGradings §§1.1–1.2, 3.1–3.2 | yes, #6418 | yes | Perron character, arithmetic and grading |
| §0.3 | BasedRingsAndFusionGradings §§1.2, 3.3 | yes, #6418 | yes | arithmetic and square classes; integral-summand statement remains local |
| §4.1 | CategoricalOperatorAlgebras §§CA1a, CA2a | yes, main | yes for the stated analytic interfaces | not braiding unitarity |
| §4.1 and contracts | CategoricalOperatorAlgebras layer CA2 | yes, main | no for braiding unitarity | R01; theorem only in #6785's CA2d |

- Source text: 6 locator groups rechecked—GRR §3 opening, Theorem 3.1 with (2), Lemma 3.3 with (4), proof of Theorem 3.1 with (5)–(6), pp. 8–10; Galindo v3 Remark 3.1, pp. 3–4, and Theorem 3.2, p. 4. These cover the changed portions of the seeded sample and the added signature.
- Native declarations opened: `TauCeti.tensorPow` and `tensorPowAddIso`, `TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean:56,97`; `frobeniusPerronDim`, `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean:198`; `IsFiniteSemisimpleCategory`, `TauCeti/CategoryTheory/Semisimple/Basic.lean:75`; tensor objects/maps, `Mathlib/Algebra/Category/ModuleCat/Monoidal/Basic.lean:56,60`. Finite semisimplicity alone does not assert finitely many simple classes; the signature carries that separately.
- Cross-roadmap checks: 7 rows resolved above; only the changed CA2 claim fails to supply its input. Object searches found no pinned theorem supplying the added tower existence.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks; no failed check was set aside. No PR changes outside this folder and no layer additions, removals or reordering since `63e01f6`.
- Dependency rerun: `depcheck: 142 roadmaps, 700 edges, 0 problem(s)`.
- Section rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BraidImageFiniteness (#6687 at 028b832); BasedRingsAndFusionGradings (#6418 at 831061e)`; `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct elaboration: passed with only the two `sorry` warnings. One scratch `#check @name` run covered both declarations; no hypotheses disappeared. Neither declaration closed with `simp`, `rfl` or `infer_instance`; the unchanged algebra theorem remains explicitly auxiliary.
- Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction, WeaklyGroupTheoreticalBraidImages, FusionArithmeticAndLifting, BraidImageFiniteness, UniversalAbelianTensorFactorizations, BraidedFusionAndModularData, PivotalSpherical, ConcreteFusionCategories, BasedRingsAndFusionGradings and CategoricalOperatorAlgebras; finite copowers belong to PivotalSpherical §6.5, braid actions to BraidImageFiniteness §0.1, FP arithmetic to the cited suppliers, constructive tower existence here. Braiding unitarity belongs to CategoricalOperatorAlgebras but its supplying target remains only in #6785 (R01). No additional overlapping ownership found in the changed scope.

Source independence: changed passages only—6 passages compared with 2 sources, GRR and Galindo; no copied prose or reused source material found, apart from mathematical formulas and standard terminology. Largest share remains GRR, 14 of 20 locators as counted in the previous review. No layers changed order or scope; the previous contents comparison stands.

Research link: the sections are the sufficiency half of the Rowell–Wang localization conjecture (Rowell–Wang 2012; Galindo–Hong–Rowell 2013), as proved in Galindo–Rowell–Ruan (arXiv 2026), Theorem 3.1 and Proposition 3.4; AccessibleTensorTowersAndCompactReconstruction uses them for necessity. Rests on GRR §1 and the README.

Scope: mainstream mathematics — quantum algebra; the notions (localization, FP dimension, integrality) are in Galindo–Hong–Rowell, IMRN 2013 (Crossref), Rowell–Wang, Comm. Math. Phys. 311 (2012) (Crossref), EGNO, AMS 2015 (read); the headline theorem is in the unpublished arXiv preprint 2611.27972v2, counted together with these. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- As in the previous review, the GRR arXiv licence assertion was not independently verified from its listing page; the source service supplied the legal arXiv text.
- Rowell–Wang was not reopened: its unchanged venue and research connection stand on the previous review's verification.

## Source issues

- none

## For the human reviewers

- Licence: §§1.1, 1.2 and 2.1 retain the proof steps and notation of GRR Lemmas 3.2–3.3 and Theorem 3.1 (arXiv:2611.27972v2). The previous review reported no shared sentence; this change does not alter those passages.
