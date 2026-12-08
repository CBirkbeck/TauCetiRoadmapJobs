# Review of FiniteTensorAndExactModuleCategories (pull request #4742 at 33be160)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 129 lines changed since `2b1b40f`, and no finding remains. Both findings of the previous review are repaired: 0.5 now builds the regular object from projective covers in the real projective Grothendieck module, and the statements of 3.1 and 3.3 are in `Suggested.lean`, with the carriers missing for 0.4, 0.5 and 3.2 named in its docstring. The five small corrections and two format notes are repaired as well, and the repairs introduced no new problem; there are no small corrections and no format notes. One fact about the authorship paragraph is left to the human reviewers.

## Previous findings

- R01 — repaired: 0.1 now chooses `E_i→S_i` for the generator and reserves `P_i→S_i` for "a projective cover"; 0.5 defines `R_C` "where `P_i` is the projective cover of `S_i` from 0.1"; 0.4 says the same.
- R02 — repaired: `internalHom_representable` and `action_exact_of_rightExact` are stated; the docstring names 0.4 (no carrier with the right-exact bilinear universal property), 0.5 (no real projective-cover Grothendieck module) and 3.2 as not statable.
- C01 — repaired: 0.5 lists "preservation of projectives ([EGNO] Theorem 6.1.16)", then `F(R_C) = FPdim(C)/FPdim(D) · R_D` (Theorem 6.2.1), then Lemma 6.2.4, and defines surjectivity by every object being a subquotient.
- C02 — repaired: 0.3 reads "for finite-dimensional `k`-algebras `A,B`".
- C03 — repaired: "In `K₀(proj C) ⊗_ℤ ℝ`, define `R_C`", with the two actions of the Grothendieck ring from exact tensoring.
- C04 — repaired: "uses the algebra `A` in the monoidal opposite `Cᴹᵒᵖ`: its left modules encode right `A`-modules … An opposite multiplication in `C` would require a braiding."
- C05 — repaired: the description now says it adds a new folder with three files, states four targets, and that the repair changes the README and the Lean file only.
- N01 — repaired: 0.4 cites Definition 1.11.1, Proposition 1.11.2, 4.6.1, 4.6.2 and says which deductions are its own; the References entry lists §§1.11, 7.3, 7.12.
- N02 — repaired: the ledger sentence and "author-side source/interface repairs" are gone; the docstring opens "The README is the roadmap"; the three definitions and four theorems are named in the README.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 `E_i` versus `P_i` | `Rep(ℤ/2)`, char ≠ 2, `E_1 = 1 ⊕ s` | `⊕E_i` is a projective generator; `E_1` is not a cover (not indecomposable); `P_1 = 1` is | notation now separates the two | none |
| 0.3 Eilenberg–Watts, finite-dimensional `A,B` | `A = k[x]` (excluded); `A = k[ε]/(ε²)`, `B = k`, `F = k ⊗_A -` | excluded case had `dim F(k[x]/xⁿ) = n`; included: `V = F(A) = k`, `F(k) = k = V ⊗_A k` | holds with the hypothesis | none |
| 0.4 covers and locators | `Rep(ℤ/p) ⊠ Rep(ℤ/p)`, char `p` | one simple `1 ⊠ 1`; cover `k[G] ⊠ k[G]`, dim `p²`; EGNO Def. 1.11.1 (right-exact bilinear universality), Prop. 1.11.2 found | holds | none |
| 0.5 `[X]R_C = FPdim(X)R_C` with covers | `Rep(ℤ/2)` char ≠ 2; `Rep(ℤ/p)` char `p` | `R = 1 + s`, `[s]R = s + 1`, `FPdim(C) = 2`; `R = [k[G]]`, `[k]R = R`, `FPdim(C) = 1·p` | holds; EGNO Defs 6.1.6–7, Prop. 6.1.11 | none |
| 0.5 action of `Gr(C)` on `K₀(proj C)` | `0→X'→X→X''→0`, `P` projective | `P ⊗ X''` projective, so `P ⊗ X ≅ P⊗X' ⊕ P⊗X''`: class depends on `[X]` only | well defined | none |
| 0.5 surjectivity, Theorem 6.1.16 | `Vec → Rep(ℤ/2)`, char 2 (trivial action) | simple-only definition: surjective, `F(k) = k` not projective; every-object definition: `k[G]` is no subquotient of a semisimple object, not surjective | corrected definition needed, as the README says | none |
| 0.5 `F(R_C) = FPdim(C)/FPdim(D)·R_D`, `FPdim(I(X))` | forgetful `Rep(ℤ/p) → Vec`, char `p` | `F([k[G]]) = p[k] = (p/1)R_Vec`; `I(k) = k[G]`, `FPdim = p = (p/1)·1` | holds; EGNO 6.2.1, 6.2.4 | none |
| Conventions: right modules via `Cᴹᵒᵖ` | algebra `A`, object `N` | `A ⊗ᵐᵒᵖ N = N ⊗ A`, so a left action in `Cᴹᵒᵖ` is `N ⊗ A → N`; multiplication `A ⊗ A → A` is the same map | correct, no braiding used | none |
| Check: `Rep(C₂)`, non-cover choice | `E_1 = 1 ⊕ s` | `R = 1 + 2s`; `[s]R = 2 + s ≠ 1 + 2s`; sum `1·2 + 1·1 = 3 ≠ 2` | true | none |
| Check: char 2 trivial-object functor | as above | image objects are sums of `k`; subquotients of semisimple are semisimple; `k[C₂]` is not | true | none |
| Lean `internalHom_representable` | regular action; `M = 0`; `Vec` on `k[ε]/(ε²)`-mod; one-tactic probe | `[m,n] = n ⊗ m*`; zero functor represented by 0; `Hom(X ⊗ m, n) = Hom(X, Hom_k(m,n))`; `simp`, `rfl`, `infer_instance`, `tauto`, `aesop` fail | true as stated, direction `X ↦ X ⋅ m` (`actionRight C m`), not padding | none |
| Lean `action_exact_of_rightExact` | `Vec` on finite `M`; DSPS Cor. 2.26; one-tactic probe | `X ⋅ m = m^(dim X)`, exact in both; DSPS assumes right exactness in `C` only, as the hypothesis `hrex`; probes and the anonymous-constructor `exact` fail | README = Lean = source, not padding | none |
| Docstring: 0.4, 0.5 not statable | grep of the pinned Mathlib and Tau Ceti | no Deligne-product carrier; Tau Ceti has `SplitK0` and `frobeniusPerronChar : SplitK0 C →+* ℝ` (semisimple), `AbelianK0`; no projective Grothendieck module | reasons correct | none |

The rows for untouched statements stand as in the previous review, of `2b1b40f`.

- Source locators checked against the text: EGNO Definitions 1.8.3, 1.8.5, 1.8.6, 1.11.1, 6.1.6, 6.1.7, Propositions 1.8.4, 1.11.2, 4.6.1, 6.1.11, Corollary 4.6.2, Theorems 6.1.16, 6.2.1, Lemma 6.2.4 (EGNO lines 941–965, 1224–1240, 3959–3978, 6135–6156, 6205, 6245, 6267); the authors' corrections list, dated November 8, 2026 as the README says, entry for p. 9; DSPS Theorem 2.18, Lemma 2.25, Corollary 2.26 (DSPS lines 519, 612, 643). All found and supporting the text. The corrected Exercise 7.10.4 agrees with 3.2's module-generator equivalence.
- Library declarations opened at the pin: Mathlib `CategoryTheory.Functor.Linear` (`CategoryTheory/Linear/LinearFunctor.lean`), `MonoidalLeftAction.actionRight` and `actionLeft` (`CategoryTheory/Monoidal/Action/Basic.lean`), `Functor.IsRepresentable` (`CategoryTheory/Yoneda.lean`); Tau Ceti `frobeniusPerronChar`, `frobeniusPerronDim` (`CategoryTheory/Semisimple/FrobeniusPerron.lean`), `AbelianK0` (`CategoryTheory/GrothendieckGroup/Abelian.lean`).
- Cross-roadmap citations: the diff adds none; those of the previous review are unchanged.
- Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. `#check @name` on a probe copy of the file: the two new theorems carry `IsAlgClosed k`, `RigidCategory C`, `MonoidalLinear k C`, `Simple (𝟙_ C)` and both `Category` instances; nothing dropped (the flagged category binders are present).
- Pull request text against the head: three files, four targets, suppliers, pins (Lean `v4.36.0-rc2`, the Tau Ceti and Mathlib revisions) all agree with the head.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical, OcneanuRigidity; ownership as in the previous review (split semisimple product and fusion Frobenius–Perron character: PivotalSpherical; the general finite ones: this roadmap). The change adds the definition of a surjective tensor functor; the open roadmap NonsymmetricTannakaReconstruction states the same every-object convention for its own use (not a supplier, no Lean declaration on either side): nothing shared.

Source independence: changed passages only; 6 passages compared with 2 sources (EGNO and its corrections list), none shared beyond formulas and forced statements; largest share EGNO; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 2–3 are the exact module categories and reconstruction theorem of Etingof–Ostrik and Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7), with the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (arXiv 1406.4204); they are prerequisites of categorical Morita theory. Rests on the README's sources, both read.

## Not verifiable

- none; EGNO, its corrections list (both from an author's page) and DSPS (arXiv) were read.

Automatic checks set aside as false positives: none failed.

## Source issues

- **Error** in EGNO at Definition 1.8.3, printed page 9: the source says a functor is surjective when each simple object of the target is a subquotient of an image; it should be every object of the target; affects a stated result (Theorem 6.1.16 fails for the trivial-action functor from vector spaces to representations of the group of order 2 in characteristic 2); corrected in print at the authors' corrections list, entry for p. 9.

## For the human reviewers

- Authorship: the README (lines 19–23) and the description credit drafting to an AI system named "sol 6.1" and state that no independent expert review is claimed; whether a README carries this paragraph is yours to decide.
