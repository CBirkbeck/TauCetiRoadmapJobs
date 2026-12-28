# Review of PivotalSpherical (pull request #9794 at 62d2d53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `ce70b86`. Checked: every declaration named in the six new `*In Tau Ceti:*` lines (6.1, 6.2, 11.1, 11.2, 11.7) and in the corrected supplier-contract entry, opened in the pinned Tau Ceti and compared with the statement of its section; the fingerprint record; the sampled locators that fall in the changed sections (11.1, 11.7); the automatic checks; and the elaboration. Accepted, with no finding. There are two small corrections, neither blocking: two names in the 11.7 line are not in the pinned Tau Ceti, and `Suggested.lean` still restates with `sorry` the Layer 6 theorems that the new 6.1–6.2 lines record as proved. Nothing is left for a human beyond the final approval.

## C01 — Two declarations named in the `*In Tau Ceti:*` line of 11.7 are not in the pinned Tau Ceti

An `*In Tau Ceti:*` line records what the library contains at the pin. In 11.7 (README lines 921–923), the sentence beginning "The indicators with coefficients in an object of the centre are" names `CategoryTheory.Center.frobeniusSchurIndicator` and `CategoryTheory.Center.frobeniusSchurIndicator_unit`. Neither exists at the Tau Ceti pin of `lake-manifest.json` (`f98bd9c`, 2026-12-07). Its only categorical indicator is `TauCeti.frobeniusSchurIndicator` (`CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Basic.lean`), and no file under `CategoryTheory/Monoidal/Center/` mentions indicators. Both names were added to Tau Ceti main on 2026-12-25, in `TauCeti/CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Center.lean`. There the indicator takes two indices, `frobeniusSchurIndicator (m : ℕ) (l : ℤ)`, and the unit lemma is about `ν_{n,1}` at the unit object, so the README's "at the unit object is `ν_n(V)`" leaves out `l = 1`.

The smallest repair would remove that sentence from the 11.7 line, keeping its first sentence (`leftDim_induction_obj_f` and `rightDim_induction_obj_f` are at the pin) and its last. Once the pin moves past 2026-12-25, the sentence could come back with `l = 1`. 11.7 itself says that indicators with coefficients in the centre are ModularCategoryCongruenceAndGalois 0.3's subject, so that section's record might be a better place for it.

## C02 — In 6.1 and 6.2, the same theorems are now recorded as proved by Tau Ceti and restated with `sorry` in `Suggested.lean`

A reader of 6.1 now sees two lines one after the other. "Lean: `doubleDualTrace`, `squaredNorm`, `squaredNorm_congr`, `squaredNorm_pivotalIsoApp`" (line 216) points to this roadmap's `sorry` targets. The new "*In Tau Ceti:* `TauCeti.doubleDualTrace`, `TauCeti.squaredNorm`, `TauCeti.squaredNorm_congr` … `TauCeti.squaredNorm_pivotalIsoApp`" (line 219) says that the library proves the same statements. 6.2 does the same with `normGlobalDim_eq_globalDim` (line 230 against line 234). `Suggested.lean` declares `doubleDualTrace`, `squaredNorm` and `normGlobalDim` (lines 131, 136, 165) and states `squaredNorm_congr`, `squaredNorm_pivotalIsoApp` and `normGlobalDim_eq_globalDim` with `sorry` (lines 140, 147, 188). The pin proves all three in `CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`, and its `squaredNorm_congr` assumes only that the scalar map onto `End X` is surjective, not bijective. The module docstring already leaves out of the file what the pin has for Layer 11. This is the earlier review's remark on Layer 6: the README side is now repaired.

A repair, if wanted, would make these changes:

- delete those three definitions and three theorems from `Suggested.lean`;
- add `import TauCeti.CategoryTheory.Monoidal.Pivotal.SquaredNorm`;
- let `exists_radfordIso`, `normGlobalDim_ne_zero`, `existsUnique_pivotalCategory_of_normGlobalDim` and the Layer 11 statements use the pinned definitions;
- drop the `Lean:` sentence of 6.1 and the backticks on `normGlobalDim_eq_globalDim` in 6.2.

A probe copy with these changes elaborates at the pins with 21 `sorry` warnings and nothing else.

## Previous findings

The previous report, of `fde8722` (pull request #8038), had no finding. Its three small corrections all concerned text that pull request did not write:

- C01 (no `*In Tau Ceti:*` line on 11.1 and 11.2): repaired. The new lines read "*In Tau Ceti:* `CategoryTheory.Center.induction`, with the half-braiding `CategoryTheory.Center.inductionHalfBraiding`; the adjunctions …" and "`CategoryTheory.Center.forgetInductionAdjunction_unit_app_comp_inductionForgetAdjunction_counit_app` (in `Center C`) and …".
- C02 (`TauCeti.leftDim_ne_zero_of_simple` does not exist at the pin): repaired. The entry now reads "nondegeneracy `TauCeti.leftDim_ne_zero_of_surjective`".
- C03 (`Suggested.lean` Layer 6 restates what the pin has): partly repaired. 6.1 and 6.2 now name the pinned declarations, but `Suggested.lean` is unchanged. Carried as C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.1 line: `TauCeti.squaredNorm_congr`, "independence of `a` for scalar endomorphisms" | `Vec_k`, `X = k`, `a = c`; `X = k²`, `a = diag(1,c)` | `X = k`: `c·c⁻¹ = 1` for every `c`. `X = k²`: `(1+c)(1+c⁻¹)` gives 4 at `c = 1` and 9/2 at `c = 2`. Pin hypothesis: `algebraMap R (End X)` surjective | hypothesis needed and stated; matches 6.1 "for other `X` it depends on `a`" | none |
| 6.1 line: `TauCeti.isIso_doubleDualTrace` and its parenthetical | `X = 0`; `X = δ_g` in `Vec_G`, `a = c·can` | `X = 0`: trace 0, not invertible, excluded by `[Simple X]`. `δ_g`: trace `c ≠ 0`. Pin: simple `X`, finite semisimple, simple unit, algebraically closed, finite-dimensional `End X`, `[IsIso b]` | parenthetical matches the pin (finite-dimensional `End X` left implicit) | none |
| 6.1 line: `TauCeti.squaredNorm_pivotalIsoApp` | `FDRep ℂ S₃`, the 2-dimensional simple, canonical pivotal structure | `leftDim = rightDim = 2`, squared norm 4. Pin: `squaredNorm (pivotalIsoApp X) = leftDim X ≫ rightDim X` | agrees with 6.1 | none |
| 6.2 line: `normGlobalDim`, `normGlobalDim_congr`, `normGlobalDim_eq_globalDim` | `FDRep ℂ S₃`; `Vec(ℤ/2)` in characteristic 2 | `1 + 1 + 4 = 6 = globalDim`. Characteristic 2: `1 + 1 = 0`. `_congr` has no `CharZero`, matching "without `[CharZero k]`" | agrees with 6.2 | none |
| 11.1 line: `forget ⊣ I`, `I ⊣ forget`, exactness, faithfulness | `Vec(ℤ/2)` over `ℂ`, `I 𝟙`; `FDRep ℂ S₃` normalized `a_S` | `I 𝟙` underlying `2·𝟙`. Reciprocity: multiplicity 1 for each simple of `Z` over `δ_0`, 0 over `δ_1`. Normalized: `Tr(a_S.inv)ᘁ = 1`, `Tr a_S.hom = 4`; the Check's canonical `a_S` gives `2·2 = 4` | consistent with 11.1 and its Check. Faithfulness needs a simple unit (pin), inside 11.1's fusion setting | none |
| 11.1 line: "comparison with the coend … not included" | search of `Center/` at the pin | no coend or coinduction declaration under `CategoryTheory/Monoidal/Center/` | true at the pin | none |
| 11.2 line: averaging identity in `Center C` and on underlying morphisms | `FDRep ℂ S₃`; `Vec(ℤ/2)` in characteristic 2 | pin: unit ≫ counit `= normGlobalDim C a • 𝟙 Z`. Values: `6·𝟙`; `0`. The lemmas computing the unit and counit are exactly the inclusion and projection that 11.2 names | agrees with 11.2 | none |
| 11.7 line, sentence 1: `dim I V = dim C · dim V` | Fibonacci, `V = 𝟙` and `V = τ`, `φ = (1+√5)/2` | `dim C = 1 + φ²`. `I τ` from 11.7's Check: `φ + φ + φ² = 3φ + 1`; `φ(1 + φ²) = φ + φ³ = 3φ + 1`. `I 𝟙`: `1 + φ²`. Pin: `(leftDim (I X)).f = globalDim C ≫ leftDim X` | true; step 2 with `h = 𝟙` | none |
| 11.7 line, sentences 2–3: centre indicators | pin `f98bd9c`; Tau Ceti main | pin: absent. Main: `frobeniusSchurIndicator (m : ℕ) (l : ℤ)`; the unit lemma at `l = 1` | not at the pin | C01 |
| 11.7 line, sentence 4: "the two formulas … not included" | search of the pin | no indicator lemma under `Center/`; no `frobeniusSchurIndicator_smul_globalDim` | true | none |
| Supplier contracts: `TauCeti.leftDim_ne_zero_of_surjective` | `Vec` over `𝔽_p`, `X = k^p` and `X = k` | `k^p`: `End = M_p`, `leftDim = p = 0`, so the scalar hypothesis is needed. `k`: `1 ≠ 0`. Old name: absent at the pin | correct name and use | none |
| 11.1 statement (sample): [ENO] §5.8, Proposition 5.4, preprint p. 21 | eno lines 914–937 | printed page 21: `I(V)` restricted to `C` is `⊕_Y Y ⊗ V ⊗ Y*`; ENO's `I` is the left adjoint | locator and formula verified | none |
| 11.7 statement (sample): [NS07] Theorem 4.1 and Remark 4.3, p. 10 | NS07 lines 465–503; `Vec^ω(ℤ/2)`, `V = δ_1`, `n = 2` | source: spherical fusion over `ℂ`, `ν_n(V) = (dim C)⁻¹ ptr(θⁿ K(V))`, `θ = u⁻¹j`; Remark 4.3 gives `−n` for the other centre. Check: `(1+1)/2 = 1`, `(−1−1)/2 = −1` | locators verified; README extends to algebraically closed `k` of characteristic 0 with its own derivation | none |
| 6.1–6.2 `Lean:` targets against the pin (C02) | `Suggested.lean` lines 131–188; probe without them | three `sorry` theorems the pin proves (pin's `_congr` needs only surjectivity). Probe: exit 0, 21 `sorry` warnings | duplication | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.7 | ModularCategoryCongruenceAndGalois 0.3 | yes, on main | yes: operators `E_(m,l)` on `Hom(X, Vᵐ)` for `X` in `Z(C)` and their indicators | prose pointer, not a `*Needs:*` item; text unchanged |

- Changed passages: README lines 219–222, 234–235, 748–754, 764–770, 919–924 and 1040 only. No statement, hypothesis, `*Needs:*` line, heading or Lean declaration changes; no layer or item is removed or renumbered.
- Library declarations at the Tau Ceti pin: 22 read with their statements, namely the 21 names of the new lines and the corrected entry, plus `TauCeti.frobeniusSchurIndicator` (`SquaredNorm.lean`, `Nondegenerate.lean`, `Center/Induction/{Basic,Adjunction,Faithful,LeftAdjunction}.lean`, `Center/Semisimple.lean`, `FrobeniusSchur/Basic.lean`). 9 more were located: the Tau Ceti items on the `*Needs:*` lines of 11.1 and 11.7. The upstream `FrobeniusSchur/Center.lean` and its history were also read.
- Fingerprints: 6 units of this folder (6.1, 6.2, 11.1, 11.2, 11.7, 11.7.5), all recorded `editorial` and read so by the check. Each gains only a record line and nothing more must be proved, so `editorial` is right.
- Automatic checks: all passed at this head. My runs: `depcheck: 158 roadmaps, 1031 edges, 0 problem(s)`; `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, 24 `sorry` warnings and nothing else; the file is unchanged.
- Changes outside the folder: CategoricalOperatorAlgebras and the fingerprint record only, both the pull request's own. `metadata.toml` has `core = true`.
- Pull-request text against the head: the description's claims hold (eight sections recorded `editorial`: six here and two in CategoricalOperatorAlgebras; no statement or Lean declaration changes). "Declarations on Tau Ceti main" is true of Tau Ceti main; C01 is about the pin. Other open revisions of this folder add no record lines, and the description's merge-order paragraph covers the conflicting one.
- Downstream use: 11.7 headline, 6 clauses: spherical fusion `C` over algebraically closed `k`, characteristic 0 → hypotheses of 11.7; `I` → 11.1, `CategoryTheory.Center.induction`; twist `θ` → `TauCeti.balancedOfBraidedPivotal` on `Center C`; `ν_n` → `TauCeti.frobeniusSchurIndicator`; `Tr` → `CategoryTheory.Center.pivotalCategory`, `leftTrace_f`; `dim C ≠ 0` → `TauCeti.globalDim_ne_zero`.
- Filed text: none found.

Overlap check: read OcneanuRigidity, BraidedFusionAndModularData and PresentationsOfMonoidalCategories. The first two consume PivotalSpherical 6.1, 6.2 and 11.1–11.6 (owner: PivotalSpherical); the third shares nothing with the changed sections. The change adds no object.

Source independence: changed passages only. 6 added passages compared with 2 sources (ENO §2 and §5.8; NS07 Theorem 4.1); nothing shared, since they are lists of declaration names with short prose of the roadmap's own. Largest share: EGNO, 21 of 55 bracketed locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 11.7 is the indicator formula of Ng–Schauenburg (2007, Theorem 4.1), from which they derive the periodicity of indicators and the Frobenius–Schur exponent (ModularCategoryCongruenceAndGalois 0.3). 11.1–11.3 give the induction functor and semisimplicity of the centre of Etingof–Nikshych–Ostrik (2005, §5.8). Rests on the README and on ENO and NS07 as read.

Scope: mainstream mathematics — 11.7 is Theorem 4.1 of Ng–Schauenburg, Adv. Math. 211 (2007) 34–71 (arXiv text read; journal as the README and the pinned library's references give it). 9.2 rests on Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §4.11 (publisher's notice on the cached text). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
