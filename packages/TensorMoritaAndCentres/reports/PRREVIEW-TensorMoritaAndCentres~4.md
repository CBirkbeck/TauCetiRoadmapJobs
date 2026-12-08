# Review of TensorMoritaAndCentres (pull request #4743 at 41d4f08)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The four findings of the previous review are repaired: the tensor structure on `C ⊠ C^rev` and the general Frobenius–Perron theory now come from FiniteTensorAndExactModuleCategories §§0.4–0.5 (which exist at that roadmap's open head and do not consume this roadmap, so the mutual supply is gone), the module 2-equivalence of 2.2 is stated with its hypotheses and handedness and agrees with [EGNO] Theorem 7.12.16, and `Suggested.lean` exists, elaborates, and says why no headline is statable at the pins. There are two small corrections and four format notes, none blocking; two points are left for the human reviewers.

## C01 — Two declarations are attributed to Mathlib files that hold neither

In 0.1 (line 39) the README says that `Mathlib/CategoryTheory/Monoidal/Bimod.lean` "already supplies `Bimod.monoidalCategory` for `Bimod R R`", and the supplier contracts (line 242) cite `Mathlib/CategoryTheory/Monoidal/Mod/Bimodule.lean`. A reader who opens Mathlib at the pin finds neither. Mathlib's `Mathlib/CategoryTheory/Monoidal/Bimod.lean` has `Bimod.tensorBimod` and `Bimod.monBicategory`; the instance `Bimod.monoidalCategory` is declared in Tau Ceti, in `TauCeti/CategoryTheory/Monoidal/Bimod.lean`, and the braided commutative-algebra embedding is in `TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean`; Mathlib has no directory `CategoryTheory/Monoidal/Mod/`.

Text that would be right: "Mathlib's `Mathlib/CategoryTheory/Monoidal/Bimod.lean` supplies `Bimod.tensorBimod` and `Bimod.monBicategory`; Tau Ceti's `TauCeti/CategoryTheory/Monoidal/Bimod.lean` supplies `Bimod.monoidalCategory` for `Bimod R R`", and `TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean` in the contracts.

## C02 — The module docstring of `Suggested.lean` points at a section and a document that a reader cannot find

"Finite fusion centre FP dimension is separately statable in PivotalSpherical 11.6" (line 18–19): PivotalSpherical on main ends Layer 11 at 11.5, and its 11.4 is the global-dimension identity `dim Z(C) = (dim C)²`. A section 11.6 on the Frobenius–Perron dimension of the fusion centre exists only at the head of the open revision of PivotalSpherical, which neither the README nor the description names (the description lists FiniteTensorAndExactModuleCategories only as a supplier still open). Either cite PivotalSpherical 11.4 as it is on main, or drop the sentence, or name that revision in the description.

"Source/API status is recorded in the ledger" (line 20): no ledger is in the folder or named anywhere in the README. Drop the sentence or say "in README.md".

## N01 — Process wording in the README

Line 246, "not a claimed file at an older pin", describes an earlier state of the text; "PivotalSpherical §6.4 owns the split semisimple Deligne product" says the same timelessly. The "Authorship and sources" paragraph (lines 17–21) speaks of "author-side source/interface repairs"; the credit can stay without the narrative of repairs.

## N02 — Some *Needs:* lines and one reference still lack their number

The supplier contracts now give sections, but the *Needs:* lines of 0.1, 0.2, 1.1 and 1.2 still say "from FiniteTensorAndExactModuleCategories", "algebra reconstruction", "reconstruction" with no section (they are its 1.2, 3.2 and 2.2). In References, [CSZ] is given as "the simple-algebra exactness theorem" where 3.3 has Theorem 7.1, and the last two entries are bullets where the first two are not.

## N03 — The second sentence of the fourth Check does not say which `C` it is about

"For `D=Vec_G` the forgotten function algebra is already a simple algebra object under the regular action" is true for `C = Rep(G)` (the only `G`-stable ideals of the function algebra under the regular action are 0 and everything). Read with `C = Vec_G` it fails: the forgotten algebra is then `k^G` in degree `e`, a product of `|G|` copies of the unit. Write "For `C=Rep(G)`, `D=Vec_G`".

## N04 — Form of the module docstring

The docstring is titled "carrier audit" and does not say that the roadmap is `README.md`; it names the headlines of 2.2 and 3.3 and the product of 2.1 but not the double-dual theorem of 1.2, which lacks the same carrier (the dual tensor category `Fun_C(M,M)`).

## Previous findings

- R01 — repaired: "Consume the finite Deligne product, including its monoidal/rigid finite-tensor structure, from FiniteTensorAndExactModuleCategories §0.4"; listed on the *Needs:* lines of 2.1 and 3.1; that §0.4 states it at its open head.
- R02 — repaired: 3.1 now reads "Use FiniteTensorAndExactModuleCategories §§0.4–0.5 for finite Deligne tensor structure, simples/projective covers and general FP theory"; no citation of TensorFibreFunctorsAndReconstruction remains; that supplier does not consume this roadmap.
- R03 — repaired: "For a faithful exact module `M` over a finite multitensor category `C`, prove the 2-equivalence `N ↦ Fun_C(M,N)` from finite exact left `C`-modules to finite exact left `(C*_M)^rev`-modules", with precomposition and the witness form.
- R04 — repaired: `Suggested.lean` added; it states nothing and its docstring names the missing carriers (see C02, N04).
- C01 — repaired: "First compute `FPdim R(𝟙)=FPdim(C)` by [EGNO] Proposition 7.16.5(ii). Then use dominance and the adjoint dimension formula of Lemma 6.2.4 …", then Corollary 7.16.7.
- C02 — repaired: "`FPdim(C)=Σ_i FPdim(S_i) FPdim(P_i)`, not the sum of squares unless `C` is semisimple".
- C03 — repaired: the fourth Check now describes the simple-quotient route (see N03).
- C04 — partly repaired: the three absent files are no longer cited; the replacement cites two Mathlib paths that are Tau Ceti's (C01).
- C05 — repaired: "For compatible finite bimodule categories, construct `M ⊠_C N`".
- C06 — repaired: 3.2 cites "Proposition 8.5.3 and Exercise 8.5.2, equation (8.16)"; 3.3 adds Corollary 7.16.2 and Remark 7.16.3.
- C07 — repaired: "for `A=k[ε]/(ε²)`, `dim(A⊗_A A)=2`, whereas `dim(A⊗_k A)=4`".
- C08 — repaired in the supplier contracts and in the *Needs:* lines of 2.1, 3.1, 3.3, which now cite sections and [OU] Proposition 5.6(2); the earlier layers are N02.
- C09 — repaired: the description now says it adds one folder with README.md, Suggested.lean and metadata.toml and names all four sources (but see C02 for the open revision it leaves unnamed).
- N01 — repaired: "Lemma 7.11.3 through Proposition 7.11.6".
- N02 — partly repaired: paths now carry a library, two of them the wrong one (C01).
- N03 — repaired for the definition ("`FPdim(L)²=FPdim Z(C)` in the factorizable braided finite tensor category, as in [OU] §5.5"); the reference entries are N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.2 module 2-equivalence `N ↦ Fun_C(M,N)` to left `(C*_M)^rev`-modules | `M = C` regular; `C = Vec`, `M = Vec^n`, `N = Vec^m`; handedness of precomposition | Regular: `(C*_C)^rev = C`, `Fun_C(C,N) ≃ N`, identity. `Vec^n`: `m×n` matrices, rank-`m` module over `Mat_n(Vec)`. `(F₁⊗^rev F₂)·G = G∘F₂∘F₁ = F₁·(F₂·G)` | agrees with EGNO Thm 7.12.16 (target `Mod((C*_M)^op)`); with `D^rev ≃ C*_M` target is `D`-modules | none |
| 3.1 `FPdim R(𝟙)=FPdim(C)`, `FPdim Z(C)=FPdim(C)²`, `FPdim(C)=FPdim(C*_M)`, in this order | `Vec_G`; Sweedler `H` | `Vec_G`: `|G|`, `|G|²`. Sweedler: `1·2+1·2 = 4`, squares give 2, `dim D(H) = 16 = 4²` | order matches EGNO Prop. 7.16.5(ii) → Thm 7.16.6 (via Lemma 6.2.4) → Cor. 7.16.7 (via Thm 7.16.1) | none |
| 3.1 inputs from the supplier | FiniteTensorAndExactModuleCategories §§0.4, 0.5 at its open head | §0.4: `C ⊠ D` finite tensor, simples `S_i ⊠ T_j`, covers `P_i ⊠ Q_j`. §0.5: positive character, mono of equal dimension is iso, `FPdim(I(X))` formula | every input 3.1 and 3.3 use is stated there | none |
| 3.3 Lagrangian clause `FPdim(L)² = FPdim Z(C)` | `L` transported from `R_D(𝟙)`; Sweedler | `FPdim(L) = FPdim(D)`, `FPdim Z(C) = FPdim Z(D) = FPdim(D)²`; Sweedler `4² = 16` | agrees with OU §5.5 | none |
| 3.3 indecomposable commutative exact ⇒ simple | OU Prop. 5.6(2) | source: no non-trivial left or right ideals when indecomposable | locator right | none |
| 3.2 direction `Z(C) ≃ Z(D)` | `D^rev ≃ C*_M` | Prop. 8.5.3: `Z(C*_M) ≃ Z(C)^rev`; (8.16): `Z(C^op) ≃ Z(C)^rev`; compose: `Z(D) ≃ Z(C)` | both locators needed and now cited | none |
| 2.1 hypothesis "finite bimodule categories" | DSPS Thm 3.3 | source: finite right and left module categories over a finite tensor category, no exactness | agrees | none |
| Check 2 | `A = k[ε]/(ε²)` in `Vec_k` | `A⊗_A A ≅ A`, dim 2; `A⊗_k A`, dim 4 | true, separates | none |
| Check 4 | `C=D=Rep(G)`; `C=Rep(G)`, `D=Vec_G`; `C=D=Vec_G` | `kG` conj., quotients `End(V)`, bimodules `≃ Rep(G)`; `Fun(G)` regular, simple; for `C=Vec_G`: `k^G` in degree `e`, not simple | true as meant; second sentence needs its `C` | N03 |
| `Suggested.lean` "carriers absent at the pins" | dual tensor category, general FP dimension, exact module predicate | pins: `Functor.LeftLinear`, `NatTrans.IsLeftLinear` as classes only; no monoidal category of module functors, no nonsemisimple FP dimension | docstring's reason holds; nothing statable without building `Fun_C(M,M)` | C02, N04 |

Rows for the untouched statements stand as in the previous review, of `e65bb5a`.

- Source locators checked against the text: [EGNO] Lemma 7.11.3–Proposition 7.11.6, Theorem 7.12.16, Definition 7.12.17, Theorems 7.16.1 and 7.16.6, Corollaries 7.16.2 and 7.16.7, Remark 7.16.3, Exercise 8.5.2 with (8.16), Proposition 8.5.3 (EGNO lines 7741–7752, 7882, 8329–8432, 10252–10256); [OU] §5.5, Proposition 5.6, Theorem 5.13 (OU lines 1107, 1178–1203); [DSPS] Theorem 3.3 (DSPS line 690). All resolve. [CSZ] was not re-read: its locator is unchanged.
- Seeded sample: 0.1, 0.2, 2.1, 2.2, 3.1, 3.2, 3.3 fall in changed passages and were checked there; 1.1 and 1.2 are untouched.
- Library declarations opened at the pins: `Bimod.tensorBimod`, `Bimod.monBicategory` (`Mathlib/CategoryTheory/Monoidal/Bimod.lean`); `Bimod.monoidalCategory` (`TauCeti/CategoryTheory/Monoidal/Bimod.lean`); `TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean`; `TauCeti/CategoryTheory/Monoidal/Action/LinearFunctor.lean`; `TauCeti/CategoryTheory/Monoidal/Center/`.
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §§0.1–0.5, 1.1–1.2, 2.1–2.2, 3.1–3.2 (open, new folder: all exist); PivotalSpherical §§6.4, 11.1 (main: exist), 11.6 (open revision only: C02); OcneanuRigidity (main).
- Dependency check output: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. The former mutual citation was rechecked by reading both READMEs.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message at all (it has no declaration, so there is no one-tactic probe and no `#check` comparison to make). Nothing changed outside the folder.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorFibreFunctorsAndReconstruction, PivotalSpherical (main and its open revision); the finite Deligne product and the general Frobenius–Perron theory are owned by FiniteTensorAndExactModuleCategories and cited here and in TensorFibreFunctorsAndReconstruction; relative balanced products, the dual category and the centre criterion are owned here; nothing has two owners.
- Source independence: changed passages only; 6 passages compared with 2 sources (EGNO, OU), none shared (longest common run 5 words, the standing name of the ambient category in the Lagrangian clause, OU line 1185); largest share EGNO as before; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 is the centre criterion of [EGNO] Theorem 8.12.3, whose converse is proved as in Ostrik–Utiralova (2026, Corollary 5.14) from the simple-algebra theorem of Coulembier–Stroiński–Zorman (2025); Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (2014). Rests on the sources read.

## Not verifiable

- [CSZ] Theorem 7.1: not re-read this round (unchanged since the previous review, which read it).
- Whether a headline becomes statable after defining the dual category by hand: no scratch construction was attempted; decided by reading the pinned action and linear-functor files.

## Source issues

- **Error** in EGNO at the proof of Theorem 8.12.3, printed p. 223: the source says the category of `L`-modules in `C` is exact because it is exact over `C ⊠ C^op`; it should not restrict exactness to `C`, which fails when `C` is not semisimple; affects the proof; corrected in print at Ostrik–Utiralova, arXiv:2602.10519, Corollary 5.14 and Remark 5.15.
- **Misprint** in EGNO at the proof of Theorem 7.16.6, printed p. 168: the source says Proposition 7.16.5(i) gives the dimension of `I(1)`; it should be 7.16.5(ii); affects nothing.
- **Misprint** in OU at Corollary 5.14: the source says the algebra `Δ` in the unbraided category is indecomposable commutative exact; it should be an indecomposable exact algebra, as in Theorem 5.13; affects nothing.

## For the human reviewers

- [DSPS], [CSZ] and [OU] are cited in their arXiv versions only; [OU] (arXiv:2602.10519v2, 2026) is a preprint, and the converse of the headline criterion rests on it and on [CSZ].
- The README's opening (lines 17–21) and the description credit a named person and an AI drafting tool and say the attribution "does not claim independent expert review"; whether such a paragraph belongs in a roadmap is yours to decide.
- `Suggested.lean` states no theorem: every headline needs the dual tensor category or the general Frobenius–Perron dimension, neither at the pins; the acceptance test is therefore empty until the supplier's and this roadmap's carriers exist.
