# Review of BraidedFusionAndModularData (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** An incremental re-review: this folder has not changed since `5f1fd72` (the new commit touches only BraidedFusionWittAndCores and FusionArithmeticAndLifting), so the three findings of the previous review stand unrepaired. The coprime-dimension criterion of §4.2 is still false as stated (the centre of `Rep(S₃)` is a counterexample; the source has the alternative `s_XY = 0`), the "canonical positive spherical structure" it uses still has no provider, and the acceptance file still states nothing of Layer 4 although Vafa's theorem elaborates at the pins. Seven small corrections (two on text this pull request does not touch) and two format notes are carried and do not block. Nothing is left for a human beyond the facts listed at the end.

## R01 (P1) — The coprime-dimension criterion of §4.2 is false: coprime simples may instead have vanishing S-entry

§4.2 (line 201) still says "relatively prime integer FP dimensions of simples X,Y imply that they projectively centralize". FusionArithmeticAndLifting §2.2 of this pull request builds its Burnside reduction on §4.2, and that argument needs exactly the case the sentence omits.

In the centre of `Rep(S₃)` (integral, nondegenerate) take `X = (e, ρ)` with `ρ` the 2-dimensional irreducible, `FPdim X = 2`, and `Y = (τ, 1)` on the class of a transposition, `FPdim Y = 3`. Then `s_XY` is a multiple of `χ_ρ(τ)·1 = 0`. If the double braiding on `X ⊗ Y` were `λ·id` with `λ ≠ 0`, its trace `s_XY` would be `6λ ≠ 0`. So `gcd(2,3) = 1` and `X, Y` do not projectively centralize. The source states a dichotomy: EGNO Lemma 9.15.1 (a Lemma, not "Proposition 9.15.1" as the Source line of §4.2, line 205, has it; EGNO line 15998) concludes that either `X` and `Y` projectively centralize each other or `s_XY = 0`.

The smallest change: "relatively prime integer FP dimensions of simples X,Y imply that either they projectively centralize or `s_XY = 0`", with the locator "Lemma 9.15.1", and the pair above as a Check (`s_XY = 0`, not projectively centralizing).

## R02 (P2) — The "canonical positive spherical structure" of an integral braided fusion category is used in §4.2 and supplied by nothing it cites

§4.2 (line 201) says "In an integral braided fusion category use its canonical positive spherical structure". That structure exists because a weakly integral fusion category over `ℂ` is pseudo-unitary (EGNO Proposition 9.6.5 and Corollary 9.6.6; EGNO lines 14415 and 14435). The *Needs:* line (line 203) cites PivotalSpherical §§6.3, 6.8–6.9. On main, §6.3 defines pseudo-unitarity by `dim C = FPdim C` and gives the spherical structure of a pseudo-unitary category; neither it, §6.8 nor §6.9 proves that integrality implies pseudo-unitarity, and BasedRingsAndFusionGradings and FusionArithmeticAndLifting in this pull request do not state it either (FusionArithmeticAndLifting §2.2 cites PivotalSpherical §§6.3, 6.9 "for pseudo-unitarity" in the same way). An implementer of the criterion has no section to take the structure from.

The smallest change: state it as a target of §4.2 with its locator ("over `ℂ`, a weakly integral fusion category is pseudo-unitary, hence carries the spherical structure of PivotalSpherical §6.3 with `d_X = FPdim X`; EGNO Proposition 9.6.5 and Corollary 9.6.6"), or add it at the end of PivotalSpherical Layer 6 in this pull request and cite that section.

## R03 (P2) — The acceptance file states nothing of Layer 4, although Vafa's theorem is statable with the definitions the file already has

Layer 4 is named for the finite-order theorem of §4.1, but `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` is as on main and its module docstring does not mention Layer 4, so nothing tests the new layer and a reader cannot tell which of its results were judged not statable.

On a copy of the file at this head, with one added import (`TauCeti.CategoryTheory.Semisimple.FrobeniusPerron`), the following elaborate with `sorry` as the only warning (run again at this head: 9 warnings, 0 errors):

```lean
theorem twist_pow_eq_one : ∃ N : ℕ, 0 < N ∧ ∀ i : SimpleClasses C, tMatrix C i i ^ N = 1 := by
  sorry

def ProjectivelyCentralize (X Y : C) : Prop :=
  ∃ c : ℂ, c ≠ 0 ∧ (β_ X Y).hom ≫ (β_ Y X).hom = c • 𝟙 (X ⊗ Y)

theorem projectivelyCentralize_or_sMatrix_eq_zero (i j : SimpleClasses C) (m n : ℕ)
    (hi : frobeniusPerronDim ℂ i.repr = m) (hj : frobeniusPerronDim ℂ j.repr = n)
    (hall : ∀ a : SimpleClasses C, ∃ r : ℕ, frobeniusPerronDim ℂ a.repr = r)
    (hmn : Nat.Coprime m n) :
    ProjectivelyCentralize C i.repr j.repr ∨ sMatrix C i j = 0 := by
  sorry
```

The smallest change: add the first statement (Vafa over `ℂ` for the spherical braided setting of the file) and, once R01 is repaired, the dichotomy; and say in the module docstring which Layer 4 results are not stated and what each lacks (the centralizer dimension formulas need the fusion-subcategory carrier of §0.1; the normalized matrix of §4.3 needs the traces built there).

## C01 — Three locators of the new sections point at the wrong place

§4.1 (line 195) cites "[EGNO] §8.17" for Vafa's theorem; §8.17 is the section on modular data, and the finite-order statement is §8.18, Theorem 8.18.1 and Corollary 8.18.2(i) (EGNO lines 11711 and 11722). §§0.3 and 4.2 (lines 78 and 205) cite "[DGNO] §§3–4"; §4 of DGNO is equivariantization and holds none of this. The statements are in §3: Theorems 3.10 and 3.14 for the dimension formulas, Lemma 3.15, Definitions 3.18–3.19 and Propositions 3.22 and 3.25 for projective centralizers. In EGNO the matching numbers are Theorems 8.21.1 and 8.21.5, Corollary 8.21.7, Lemma 8.22.1, Propositions 8.22.5–8.22.6 and Corollary 8.22.7. The third locator is the Lemma of R01.

## C02 — The reference list does not cover what the new sections cite

§4.1 cites "Vafa, Toward classification of conformal theories (1988)", which has no entry under References and no journal locator (EGNO's bibliography gives Physics Letters B 206 (1988)). The [EGNO] entry still lists §§8.6, 8.13–8.16, 8.19–8.20; the new sections also cite §§8.18, 8.21–8.22 and §9.15, and the [DGNO] entry names only Proposition 3.7.

## C03 — The opening overview describes the roadmap as it was before Layer 4

The overview ends its guide (line 18) with "followed by Gauss sums and the projective modular-group action" and gives base fields for Layers 0–3 only. A reader is not told that Layer 4 exists, nor over which field each of its parts works (§4.1 and the pivot-free part of §4.2 over an algebraically closed field of characteristic zero; the S-entry and coprime criteria over `ℂ`). One sentence for the layer and one clause for its fields would do.

## C04 — §4.3 asks for a proof that its source only asserts

"existence of choices giving integer T" (line 215) rests on EGNO Remark 8.19.4, which says that this can be shown and that the book does not need it; no argument is given there (EGNO line 11957). The target therefore has neither a route nor a source for one. Give the route with its *Needs:*, or mark the statement as one the source leaves unproved.

## C05 — §4.3 asks to construct the Drinfeld natural isomorphism, which the pinned Tau Ceti has

"Construct the Drinfeld natural isomorphism" (line 211) restates `drinfeldIso` and `drinfeldNatIso : 𝟭 C ≅ doubleRightDualFunctor C` of `TauCeti/CategoryTheory/Monoidal/Rigid/Drinfeld.lean`; the *Needs:* line of the same section already lists "Tau Ceti Drinfeld isomorphisms". Say "use" and name the declaration; what remains a target is the extension of simple-class choices to a natural `ψ`.

## C06 — Untouched text: README §1.1 (line 87) names a declaration the pinned Tau Ceti does not have

`TauCeti.leftDim_ne_zero_of_simple` occurs nowhere at the pin; the declaration that gives `d_j ≠ 0` is `TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`. Not part of this change: a remark for a separate pull request.

## C07 — Untouched text: README §3.2 (line 181) and the module docstring of `Suggested.lean` (lines 21–22) still plan the `SL₂(ℤ)` presentation that the pinned Tau Ceti proves

`TauCeti.ModularGroup.slPresentation` and `slLift` are in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`. The item stays; a separate pull request would name the declarations in it and correct the docstring's reason for not stating the action.

## N01 — One *Needs:* line in §4.2 covers results with different needs

The dimension formulas of the first paragraph need §§0.1–0.3, 1.2 and FiniteTensorAndExactModuleCategories §0.5; only the coprime criterion needs §2.2, §2.3 and §4.1, and nothing in the section appears to use §§3.1–3.2. As written (line 203), the pivot-free dimension formulas wait for Layer 3.

## N02 — `L²(X)` in §4.3 is not defined

The README elsewhere writes duals as `Xᘁ` and the source writes `X**`; say once that `L²(X)` (line 209) is the double dual, or write `Xᘁᘁ`.

## Previous findings

The folder is byte-identical to the head the previous review read (`5f1fd72`): 0 changed lines.

- R01 — not repaired: line 201 still reads "relatively prime integer FP dimensions of simples X,Y imply that they projectively centralize"; line 205 still "Proposition 9.15.1". Raised again as R01.
- R02 — not repaired: line 201 still reads "use its canonical positive spherical structure"; line 203 still cites only PivotalSpherical §§6.3, 6.8–6.9. Raised again as R02.
- R03 — not repaired: `Suggested.lean` has no Layer 4 declaration and its docstring does not mention Layer 4. Raised again as R03.
- C01–C07, N01, N02 — not repaired (same lines); carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2 coprime criterion (R01) | centre of `Rep(S₃)`, `X=(e,ρ)`, `Y=(τ,1)` | `FPdim = 2, 3`, gcd 1; `s_XY ∝ χ_ρ(τ)·1 = 0`; a scalar double braiding `λ` would give `s_XY = 6λ ≠ 0` | false as stated; EGNO Lemma 9.15.1 has the alternative `s_XY = 0` | R01 |
| §4.2 canonical spherical structure (R02) | PivotalSpherical §§6.3, 6.8, 6.9 on main; the pull request's other folders | §6.3 starts from `dim C = FPdim C`; no "integral ⇒ pseudo-unitary" in any; EGNO Prop. 9.6.5 proves it | unowned | R02 |
| §4.1 Vafa, Lean probe (R03) | copy of the file plus three declarations and one import | 9 `sorry` warnings, 0 errors; semion `θ=(1,i)` gives `N = 4`, Ising `N = 16` | statable and true on the instances | R03 |
| BraidedFusionWittAndCores §4.2 core dimension (changed text citing §4.2 here) | `C` nondegenerate, `E = C′ = Vec`, `G = 1`; toric code, `E = ⟨e⟩ ≃ Rep(C₂)` | first: `FPdim C = FPdim C·1/1`; second: `FPdim E′/|G| = 2/2 = 1 = 4·1/4` | agrees with `FPdim D · FPdim D′ = FPdim C · FPdim(D ∩ C′)` of §4.2 here | none |

The rows for the untouched statements stand as in the previous review, of `5f1fd72`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | PivotalSpherical §10.1 | yes, on main ("The spherical-to-ribbon converse") | yes | unchanged |
| §4.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main and at this head | yes | unchanged |
| §4.2 | PivotalSpherical §6.3 | yes, on main | partly | pseudo-unitary ⇒ spherical structure; not integral ⇒ pseudo-unitary (R02) |
| §4.2 | PivotalSpherical §6.8 | yes, on main ("The pivotalization") | yes | unchanged |
| §4.2 | PivotalSpherical §6.9 | yes, on main ("Nonvanishing in characteristic zero") | yes | unchanged |
| §4.3 | PivotalSpherical §6.1 | yes, on main ("Squared norms without a pivotal structure") | yes | unchanged |

- Change since `5f1fd72`: 0 lines in this folder; outside it, 15 changed lines in BraidedFusionWittAndCores and FusionArithmeticAndLifting (both folders of this pull request), none altering a citation of this roadmap. The ids those folders and BasedRingsAndFusionGradings cite here (§§0.1–0.3, 1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2) all exist at this head.
- Source locators checked against the text again: 4 (EGNO Lemma 9.15.1, Proposition 9.6.5, Corollary 9.6.6, Theorem 8.18.1). The seeded targets fall in unchanged text and were not re-read.
- Cross-roadmap citations resolved again: 6 (table above), headings confirmed on main.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at this head: 7 `sorry` warnings, nothing else.
- Record: Layers 0–3 of the README at the merge base are all at this head, unchanged (48 insertions, 0 deletions against the base); Layer 4 and §0.3 take new ids. No file changes outside the seven folders of the pull request.
- The description's account of this folder ("supplies … BraidedFusionAndModularData §§0.3, 4.1–4.3 …; Published IDs are preserved") agrees with the head.

Overlap check: read QuantumGroupModularData, ConcreteFusionCategories, PivotalSpherical, TensorGroupActionsAndEquivariantization, and BasedRingsAndFusionGradings, BraidedFusionWittAndCores, FusionArithmeticAndLifting of this pull request; nothing shared. #5627 conflicts in this README (it adds §3.3 in Layer 3); the description states that both sets of sections are kept by whichever merges second.

Source independence: changed passages only: no passage of this folder changed since the previous review, so nothing new was compared; as there, 6 passages compared with 2 sources, none shared beyond the formulas (8.69)–(8.71); largest share EGNO, 19 of 23 locators; contents compared with EGNO for the added layer: independent.

Research link: Layer 4 states Vafa's finite-order theorem (Vafa 1988, Anderson–Moore; EGNO §8.18), the centralizer dimension formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik 2010, and the coprime-dimension lemma behind the Burnside theorem for fusion categories of EGNO §9.15, which FusionArithmeticAndLifting uses. Rests on the README and on EGNO and DGNO as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only.
- The "S-entry characterization of projective centralization" of §4.2 is not a stated result of EGNO §§8.20–8.22 or DGNO §3; it appears only inside the proof of EGNO Lemma 9.15.1.
- Open pull requests other than those named in the overlap line were not read.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** 19 of the README's 23 source locators are to one textbook (EGNO 2015), read from an author's page; three are to DGNO (arXiv:0906.0620v3); one is to Vafa 1988, not read.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted; the description says EGNO locators "were checked against existing index summaries" and that it is "not a complete original-source audit".
