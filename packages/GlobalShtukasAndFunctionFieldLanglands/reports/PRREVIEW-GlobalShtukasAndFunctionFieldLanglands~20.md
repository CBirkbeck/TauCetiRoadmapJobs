# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The folder's only change is the third Check of §1.25, which now gives the endomorphisms of the constant sheaf on `⊔_{n≥1} Spec k` in the 2-colimit formed on the whole stack as `∪_E (∏_n O_E)[1/λ]`, the bounded families with entries in one finite extension, and excludes both `(ℓ^{1/n})` and `(ℓ^{−n})`. I recomputed this from the quotient described in Laszlo–Olsson II, Remark 3.21, and Sun §2.3, and it is correct; the wording on `main` admitted the unbounded family `(ℓ^{−n})`. The previous review of this head had no findings to repair. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed (this roadmap's convention / the Laszlo–Olsson–Sun convention) | result | change |
|---|---|---|---|---|
| §1.25 Check 3 (changed): endomorphisms of the constant sheaf in the quotient by torsion | O_E on `⊔_{n≥1} Spec k` | Hom = ∏O_E; for s with cone C, Hom(O_E, C) = ∏H⁰(C_n) is killed by the λ^N killing H⁰(C), so λ^N lifts: End = (∏O_E)[1/λ] | true | none |
| §1.25 Check 3 (changed): `Hom_{Q_ℓ}(Q_ℓ, Q_ℓ) ⊗ Q̄_ℓ = ∪_E (∏O_E)[1/λ]` | E = Q_ℓ(√ℓ), O_E = Z_ℓ ⊕ Z_ℓ√ℓ | (∏Z_ℓ) ⊗ O_E = ∏O_E (O_E finite free); inverting ℓ = inverting λ; transitions injective, so a union inside ∏Q̄_ℓ | true | none |
| §1.25 Check 3 (changed): "bounded families with entries in one E" | (a_n) ∈ ∏E | (a_n) ∈ (∏O_E)[1/λ] ⇔ ∃N, v_λ(a_n) ≥ −N for all n | true | none |
| §1.25 Check 3: the family (ℓ^{1/n}) | n = 1, 2, 3; ℓ = 2 | in ∏Q̄_ℓ / bounded (\|ℓ^{1/n}\| ≤ 1) but ℓ^{1/n} ∈ E forces n ≤ [E:Q_ℓ]: in no single E | excluded, as stated | none |
| §1.25 Check 3: the family (ℓ^{−n}) (new) | ℓ = 2: 1/2, 1/4, 1/8 | in ∏Q̄_ℓ / entries in Q_ℓ, v(ℓ^{−n}) = −n unbounded below: in no (∏O_E)[1/λ] | excluded, as stated; `main`'s wording admitted it | the change repairs it |
| §1.25 Check 3: this roadmap's side | finite unions of m copies | End = Q̄_ℓ^m on m copies, limit ∏_{n≥1}Q̄_ℓ; H⁰_c = colimit = ⊕Q̄_ℓ, as §1.24 Check 1 gives | true | none |
| §1.25 Check 3: quasi-compact control | 𝒳 = m copies | both sides (O_E^m)[1/λ] over all E = Q̄_ℓ^m, as the Remark's "for quasi-compact 𝒳 it is the category above" needs | consistent | none |
| §1.25 Remark (affected): the global 2-colimit "lacks the objects and morphisms of Checks 2 and 3" | the two families of Check 3 | each lies in ∏Q̄_ℓ and in no ∪_E(∏O_E)[1/λ] | consistent | none |
| §1.25 Remark (affected): O_E/λ^n on the n-th copy is nonzero globally, zero on quasi-compact opens | n ≤ m copies; all copies | on m copies killed by λ^m; globally no single power of λ kills H⁰ | consistent with the changed Check | none |
| Headline theorems (`Suggested.lean`, unchanged) | the file at this head | no declaration; the docstring names each headline family and its missing carrier | untouched by the change | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.25 | EtaleCohomologyFoundations §F.4.3 | yes, on `main` | yes: `ℚ̄_ℓ,X` as continuous maps locally valued in a finite extension, with its module objects | used by Check 2 (untouched) |
| §1.25 | EtaleCohomologyFoundations §F.4.5 | yes, on `main` | yes: `Dᵇ_c(X, ℚ̄_ℓ)` as the 2-colimit of `Dᵇ_c(X, E)` over finite `E/ℚ_ℓ` | |
| §1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes, on `main` | yes: stacks, algebraic stacks, properties of morphisms, quotient stacks | |
| §1.25 | Mathlib `CategoryTheory.Ind` | yes, at the pin | yes | `Mathlib/CategoryTheory/Limits/Indization/Category.lean` |

- Source locators checked against the text: 2. LO-II Remark 3.21, printed p. 16 (LO-II line 509: the quotient by complexes each of whose cohomology sheaves is killed by a power of ℓ, with the remark that the condition is not local); Sun §2.3, printed p. 6 (Sun line 281: the same quotient over O_λ and the 2-colimit over E_λ). These are the Remark's locators for the convention the changed Check contrasts with.
- Library declarations opened: 1, Mathlib `CategoryTheory.Ind`.
- Cross-roadmap citations resolved: the 4 rows above, every supplier citation of the *Needs:* line of §1.25, all on `main`; this pull request changes neither supplier folder.
- The record: 8 layers at the merge base and at this head, none removed or retitled; no heading or item removed; the diff is the one Check.
- Other open pull requests that change this roadmap: at the head of #6711 this folder is identical to the one at this head, so the description's sentence that #6711 adds nothing after this merge holds here; #5417 merges cleanly.
- Pull request text: the table row "§1.25, third Check" describes this folder's change exactly; no section, declaration or supplier is added or removed here.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's own ten folders is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no message; there is no declaration to `#check` or probe. Downstream use: not run (a review of a change that touches no headline and no Lean).

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII, EndoscopicTransferAndUnitaryTraceComparison; nothing shared (none owns Q̄_ℓ-coefficients on stacks locally of finite type, the object of the changed Check).

Source independence: changed passages only; 1 passage compared with 2 sources (LO-II Remark 3.21, Sun §2.3), none shared: neither source has the `⊔ Spec k` example or the bounded-families description. Largest share VL, 54 of 99 bracketed locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are V. Lafforgue's global parameterization (2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (2002), Xue's finiteness and smoothness theorems and Yun–Zhang's Eisenstein decomposition (2017, 2019); §1.25 supplies the Q̄_ℓ-coefficients for compactly supported cohomology of non-quasi-compact shtuka stacks. Rests on the README and on LO-II and Sun.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31(3) (2018) 719–891; L. Lafforgue, Invent. Math. 147(1) (2002) 1–241; Yun–Zhang, Ann. of Math. 186(3) (2017) 767–911; each venue verified from its Crossref record. The change is a correction of a Check and adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
