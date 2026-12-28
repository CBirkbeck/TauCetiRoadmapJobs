# Review of PivotalSpherical (pull request #9794 at 62d2d53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `ce70b86`. Checked: every declaration named in the new `*In Tau Ceti:*` lines of 6.1, 6.2, 11.1, 11.2 and 11.7 and in the corrected supplier-contract entry, opened in the pinned Tau Ceti and compared with the statement of its section; the fingerprint record; the locators of the changed sections; the dependency and section checks; and the elaboration. Accepted, with no finding. There are two small corrections, neither blocking: two names in the 11.7 line are not in the pinned Tau Ceti, and `Suggested.lean` still restates with `sorry` the Layer 6 theorems that the new 6.1 and 6.2 lines record as proved. Nothing is left for a human beyond the final approval.

## C01 — Two declarations named in the `*In Tau Ceti:*` line of 11.7 are not in the pinned Tau Ceti

An `*In Tau Ceti:*` line records what the library contains at the pin, so a reader who looks these two names up in the pinned library finds nothing. In 11.7 (README lines 921–923), the sentence "The indicators with coefficients in an object of the centre are `CategoryTheory.Center.frobeniusSchurIndicator`, which at the unit object is `ν_n(V)` (`CategoryTheory.Center.frobeniusSchurIndicator_unit`)" names two declarations that the Tau Ceti pin of `lake-manifest.json` (`f98bd9c`, 2026-12-07) does not have: its only categorical indicator is `TauCeti.frobeniusSchurIndicator` (`CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Basic.lean`), and nothing under `CategoryTheory/Monoidal/Center/` mentions indicators. Both names exist on Tau Ceti main, in `TauCeti/CategoryTheory/Monoidal/Pivotal/FrobeniusSchur/Center.lean`. There the indicator takes two indices, `frobeniusSchurIndicator (m : ℕ) (l : ℤ)`, and the unit lemma is the case `l = 1`, so "at the unit object is `ν_n(V)`" leaves out `l = 1`.

The smallest repair would remove that sentence from the 11.7 line, keeping its first sentence (`leftDim_induction_obj_f` and `rightDim_induction_obj_f` are at the pin) and its last. Once the pin moves past that file, the sentence could come back with `l = 1`.

## C02 — In 6.1 and 6.2, the same theorems are now recorded as proved by Tau Ceti and restated with `sorry` in `Suggested.lean`

A reader of 6.1 now sees two lines one after the other. "Lean: `doubleDualTrace`, `squaredNorm`, `squaredNorm_congr`, `squaredNorm_pivotalIsoApp`" (line 216) points to this roadmap's `sorry` targets, and the new "*In Tau Ceti:* `TauCeti.doubleDualTrace`, `TauCeti.squaredNorm`, `TauCeti.squaredNorm_congr` …" (line 219) says the library proves the same statements. 6.2 does the same with `normGlobalDim_eq_globalDim` (line 230 against line 234). `Suggested.lean` defines `doubleDualTrace`, `squaredNorm` and `normGlobalDim` (lines 131, 136, 165) and states `squaredNorm_congr`, `squaredNorm_pivotalIsoApp` and `normGlobalDim_eq_globalDim` with `sorry` (lines 140, 147, 188). The pin proves all three in `CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`, and its `squaredNorm_congr` assumes only that the scalar map onto `End X` is surjective, where the file's assumes bijective. The module docstring already leaves out of the file what the pin has for Layer 11.

A repair, if wanted: delete those three definitions and three theorems from `Suggested.lean`, add `import TauCeti.CategoryTheory.Monoidal.Pivotal.SquaredNorm`, and drop the `Lean:` sentence of 6.1 and the backticks on `normGlobalDim_eq_globalDim` in 6.2. Nothing else in the file needs to change: a probe copy with exactly those deletions and that import elaborates at the pins with 21 `sorry` warnings and nothing else, the remaining statements (`exists_radfordIso`, `normGlobalDim_ne_zero`, the Layer 11 theorems) resolving to the pinned definitions.

## Previous findings

The previous review read this same head and had no finding. Its two small corrections are carried as C01 and C02 above; both were checked again and stand. The folder's files are unchanged since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.1 line: `TauCeti.squaredNorm_congr`, "independence of `a` for scalar endomorphisms" | `Vec_k`: `X = k`, `a = c·can`; `X = k²`, `a = diag(1,c)` | `X = k`: `c·c⁻¹ = 1` for all `c`. `X = k²`: `(1+c)(1+c⁻¹)` is 4 at `c = 1`, 9/2 at `c = 2`. Pin hypothesis: `algebraMap R (End X)` surjective | parenthetical needed and correct; agrees with 6.1 "for other `X` it depends on `a`" | none |
| 6.1 line: `TauCeti.isIso_doubleDualTrace` with its parenthetical | `X = 0`; `X = δ_g` in `Vec_G`, `b = c·can` | `X = 0`: trace 0, excluded by `[Simple X]`. `δ_g`: trace `c ≠ 0`. Pin: simple `X`, finite semisimple, simple unit, `IsAlgClosed k`, finite-dimensional `End X`, `[IsIso b]` | parenthetical matches the pin | none |
| 6.1 line: `TauCeti.squaredNorm_pivotalIsoApp` | `FDRep ℂ S₃`, 2-dimensional simple | `leftDim = rightDim = 2`, product 4. Pin: `squaredNorm (pivotalIsoApp X) = leftDim X ≫ rightDim X` | agrees with 6.1 | none |
| 6.2 line: `normGlobalDim`, `normGlobalDim_congr`, `normGlobalDim_eq_globalDim` | `FDRep ℂ S₃`; `Vec(ℤ/2)` in characteristic 2 | `1 + 1 + 4 = 6 = globalDim`. Characteristic 2: `1 + 1 = 0`, allowed since `_congr` and `_eq_globalDim` have no `CharZero` | agrees with 6.2 ("without `[CharZero k]`") | none |
| 11.1 line: two adjunctions, exactness, faithfulness, normalized `a_S` | `Vec(ℤ/2)`, `I 𝟙`; `FDRep ℂ S₃` | `I 𝟙` underlying `δ_0 ⊕ δ_0`. Normalized `a_S`: `Tr((a_S.inv)ᘁ) = 1`, so `Tr(a_S.hom) = 4` for the 2-dimensional simple; canonical `a_S` gives `2·2 = 4`. Pin: `induction_faithful` assumes `Simple (𝟙_ C)` | consistent with 11.1 and its Check; two-sided adjoint gives exactness | none |
| 11.1 line: "comparison with the coend … not included" | search of `Center/` at the pin | no `coend` or coinduction declaration under `CategoryTheory/Monoidal/Center/` | true at the pin | none |
| 11.2 line: averaging identity, in `Center C` and on underlying morphisms | `FDRep ℂ S₃`; `Vec(ℤ/2)` in characteristic 2 | pin: unit of `forget ⊣ I` then counit of `I ⊣ forget` is `normGlobalDim C a • 𝟙 Z`; values `6·𝟙` and `0`. Unit and counit lemmas: inclusion of and projection to the `𝟙`-summand | agrees with 11.2 | none |
| 11.7 line, sentence 1: `dim I V = dim C · dim V` | Fibonacci, `V = τ`, `φ² = φ + 1` | `I τ` underlying `τ ⊕ τ⊗τ⊗τ`: `φ + φ³ = 3φ + 1`. `dim C · dim τ = (1 + φ²)φ = φ + φ³ = 3φ + 1`. Step 2 at `h = 𝟙`: `Tr(𝟙) = dim C · Tr(q ≫ p) = dim C · dim V` | true; pin: `(leftDim (I X)).f = globalDim C ≫ leftDim X` | none |
| 11.7 line, sentence 2: centre indicators | pin `f98bd9c`; Tau Ceti main | pin: both names absent. Main: `frobeniusSchurIndicator (m : ℕ) (l : ℤ)`; unit lemma at `(n, 1)` equals `TauCeti.frobeniusSchurIndicator k V n` | not at the pin | C01 |
| 11.7 line, sentence 3: "the two formulas … not included" | search of the pin | no `frobeniusSchurIndicator_smul_globalDim`, no indicator lemma under `Center/` | true | none |
| Supplier contracts: `TauCeti.leftDim_ne_zero_of_surjective` | `Vec` over `𝔽_p`: `X = k^p`, `X = k` | `k^p`: `End = M_p`, `leftDim = p = 0`, so the scalar hypothesis is needed. `k`: `1 ≠ 0`. Old name `leftDim_ne_zero_of_simple`: absent at the pin | correct name | none |
| 6.2 statement (sample): [ENO] Definition 2.2, p. 4; [EGNO] Definition 7.21.3 | eno lines 157–175; egno line 8946 | ENO p. 4: `|V|² = Tr_V(a) Tr_{V*}((a⁻¹)*)`, sum over simples; EGNO 7.21.3: categorical dimension of a multifusion category | locators hold | none |
| 11.1 statement: [ENO] §5.8, Proposition 5.4, p. 21 | eno line 937 | `I(V)` restricted to `C` is `⊕_Y Y ⊗ V ⊗ Y*` | locator and formula hold | none |
| 6.1–6.2 `Lean:` targets against the pin | `Suggested.lean` lines 131–188; probe without them | three `sorry` theorems the pin proves. Probe: 21 `sorry` warnings, nothing else | duplication | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.7 | ModularCategoryCongruenceAndGalois 0.3 | yes, on main ("0.3 Indicator foundations before congruence") | yes | prose pointer, not a `*Needs:*` item; text unchanged |

- Changed passages: README lines 219–222, 234–235, 748–754, 764–770, 919–924 and 1040 only. No statement, hypothesis, `*Needs:*` line, heading or Lean declaration changes; no layer or item is removed or renumbered, so the record at the merge base is kept.
- Library declarations at the Tau Ceti pin: the 21 names of the new lines and the corrected entry located by declaration, 14 read with their statements and hypotheses (`SquaredNorm.lean`, `Nondegenerate.lean`, `Center/Semisimple.lean`, `Center/Induction/{Adjunction,LeftAdjunction,Faithful}.lean`); the Tau Ceti main file `FrobeniusSchur/Center.lean` read for C01.
- Fingerprints: 6 units of this folder (6.1, 6.2, 11.1, 11.2, 11.7, 11.7.5), recorded `editorial` by one roadmap entry and read so by the check. Each gains only a record line; nothing more must be proved, so `editorial` is right.
- Automatic checks: all passed. My runs: `depcheck: 164 roadmaps, 1098 edges, 0 problem(s)`; `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: 24 `sorry` warnings and nothing else.
- Changes outside the folder: CategoricalOperatorAlgebras and the fingerprint record only, both the pull request's own. `metadata.toml` has `core = true`.
- Pull-request text: every sentence about PivotalSpherical holds at this head ("declarations on Tau Ceti main" is true of main; C01 is about the pin). The counts for CategoricalOperatorAlgebras are under `## Not verifiable`.
- Downstream use: 11.7 headline, 6 clauses: spherical fusion `C` over algebraically closed `k` of characteristic 0 → hypotheses of 11.7; `I` → 11.1, `CategoryTheory.Center.induction`; `θ` → `TauCeti.balancedOfBraidedPivotal`; `ν_n` → `TauCeti.frobeniusSchurIndicator`; `Tr` → `CategoryTheory.Center.pivotalCategory`, `leftTrace_f`; `dim C ≠ 0` → `TauCeti.globalDim_ne_zero`.
- Filed text: none found.

Overlap check: read OcneanuRigidity, BraidedFusionAndModularData, PresentationsOfMonoidalCategories; nothing shared by the changed passages, which add no object (the squared norm, the induction functor and the averaging identity stay PivotalSpherical's own, consumed by the first two).

Source independence: changed passages only. 6 added passages compared with 2 sources (ENO at Proposition 2.1, Definition 2.2 and Proposition 5.4; EGNO at Definition 7.21.3), none shared: they are lists of declaration names with short prose of the roadmap's own. Largest share: EGNO, 20 of 55 bracketed locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 11.7 is the indicator formula of Ng–Schauenburg (2007, Theorem 4.1), from which they derive the periodicity of indicators and the Frobenius–Schur exponent (ModularCategoryCongruenceAndGalois 0.3). 11.1–11.3 give the induction functor and semisimplicity of the centre of Etingof–Nikshych–Ostrik (2005, §5.8). Rests on the README and on ENO as read.

Scope: mainstream mathematics — 11.7 is Theorem 4.1 of Ng–Schauenburg, Adv. Math. 211 (2007) 34–71 (arXiv text read; journal as the README and the pinned library's references give it). 9.2 rests on Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §4.11 (publisher's notice on the cached text). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The description's count "all 16 units of CategoricalOperatorAlgebras, because its overview changes; for each of the 22" does not describe `62d2d53`, where the overview of that README is unchanged and the record classifies two of its units. The pull request has since gained two commits (head `478f568`) that change only CategoricalOperatorAlgebras and the record; the PivotalSpherical folder is identical there. The sentence belongs to that head and to the review of that folder, so no remark is made here.

## Source issues

- none

## For the human reviewers

- none
