# Review of PivotalSpherical (pull request #9794 at e73d0dc)
**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `62d2d53`, and a check of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the 11.7 line names only declarations of the pinned Tau Ceti, and `Suggested.lean` no longer restates what the pin proves for 6.1 and 6.2. The four remaining statements that use the squared norm elaborate against the pinned definitions, whose bodies are those of the removed ones. Accepted, with no finding; one small correction on the title, not blocking. Nothing is left for a human beyond the final approval.

## C01 — The title describes a documentation change to four sections, and the pull request also removes six declarations from `Suggested.lean`

A reader of the merge log sees "doc: name the Tau Ceti declarations behind PivotalSpherical 6.1, 6.2, 11.1 and 11.2" and does not learn that the acceptance test changed: the head removes `doubleDualTrace`, `squaredNorm`, `normGlobalDim`, `squaredNorm_congr`, `squaredNorm_pivotalIsoApp` and `normGlobalDim_eq_globalDim` from `TauCetiRoadmap/PivotalSpherical/Suggested.lean`, adds a line to 11.7, and changes CategoricalOperatorAlgebras. The description states all of this correctly, so only the title lags. A title that would cover it: "name the Tau Ceti declarations behind PivotalSpherical 6.1, 6.2, 11.1, 11.2 and 11.7, and drop their restatements from Suggested.lean".

## Previous findings

The previous review had no finding. Its two small corrections:

- C01 — repaired: the 11.7 line now reads "the case `h = 𝟙` of step 2 … is `CategoryTheory.Center.leftDim_induction_obj_f` and `CategoryTheory.Center.rightDim_induction_obj_f`. The two formulas of this section are not included." Both names are at the pin.
- C02 — repaired: `Suggested.lean` imports `TauCeti.CategoryTheory.Monoidal.Pivotal.SquaredNorm` and drops the three definitions and three theorems; 6.1 has no `Lean:` sentence and 6.2 says "It equals `TauCeti.globalDim C` for every pivotal structure".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.1, text after the `Lean:` sentence left | `Vec_k`: `X = k`, `a = c·can`; `X = k²`, `a = diag(1,c)` | `X = k`: `c·c⁻¹ = 1`. `X = k²`: `(1+c)(1+c⁻¹)` is 4 at `c = 1`, 9/2 at `c = 2` | statement unchanged and true; ENO Proposition 2.1, Definition 2.2 at eno lines 157–175, preprint p. 4 | none |
| 6.2, "It equals `TauCeti.globalDim C` for every pivotal structure" | `FDRep ℂ S₃`; `Vec(ℤ/2)` in characteristic 2 | `1 + 1 + 4 = 6` on both sides; characteristic 2: `1 + 1 = 0` on both sides, pin lemma has no `CharZero` | agrees with `TauCeti.normGlobalDim_eq_globalDim` | none |
| pinned definitions against the removed ones | bodies read at the pin | `doubleDualTrace`: `η_ X Xᘁ ≫ b ▷ Xᘁ ≫ ε_ Xᘁ Xᘁᘁ`; `squaredNorm`: `doubleDualTrace a.hom ≫ doubleDualTrace (a.invᘁ)`; `normGlobalDim`: `∑ S, squaredNorm (a S)`; pin asks `RightRigidCategory` only | same bodies, weaker class | none |
| `exists_radfordIso` (6.7), now on `TauCeti.doubleDualTrace` | simple `L`, `a → c·a`; `Vec_G`, `a = can` | left side scales by `c`; right side by `c⁻¹·c² = c`. `Vec_G`: both traces 1, `e_L = can** ∘ can` | well defined on simples; elaborated type names `TauCeti.doubleDualTrace` | none |
| `normGlobalDim_ne_zero` (6.9), now on `TauCeti.normGlobalDim` | `Vec(ℤ/2)` over `ℂ`; `FDRep ℂ S₃`; characteristic 2 | 2; 6; `1 + 1 = 0`, excluded by `[CharZero k]` in the signature | true with the hypothesis; not proved at the pin (no such lemma there) | none |
| `normGlobalDim_center` (11.4) | `Vec(ℤ/2)`; `FDRep ℂ S₃` | centre of `Vec(ℤ/2)`: four invertibles, `4 = 2·2`. Centre of `Rep S₃`: dimensions 1,1,2,3,3,2,2,2, squares sum to `36 = 6·6` | true | none |
| `existsUnique_pivotalCategory_of_normGlobalDim` (6.3) | `Vec(ℤ/2)`; the Galois conjugate of Fibonacci | `Vec(ℤ/2)`: `2 = FPdim`. Conjugate Fibonacci: `1 + (1−φ)² ≈ 1.38` against `1 + φ² ≈ 3.62`, hypothesis fails | hypothesis does its work | none |
| 11.7 line, sentence 1 | Fibonacci, `V = τ` | `φ + φ³ = 3φ + 1 = (1 + φ²)φ` | true; both names in `CategoryTheory/Monoidal/Center/Semisimple.lean` at the pin | none |

The rows for untouched statements stand as in the previous review, of `62d2d53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.7 | ModularCategoryCongruenceAndGalois 0.3 | yes, on main | yes | prose pointer, not a `*Needs:*` item; text unchanged |

- Changed passages: README 6.1 (the `Lean:` sentence leaves), 6.2 (one Lean name becomes prose), 11.7 (one sentence leaves); `Suggested.lean`: one import, the module docstring's last paragraph, six declarations removed. No heading, `*Needs:*` line, layer or item changes.
- Library declarations opened at the Tau Ceti pin: `doubleDualTrace`, `squaredNorm`, `squaredNorm_congr` (`CommSemiring`, surjective), `squaredNorm_pivotalIsoApp`, `normGlobalDim`, `normGlobalDim_congr`, `normGlobalDim_eq_globalDim` in `CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`; `leftDim_induction_obj_f`, `rightDim_induction_obj_f` in `CategoryTheory/Monoidal/Center/Semisimple.lean`. No indicator declaration under `CategoryTheory/Monoidal/Center/`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 21 `sorry` warnings and nothing else. `#check` of `exists_radfordIso`, `normGlobalDim_ne_zero` and `normGlobalDim_center` shows `TauCeti.doubleDualTrace` and `TauCeti.normGlobalDim` with every section hypothesis present, `[CharZero k]` included.
- Fingerprints: 7 units of this folder (6.1, 6.2, 6.7, 11.1, 11.2, 11.7, 11.7.5), each recorded `editorial` and read so by the check. 6.1 and 6.2 lose Lean signatures that the pin proves, in a more general form; 6.7 changes only through the definition its Lean statement resolves to, which has the same body. Nothing more must be proved, so `editorial` is right.
- Automatic checks: all passed. My runs: `depcheck: 167 roadmaps, 1132 edges, 0 problem(s)`; `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Changes outside the folder: CategoricalOperatorAlgebras and the fingerprint record only, both the pull request's own. `metadata.toml` has `core = true`.
- Pull-request text: every sentence of the description about PivotalSpherical holds at this head (the six removed declarations, the import, the four statements now on the pinned definitions, "Seven units", 7 + 16 = 23 against the record). The title is C01.
- Filed text: none found.

Overlap check: read OcneanuRigidity, BraidedFusionAndModularData, PresentationsOfMonoidalCategories; nothing shared. OcneanuRigidity on main cites PivotalSpherical 6.1 and 6.2 with the names `doubleDualTrace`, `squaredNorm`, `normGlobalDim` and `normGlobalDim_eq_globalDim`: both sections stand, and each names the Tau Ceti declaration of the same short name, so the citation still resolves.

Source independence: changed passages only. 3 changed passages (6.1, 6.2, the module docstring) compared with 1 source (ENO at Proposition 2.1 and Definition 2.2), none shared; the change removes text and adds one sentence of declaration names. Largest share: EGNO, 20 of 55 bracketed locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 11.7 is the indicator formula of Ng–Schauenburg (2007, Theorem 4.1), from which they derive the periodicity of indicators and the Frobenius–Schur exponent (ModularCategoryCongruenceAndGalois 0.3). 11.1–11.3 give the induction functor and semisimplicity of the centre of Etingof–Nikshych–Ostrik (2005, §5.8). Rests on the README and on ENO as read.

Scope: mainstream mathematics — 11.7 is Theorem 4.1 of Ng–Schauenburg, Adv. Math. 211 (2007) 34–71 (arXiv text read; journal as the README and the pinned library's references give it). 9.2 rests on Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §4.11 (publisher's notice on the cached text). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentences about CategoricalOperatorAlgebras were checked only for the count of its units in the fingerprint record (16); their content belongs to the review of that folder.

## Source issues

- none

## For the human reviewers

- none
