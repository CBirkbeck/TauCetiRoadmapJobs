# Review of BraidedFusionAndModularData (pull request #6418 at b49b31c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 330 changed lines since `c6754b4`. Accepted: every passage the pull request adds or changes in this folder (§0.3, the edits to §§1.1 and 3.2, all of Layer 4, the opening and Conventions lines, the supplier and reference entries, and the four new Lean targets) was read against its sources, its suppliers and the pinned libraries, and no finding results. The one substantive change since the last reviewed head, the rewrite of §4.6 to consume the isomorphism α and the perfect pairing of §1.5 instead of constructing them a second time, is correct and leaves a single owner. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- The previous review, of `c41f2cf`, was an acceptance with no finding, no small correction and no format note, so there is nothing to recheck. Its head's text is unchanged here except for the merge of `main` (which brings §1.5, the opening sentences about it, the PivotalSpherical contract line for §§6.1 and 6.7, and the [DGNO] Lemma 3.31 locator, all of them `main`'s own text) and the rewrite of §4.6.

## Verified sound

Here φ=(1+√5)/2 and ζ₅ is a primitive fifth root of unity.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §4.6, scalar of α(Y) on simple X is S_XY/(d_Xd_Y) | Semion, X=Y=g; Vec | Double braiding on g⊗g is −1; S_gg=−1, d_g=1, ratio −1. Vec: 1 and 1/(1·1) | Holds | None |
| §4.6, Φ ↦ S-column of α⁻¹(Φ) | Semion, Φ_g=−1 | Character [g]↦Φ_g d_g=−1; column of g gives S_gg/d_g=−1; column of 𝟙 gives +1 | Selected column is g=α⁻¹(Φ) | None |
| §4.6, column with \|S_XY\|=d_Xd_Y is invertible | Fibonacci column τ; semion column g | Fibonacci: \|S_ττ\|=1≠φ²; Σ\|S_Xτ\|²=φ²+1=D. Semion: Σ=2=d_g²·2, d_g²=1 | Norm identity forces d_Y²=1 | None |
| §4.6, pairing of §1.5 has value S_XY/(d_Xd_Y) | Semion; Rep(D(S₃)); Rep(C₂) | Semion: G=U=C₂, value −1. D(S₃): 2 invertibles, 36/18=2 degrees. Rep(C₂): S=[[1,1],[1,1]], pairing trivial | Perfect only when nondegenerate, as the Check says | None |
| §4.6 needs §1.5; §1.5 needs 0.1–0.2, 1.2 | Section graph | §1.5 cites nothing of Layer 4; section check reports 0 findings | No cycle | None |
| §0.3, projective centralizer of D is (D_ad)′ | Pointed modular C₃, D=C; Rep(S₃) symmetric | C₃: D_ad=Vec, (D_ad)′=C; all 9 pairs scalar. Rep(S₃): all scalars 1, both sides C | Holds ([DGNO] Prop. 3.25) | None |
| §3.2, quotient presentation | ⟨s,r \| s⁴=1, s²=r³⟩ modulo ⟨s²⟩ | Gives ⟨s,r \| s²=1, r³=1⟩=C₂∗C₃=PSL₂(ℤ); centre order 2 | Holds | None |
| §4.1, Vafa equation and Checks | Fibonacci (τ,τ,τ;τ); pointed | m=N¹·1+N^τ·1=2: θ⁸ on the left, θ_𝟙³θ_τ³=θ³ on the right, so θ⁵=1. Pointed: m=1, q(i)q(j)q(k)q(i+j+k)=q(i+j)q(i+k)q(j+k) | Checks true | None |
| `twist_pow_eq_one`, both blocks | Vec, semion, Fibonacci, sVec | N=1, 4, 5, 2; sVec has det S=0 and still N=2 | Holds without modularity | None |
| §4.2, FP-dimension formulas | Rep(C₂) symmetric, D=C; semion, D=C | Rep(C₂): 2·2=2·2 with D∩C′ of dimension 2. Semion: 2·1=2 | Holds ([EGNO] 8.21.5, 8.21.7) | None |
| §4.2 and `projectivelyCentralize_or_sMatrix_eq_zero` | Z(Rep S₃), X=(e,ρ), Y=(τ,1); Rep(S₃), sign and ρ | Dimensions 2, 3 coprime, S_XY∝χ_ρ(τ)=0, not projectively centralizing. Rep(S₃): 1, 2 coprime, scalar 1, S=2≠0 | Each branch occurs | None |
| §4.3, transformation of T and Ñ | ψ↦ψα | T^W_YZ scales by α_Yα_Z/α_W, d₊ by α; Ñ=d₊(W)T/(d₊(Y)d₊(Z)) scales by α_W/(α_Yα_Z)·α_Yα_Z/α_W=1 | ψ-independent ([EGNO] (8.70)) | None |
| §4.4, \|S_XY\|≤d_Xd_Y, equality iff scalar | Fibonacci; semion | \|S_ττ\|=1<φ²: double braiding has eigenvalues θ_𝟙/θ_τ²≠θ_τ/θ_τ². Semion: 1=1·1, scalar −1 | Holds | None |
| §4.5, (C^(n))′=C_(n) and symmetric terms for 2n≥c | Pointed modular C, c=1; Vec, c=0 | n=0: C′=Vec=C_(0). n=1: C^(1)=Vec, Vec′=C=C_(1)=C_pt. 2n≥1 gives n≥1, C^(1)=Vec symmetric. n=c−n subtraction used only for n≤c | Holds | None |
| §4.7 and `cyclotomic_character_values` | Vec; Fibonacci; Rep(S₃) | Vec: value 1∈ℤ[1]. Fibonacci: values φ, 1−φ∈ℤ[ζ₅]. Rep(S₃): 1,1,2 / 1,−1,0 / 1,1,−1, in ℤ | Holds; n>0 excludes ξ⁰=1 for arbitrary ξ | None |
| Conventions, L²(X)=ᘁ(ᘁX) | Mathlib notation at the pin | Prefix `ᘁ` is `leftDual`, postfix is `rightDual`; `TauCeti.drinfeldNatIso : 𝟭 C ≅ doubleRightDualFunctor C` | Consistent with §4.3 | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | BasedRingsAndFusionGradings §3.2 | Yes, in this pull request | Yes | Commutator of a based subring, comparison with the categorical adjoint |
| 0.3 | BasedRingsAndFusionGradings §3.4 | Yes, in this pull request | Yes | Closure, (S^co)_ad⊆S⊆(S_ad)^co, transfer to braided fusion categories |
| 1.1 | PivotalSpherical §6.1 | Yes | Yes | The double-dual trace of a simple object is a unit |
| 3.2 | FuchsianOrbifolds Layer 2 | Yes, on main | Yes | Presentation from the modular triangle; cited as on main before the change |
| 4.1 | PivotalSpherical §10.1 | Yes | Yes | Spherical-to-ribbon converse |
| 4.1 | PivotalSpherical §2.1 | Yes | Yes | Scalar traces |
| 4.1 | PivotalSpherical §6.8 | Yes | Yes | Pivotalization and its forgetful functor |
| 4.2 | FiniteTensorAndExactModuleCategories §0.5 | Yes, in this pull request | Yes | Frobenius–Perron dimension character and its positivity |
| 4.2 | PivotalSpherical §6.3 | Yes | Yes | Canonical spherical structure of a pseudo-unitary category over ℂ |
| 4.2 | PivotalSpherical §§6.8–6.9 | Yes | Yes | Pivotalization; nonvanishing in characteristic zero |
| 4.3 | PivotalSpherical §6.1 | Yes | Yes | Double-dual traces and squared norms |
| 4.3 | PivotalSpherical §§6.8–6.9 | Yes | Yes | Canonical spherical pivotalization and simple lifts |
| 4.4 | BasedRingsAndFusionGradings §3.4 | Yes, in this pull request | Yes | Commutator closure and simple-basis comparison |
| 4.4 | PivotalSpherical §6.3 | Yes | Yes | d_X=FPdim(X) structure |
| 4.4 | PivotalSpherical §10.1 | Yes | Yes | Ribbon twist of the spherical structure |
| 4.5 | BasedRingsAndFusionGradings §§3.1–3.2 | Yes, in this pull request | Yes | Gradings, adjoint, upper series |
| 4.5 | BasedRingsAndFusionGradings §3.4 | Yes, in this pull request | Yes | Lower series and R^(j)⊆R_(c−j) |
| 4.5 | PivotalSpherical §6.3 | Yes | Yes | As for 4.4 |
| 4.6 | BasedRingsAndFusionGradings §1.2 | Yes, in this pull request | Yes | χ(b)=1 iff b has a basis-element inverse |
| 4.6 | BasedRingsAndFusionGradings §3.2 | Yes, in this pull request | Yes | Universal grading |
| 4.6 | PivotalSpherical §6.3 | Yes | Yes | As for 4.4 |
| 4.7 | BasedRingsAndFusionGradings §§4.1–4.2 | Yes, in this pull request | Yes | Semisimplicity with scalar-extension compatibility; formal codegrees |
| 4.7 | PivotalSpherical §6.8 | Yes | Yes | Pivotalization, two-to-one on simple lifts |
| 4.7 | PivotalSpherical §§11.1–11.5 | Yes | Yes | Induction, centre semisimplicity and dimension, ribbon centre |

- Sources: 3 texts opened, 34 locators read at their place. EGNO Theorem 8.14.7 (line 11361, introduced over ℂ as §4.7 says), 8.18.1 and 8.18.2 (11711, 11722), 8.19.1–8.19.5 with (8.67)–(8.72) (11922–11977), 8.21.1, 8.21.5, 8.21.7 (12291, 12358, 12416), 8.22.1–8.22.7 (12421–12476), 9.3.11 (14198), 9.6.5–9.6.6 (14415, 14435), 9.15.1 (15998); DGNO 3.10, 3.14, 3.15, 3.18–3.19, 3.22, 3.25 (1059–1226); GN Remark 4.7(6), Theorem 4.16, Lemmas 6.1–6.2, Theorem 6.3 with (16)–(17), Lemmas 6.5–6.6, Proposition 6.7, Theorem 6.8, Corollaries 6.9–6.10 (432–749). Each supports the statement as written. The seeded targets 0.3, 4.1, 4.2, 4.3, 4.5, 4.6 and 4.7 lie in the change and were checked; 0.1, 1.3, 1.4, 1.5, 2.1, 2.2, 3.3 and 3.4 are `main`'s untouched text.
- Library at the pin: `TauCeti.ModularGroup.slPresentation`, `slLift` and `R` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `TauCeti.monoidalAutCharacterEquiv` (`TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean`), `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.ClassFieldTheory.kroneckerWeber`, `TauCeti.drinfeldNatIso`, `TauCeti.PivotalCategory.instTorsor`, `TauCeti.universalGradingGroup`: all present.
- Record: against the README at the merge base, no layer, section or item is removed or renumbered; §3.2 keeps the comparison with the PSL₂ quotient; the change adds §0.3 and Layer 4 and edits §§1.1 and 3.2. The 18 fingerprint entries for this folder are read as editorial: each unit changes only through the opening and Conventions text, §1.1 by naming where a result it already used is stated, §3.2 by a rewording that proves the same relations and the same comparison. Core key present.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 157 roadmaps, 1102 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the pull request's own folders and its fingerprint record.
- Lean: `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` elaborates with `sorry` warnings only; no `set_option`, no sorry'd data. The elaborated types of the four targets the pull request adds (`twist_pow_eq_one` in both blocks, `projectivelyCentralize_or_sMatrix_eq_zero`, `cyclotomic_character_values`) keep every standing hypothesis of their README statements; `ProjectivelyCentralize` is a predicate that needs only the braiding and the ℂ-linear structure. None of the four closes with `simp`, `rfl`, `aesop` or `exact ⟨1, one_pos, by simp [tMatrix]⟩`.
- Headlines of the change: Vafa's finite-order theorem (stated, over ℂ and over k), the coprime dichotomy (stated), cyclotomic character values (stated). §§4.3–4.6 need fusion-subcategory centralizers and double-dual trace interfaces that the module docstring names as absent.
- Description: its opening section describes this head: the two merge conflicts and how each was resolved, §4.6 consuming §1.5 with §1.5 on its needs line, one editorial record entry for 18 units (the fingerprint report shows 18 units for this folder and 46 in all, 18+28), and the order with the conflicting heads of #6762 and #6845 (this pull request first). The head bears each out.
- Filed text: none found.

Overlap check: read PivotalSpherical, ModularCategoryCongruenceAndGalois, ConcreteFusionCategories, TypeAFusionReconstruction, OcneanuRigidity and BasedRingsAndFusionGradings; the commutator subcategory is owned by BasedRingsAndFusionGradings §§3.2 and 3.4 and cited from §§0.3 and 4.4–4.5; the isomorphism Inv(C)≃Aut_⊗(id_C) and its pairing are owned by §1.5 here and consumed by §4.6; the level-dependent cyclotomic statement stays with ModularCategoryCongruenceAndGalois Layer 3, as §4.7 says; nothing else shared.

Source independence: changed passages only: 9 passages (§0.3, §4.1 first paragraph, §4.2, §4.3 first paragraph, §4.4 first paragraph, §4.5 first paragraph, the three paragraphs of §4.6 as one, §4.7 first paragraph, the docstring of `cyclotomic_character_values`) compared with 3 sources, none shared beyond formulas and standard names; largest share EGNO; contents compared with EGNO for the added Layer 4: independent (its sections draw on EGNO §§8.18, 8.21–8.22, 9.15, 8.19, 9.3 in that order together with [GN] §6, an order the needs lines force, 4.2 before 4.4 before 4.5 and 4.6).

Research link: EGNO (2015), §§8.18–8.22 and 9.3, develops these results for fusion-category structure and arithmetic. Gelaki–Nikshych (2008), §6, uses the centralizer identities to relate modular central series and prove symmetry of nilpotent terms. The README's cyclotomic theorem supplies FusionArithmeticAndLifting; these connections are stated in the sources and consumer contracts read.

Scope: mainstream mathematics — algebraic tensor-category theory; EGNO, AMS Mathematical Surveys and Monographs 205 (2015), verified from title/copyright pages; Gelaki–Nikshych, Advances in Mathematics 217 (2008), verified from the [arXiv publication record](https://arxiv.org/abs/math/0610726). The additions have published statements, existing library foundations and no source authored by the contributor.

## Filed text

Filed text: none found.

## Not verifiable

- Vafa, *Toward classification of conformal theories* (1988): paywalled, cited by its locator alone; the theorem was checked in EGNO Theorem 8.18.1 and Corollary 8.18.2(i).

## Source issues

- none

## For the human reviewers

- none
