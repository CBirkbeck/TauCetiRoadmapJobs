# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The only change in this folder rewrites the third Check of §1.25. It now says that the 2-colimit formed on all of `⊔_{n≥1} Spec k` gives the constant sheaf the endomorphisms `∪_E (∏_n O_E)[1/λ]`, the bounded families with entries in one finite extension, so that neither `(ℓ^{1/n})` nor `(ℓ^{−n})` occurs. I recomputed this from the quotient of Laszlo–Olsson II, Remark 3.21, and Sun §2.3, and it is correct. The earlier wording, "families whose entries all lie in one finite extension", wrongly admitted `(ℓ^{−n})`. There are no findings, small corrections or format notes, and nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed (this roadmap's convention / the Laszlo–Olsson–Sun convention) | result | change |
|---|---|---|---|---|
| §1.25 Check 3: endomorphisms in the quotient by torsion (changed) | constant Z_ℓ-sheaf on `⊔_{n≥1} Spec k` | Hom = ∏Z_ℓ; cone C of s is torsion, so Hom(Z_ℓ, C) = ∏H⁰(C_n) is killed by ℓ^{n₀}; ℓ-powers are cofinal: End = (∏Z_ℓ)[1/ℓ] | true | none |
| §1.25 Check 3: `Hom ⊗_{Q_ℓ} Q̄_ℓ = ∪_E (∏O_E)[1/λ]` (changed) | E = Q_ℓ(√ℓ), O_E ≅ Z_ℓ², λ = √ℓ | (∏Z_ℓ)⊗O_E = ∏O_E, since O_E is finitely presented; [1/ℓ] = [1/λ]; transitions are injective, so the colimit is a union in ∏Q̄_ℓ | true | none |
| §1.25 Check 3: "bounded families with entries in one E" (changed) | (a_n) ∈ ∏E | (a_n) ∈ (∏O_E)[1/λ] ⇔ ∃N with v(a_n) ≥ −N for all n ⇔ sup\|a_n\| < ∞ | true | none |
| §1.25 Check 3: the family (ℓ^{1/n}) | ℓ = 2, 3; n = 1, 2, 3 | \|ℓ^{1/n}\| = ℓ^{−1/n} ≤ 1, so it is bounded; ℓ^{1/n} ∈ E forces n ∣ e(E/Q_ℓ), and no E works for all n / it lies in ∏Q̄_ℓ | excluded, as stated | none |
| §1.25 Check 3: the family (ℓ^{−n}) (new) | ℓ = 2: 1/2, 1/4, 1/8, … | entries lie in Q_ℓ; \|ℓ^{−n}\| = ℓ^n is unbounded, so it is in no (∏O_E)[1/λ] / it lies in ∏Q̄_ℓ | excluded, as stated; the earlier wording admitted it | the change repairs this |
| §1.25 Check 3: this roadmap's convention | 𝒳 restricted to m copies | End = Q̄_ℓ^m on each finite union; the limit is ∏_{n≥1}Q̄_ℓ; H⁰_c is the colimit ⊕Q̄_ℓ | true | none |
| §1.25 Check 3, quasi-compact control | 𝒳 = m copies | both conventions give (Z_ℓ^m)[1/ℓ] ⊗ Q̄_ℓ = Q̄_ℓ^m, as the Remark's "for quasi-compact 𝒳 it is the category above" requires | consistent | none |
| §1.25 Remark (affected): the global 2-colimit "lacks the … morphisms of Checks 2 and 3" | both families of Check 3 | each is in ∏Q̄_ℓ and in no ∪_E(∏O_E)[1/λ] | consistent | none |
| §1.24 Check 1 (input to the computation) | Λ = O_E on `⊔_N Spec k` | H⁰(𝒳, O_E) = ∏O_E; H⁰_c = ⊕O_E | true | none |
| Headline theorems (`Suggested.lean`, unchanged) | module docstring, empty namespace | no declarations; the docstring names each headline that cannot be stated at the pins and its missing carrier; elaborates with no message | unchanged by the change | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.25 | EtaleCohomologyFoundations §F.4.3 | yes, on `main` | yes: `ℚ̄_ℓ,X` as maps locally valued in a finite extension of Q_ℓ, with lisse and constructible module objects | used by Check 2, which is untouched |
| §1.25 | EtaleCohomologyFoundations §F.4.5 | yes, on `main` | yes: `Dᵇ_c(X, ℚ̄_ℓ)` as the 2-colimit over finite E/Q_ℓ for topologically Noetherian X | |
| §1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes, on `main` | yes: algebraic stacks, their points, quasi-compact morphisms | |
| §1.25 | Mathlib `CategoryTheory.Ind` | yes, at the pin | yes | `Mathlib/CategoryTheory/Limits/Indization/Category.lean`, `def Ind` |

- Source locators checked against the text: 2, LO-II Remark 3.21 (p. 16), on the quotient by complexes whose cohomology sheaves are each killed by some power of ℓ, and Sun §2.3 (p. 6), the same quotient with the 2-colimit over E_λ. These are the two places the §1.25 Remark cites for the convention that the changed Check contrasts with.
- Library declarations opened: 1, Mathlib `CategoryTheory.Ind` (`Mathlib/CategoryTheory/Limits/Indization/Category.lean`, line 72).
- Cross-roadmap citations resolved: 4 rows, covering every supplier citation on the *Needs:* line of the changed §1.25, all on `main`. The changed Check itself uses only §1.23 (the Hom formula for scalar extension) and §1.24 (Check 1).
- The record: the README at the merge base and at this head both have 8 layers, with none removed or retitled; no item is removed, and the only change is the third Check of §1.25. No other folder this roadmap cites changes any cited section.
- Other open pull requests that change this roadmap: at the head of #6711 this README is byte-identical to the one at this head, so the description's claim that #6711 adds nothing after this merge holds for this folder. #5417 merges cleanly and does not touch §1.25.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no message. There is no declaration to `#check`.
- Downstream use: not run, since this is a review of a change and the change touches neither a headline nor `Suggested.lean`.

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII and EndoscopicTransferAndUnitaryTraceComparison (their Scope and ownership sections). None of them owns Q̄_ℓ-coefficients on stacks locally of finite type, the object of the changed Check, so nothing is shared.

Source independence: changed passages only. 1 passage compared with 2 sources (LO-II Remark 3.21; Sun §2.3); no wording is shared, and neither source has the `⊔ Spec k` example or the description by bounded families. The largest share is VL, 54 of 99 bracketed locators. Contents were not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap's headline targets are V. Lafforgue's global parameterization (JAMS 2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (Invent. Math. 2002), Xue's finiteness and smoothness results, and Yun–Zhang's Eisenstein decomposition (Ann. of Math. 2017, 2019). §1.25 supplies the Q̄_ℓ-coefficients for the compactly supported cohomology of non-quasi-compact shtuka stacks (§2.5). This rests on the README and on LO-II and Sun.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31(3) (2018) 719–891; L. Lafforgue, Invent. Math. 147(1) (2002) 1–241; Yun–Zhang, Ann. of Math. 186(3) (2017) 767–911; each venue verified from its Crossref record. The change is a correction of a Check and adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
