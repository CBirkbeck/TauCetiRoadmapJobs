# Review of BraidedFusionAndModularData (pull request #5627 at e083367)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since the previous review of `d3fe092` (the new commit touches only ModularCategoryCongruenceAndGalois), so the one finding of that review stands: `Suggested.lean` states none of §3.3, although every identity of it and its projective action elaborate at the pins over a general field. The mathematics of §3.3 was recomputed on the Ising category and holds. Four small corrections and one format note are carried, none blocking. Nothing is left for a human beyond the two facts listed at the end.

## R01 (P2) — The acceptance file states none of §3.3, although each of its identities and its projective action is statable at the pins

§3.3 is the section the pull request's second roadmap rests on (ModularCategoryCongruenceAndGalois cites it in its README at lines 52, 81, 283, 295 and 317), and the opening overview names it; but `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` is unchanged against `main`, fixes `ℂ` in every declaration, and its module docstring still says "The numerical layers are over ℂ" (line 12). An implementer who proves the seven theorems of the file as they stand has proved nothing of §3.3, and the consumer's general-`k` statements have no tested supplier.

All of it is statable. On a scratch copy of the file at this head with `(k : Type*) [Field k] [IsAlgClosed k] [CharZero k]` added to the `variable` line and `ℂ` replaced by `k`, the seven definitions and seven theorems elaborate with `sorry` as the only warning (7 warnings, 0 errors): `TauCeti.endAlgEquivOfSimple`, `leftTrace`, `balancedOfBraidedPivotal` and `globalDim` are generic in the field. The action is statable against Mathlib `Matrix.ProjGenLinGroup` and the pinned `TauCeti.ModularGroup.slLift`:

```lean
theorem projective_action [DecidableEq (SimpleClasses C)] (h : (sMatrix k C).det ≠ 0) :
    ∃ ρ : SL(2, ℤ) →* Matrix.ProjGenLinGroup (SimpleClasses C) k,
      (∀ g : GL (SimpleClasses C) k, (g : Matrix _ _ k) = sMatrix k C →
        ρ ModularGroup.S = Matrix.ProjGenLinGroup.mk g) ∧
      (∀ g : GL (SimpleClasses C) k, (g : Matrix _ _ k) = tMatrix k C →
        ρ ModularGroup.T = Matrix.ProjGenLinGroup.mk g) := by
  sorry
```

The smallest change: state the §3.3 identities over `k` in the file (`S² = D E`, the fusion-character identity, Verlinde, `τ+ τ- = D`, `(S T)³ = τ- S²`, `S⁴ = D² I`, and the projective action above), and correct the docstring sentence. Either generalise the existing block from `ℂ` to `k`, the `ℂ` sections of the README being the instance `k = ℂ`; or append the general-`k` declarations with their binders written out and leave the `ℂ` ones as they are.

## C01 — The *Needs:* line of §3.3 names a declaration the pinned Tau Ceti does not have

`TauCeti.leftDim_ne_zero_of_simple` (line 229) occurs nowhere in Tau Ceti at the pin, so an implementer who searches for it finds nothing. The declaration that gives `d_j ≠ 0` is `TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean` (a nonzero object whose endomorphisms are scalar, in a finite semisimple pivotal category). Replace the name; the hypotheses of §3.3 cover it.

## C02 — Untouched text: README §1.1 (line 78) carries the same name

`TauCeti.leftDim_ne_zero_of_simple` in §1.1 is the same missing declaration as in C01; the pinned name is `TauCeti.leftDim_ne_zero_of_surjective`. The line is not part of this pull request's change: a remark for a separate pull request, or one word to change while C01 is made.

## C03 — Untouched text: README §3.2 (line 172), the FuchsianOrbifolds contract and the module docstring of `Suggested.lean` (lines 21–22) still plan the `SL₂(ℤ)` presentation that the pinned Tau Ceti proves

§3.3 rightly uses "the pinned modular-group presentation": `TauCeti.ModularGroup.slPresentation : PresentedGroup slRelators ≃* SL(2, ℤ)` and `TauCeti.ModularGroup.slLift` are in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`. §3.2 still calls the presentation "a definite target, not a conditional library assumption", and the docstring gives its absence as the reason the action of §3.2 is not stated. The item stays; a separate pull request would name the declarations in it (`*In Tau Ceti:*`) and correct the docstring's reason.

## C04 — The description does not say that the pull request revises this roadmap

The description speaks of the congruence roadmap only; its sentence "This commit changes only the congruence roadmap's README and Suggested file" is true of the last commit, not of the pull request. Against `main` the pull request also revises BraidedFusionAndModularData, a roadmap on `main`: it adds §3.3 and changes the second paragraph of the overview; no section is removed or renumbered and `Suggested.lean` is unchanged. A sentence that would be right: "The pull request also adds §3.3 (modular identities and the projective modular action over an algebraically closed field of characteristic zero) to BraidedFusionAndModularData, which the new roadmap consumes; nothing there is removed or renumbered."

## N01 — Three inputs of §3.3 are named in words where a declaration exists

"split finite-dimensional commutative algebra character theory" (line 228) is, for the exhaustiveness claim, Mathlib `card_algHom_le_finrank`; `D ≠ 0` is `TauCeti.globalDim_ne_zero`, already cited in §3.1; the action is `TauCeti.ModularGroup.slLift`. Naming them would save the implementer the search.

## Previous findings

- R01 — not repaired: `Suggested.lean` is byte-identical to the file the previous review read; every declaration is over `ℂ` and the docstring says "The numerical layers are over ℂ". Written again as R01.
- C01 — not repaired: line 229 still reads `TauCeti.leftDim_ne_zero_of_simple`. Written again as C01.
- C02 — not repaired: line 78 still reads `TauCeti.leftDim_ne_zero_of_simple`. Written again as C02.
- C03 — not repaired: line 172 still reads "This is a definite target, not a conditional library assumption". Written again as C03.
- C04 — not repaired: the description still names no change to this roadmap. Written again as C04.
- N01 — not repaired: line 228 unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 `S² = D E` | Ising, `d=(1,1,√2)`, `S=[[1,1,√2],[1,1,−√2],[√2,−√2,0]]` | `S² = 4I`; `D = 1+1+2 = 4`, `E = I` (all self-dual) | equal | none |
| §3.3 `τ+ τ- = D` | Ising, `θ=(1,−1,ζ₁₆)` | `τ+ = 2ζ₁₆ ≈ 1.848+0.765i`, `τ- = 2ζ₁₆⁻¹`, product `4.000 = D` | equal | none |
| §3.3 `(S T)³ = τ- S²`, `T_ii = θ_i⁻¹` | Ising | `(ST)³ = (7.391−3.061i)·I`; `τ-·4 = 7.391−3.061i`; `τ+·4 = 7.391+3.061i` differs | equal; `τ-` is the right sum | none |
| §3.3 `S⁴ = D² I` | Ising | `(S⁴)₀₀ = 16 = D²` | equal | none |
| §3.3 Verlinde | Ising, `σ⊗σ = 1⊕ψ` | `N_σσ^ψ = (1/4)(2+2+0) = 1`; `N_σσ^σ = (1/4)(2√2−2√2+0) = 0` | equal | none |
| §3.3 projective action | pinned `slLift a b (a⁴=1) (a²=b³)`, `a=[S]`, `b=[S][T]`; Ising | `[S]⁴ = [16 I] = 1`; `[ST]³ = [τ- S²] = [S]²` since `τ- = 2ζ₁₆⁻¹ ≠ 0` | holds; statable | R01 |
| `Suggested.lean` over general `k` (R01) | scratch copy at this head, `ℂ → k`, `[Field k] [IsAlgClosed k] [CharZero k]` | 7 definitions, 7 theorems: 7 `sorry` warnings, 0 errors | statable | R01 |

The rows of the previous review for the other statements stand as in the previous review, of `d3fe092`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | PivotalSpherical §2.1 | yes, on main ("Scalar traces over a commutative ring") | yes | unchanged since the previous review |
| §3.3 | PivotalSpherical §6.9 | yes, on main ("Nonvanishing in characteristic zero") | yes | also the pinned `TauCeti.globalDim_ne_zero` |
| §3.3 | PivotalSpherical §10.1 | yes, on main ("The spherical-to-ribbon converse") | yes | unchanged since the previous review |

- Change since `d3fe092`: 0 lines in the folder; the pins are unchanged (the commit touches only the two files of ModularCategoryCongruenceAndGalois, the pull request's other roadmap; no file outside the two folders changes against `main`).
- Source locators checked against the text this round: 0 (no changed passage; the five EGNO locators of §3.3 were verified in the previous review and no seeded-sample target lies in a changed passage). No locator is flagged unverified by the README.
- Library declarations opened at the pin, 4: `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`), `TauCeti.ModularGroup.slPresentation`, `slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`); `leftDim_ne_zero_of_simple` occurs nowhere at the pin.
- Cross-roadmap citations resolved, 3 (table above); the consumer's citations of this roadmap (§3.3, §§0.2, 1.2) are not touched by the new commit.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (7); no `set_option`, no sorry'd data. The file is unchanged, so the one-tactic probe and the signature comparison of the earlier reviews stand.
- Downstream use: not redone (incremental); the line of the previous review stands, with the identities and the projective action of §3.3 having no Lean statement (R01).

Overlap check: read QuantumGroupModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, PivotalSpherical, HopfBraidingAndDoubles, ModularCategoryCongruenceAndGalois (as in the previous review; the overlap facts are unchanged, and the one other open pull request that touches this folder merges cleanly with this one); the general-field identities of §3.3 are owned here only, the dual-first-index adapter by ModularCategoryCongruenceAndGalois; nothing shared.

Source independence: changed passages only: 0 passages compared (no passage changed since `d3fe092`); the previous comparison stands: 6 passages of §3.3 with 1 source, none shared beyond the formulas; largest share EGNO, 23 of 24 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]); EGNO Remark 8.16.3 names the Ng–Schauenburg congruence theorem. Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about the hosted build of this head concern a service outside the worktree and were not checked.
- Open pull requests other than those named in the overlap line were not read.

## Source issues

- **Misprint** in EGNO at the display preceding Corollary 8.14.5, printed page 228: the source says the matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 23 of the README's 24 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Authorship.** The README (lines 21–24) states that drafting was AI-assisted.
