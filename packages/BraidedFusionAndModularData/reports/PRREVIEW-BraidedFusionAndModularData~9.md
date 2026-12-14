# Review of BraidedFusionAndModularData (pull request #5627 at d3fe092)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 61 changed lines since `eafaf52`. The new §3.3 (modular identities over an algebraically closed field of characteristic zero) and the changed sentence of the opening overview were read in full: the mathematics of §3.3 is correct on every instance computed, its five [EGNO] locators hold at EGNO's own generality, and its three supplier citations resolve. One finding: `Suggested.lean` states none of §3.3, although every statement of it elaborates at the pins. There are four small corrections (two on untouched text) and one format note, none blocking. Nothing is left for a human beyond the three facts listed at the end.

## R01 (P2) — The acceptance file states none of §3.3, although each of its identities and its projective action is statable at the pins

§3.3 is the section the new consumer ModularCategoryCongruenceAndGalois rests on, and the opening overview now names it; but `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` is unchanged, fixes `ℂ` in every declaration, and its module docstring still says "The numerical layers are over ℂ" (lines 12–13). An implementer who proves the seven theorems of the file as they stand has proved nothing of §3.3, and the consumer's general-`k` statements have no tested supplier.

All of it is statable. On a scratch copy with `(k : Type*) [Field k] [IsAlgClosed k] [CharZero k]` and `ℂ` replaced by `k`, the seven definitions and seven theorems elaborate with `sorry` as the only warning (`TauCeti.endAlgEquivOfSimple`, `leftTrace`, `balancedOfBraidedPivotal`, `globalDim` are all generic in the field), and so does the action, against Mathlib `Matrix.ProjGenLinGroup` and the pinned `TauCeti.ModularGroup.slLift`:

```lean
theorem projective_action [DecidableEq (SimpleClasses C)] (h : (sMatrix k C).det ≠ 0) :
    ∃ ρ : SL(2, ℤ) →* Matrix.ProjGenLinGroup (SimpleClasses C) k,
      (∀ g : GL (SimpleClasses C) k, (g : Matrix _ _ k) = sMatrix k C →
        ρ ModularGroup.S = Matrix.ProjGenLinGroup.mk g) ∧
      (∀ g : GL (SimpleClasses C) k, (g : Matrix _ _ k) = tMatrix k C →
        ρ ModularGroup.T = Matrix.ProjGenLinGroup.mk g) := by
  sorry
```

The smallest change: state the §3.3 identities over `k` in the file (`S² = D E`, the fusion-character identity, Verlinde, `τ+ τ- = D`, `(S T)³ = τ- S²`, `S⁴ = D² I`, and the projective action above), and correct the docstring sentence. Two ways would do: generalise the existing block from `ℂ` to `k`, the docstrings pointing to §3.3 and the `ℂ` sections being the instance `k = ℂ`; or append the general-`k` declarations with their binders written out, leaving the `ℂ` ones as they are.

## C01 — The *Needs:* line of §3.3 names a declaration the pinned Tau Ceti does not have

`TauCeti.leftDim_ne_zero_of_simple` (line 229) occurs nowhere in Tau Ceti at the pin, nor on its main branch, so an implementer who searches for it finds nothing. The declaration that gives `d_j ≠ 0` is `TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`: for a nonzero object whose endomorphisms are scalar (surjectivity of `algebraMap R (End X)`), in a finite semisimple pivotal category. Replace the name; the hypotheses of §3.3 cover it.

## C02 — Untouched text: README §1.1 (line 78) carries the same name

`TauCeti.leftDim_ne_zero_of_simple` in §1.1 is the same missing declaration as in C01; the pinned name is `TauCeti.leftDim_ne_zero_of_surjective`. This line is not part of the change: a remark for a separate pull request.

## C03 — Untouched text: README §3.2 (lines 169–174), the FuchsianOrbifolds contract (lines 295–297) and the module docstring of `Suggested.lean` (lines 21–22) still plan the `SL₂(ℤ)` presentation that the pinned Tau Ceti proves

§3.3 rightly uses "the pinned modular-group presentation": `TauCeti.ModularGroup.slPresentation : PresentedGroup slRelators ≃* SL(2, ℤ)` (relators `s⁴`, `s² r⁻³`, `r = s t`) and `TauCeti.ModularGroup.slLift` are in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`. §3.2 still calls the presentation "a definite target, not a conditional library assumption", and the docstring gives its absence as the reason the action of §3.2 is not stated. The item stays; a separate pull request would name the declarations in it (`*In Tau Ceti:*`) and correct the docstring's reason.

## C04 — The description does not say that the pull request revises this roadmap

The description speaks of the congruence roadmap only ("This commit changes only the congruence roadmap's README and Suggested file") and is written for a later head (`e083367`, by its own Validation paragraph) than the one reviewed. Against `main` the pull request also revises BraidedFusionAndModularData, a roadmap on `main`: it adds §3.3 and changes the second paragraph of the overview; no section is removed or renumbered and `Suggested.lean` is unchanged. A sentence that would be right: "The pull request also adds §3.3 (modular identities and the projective modular action over an algebraically closed field of characteristic zero) to BraidedFusionAndModularData, which the new roadmap consumes; nothing there is removed or renumbered."

## N01 — Three inputs of §3.3 are named in words where a declaration exists

"split finite-dimensional commutative algebra character theory" (line 228) is, for the exhaustiveness claim, Mathlib `card_algHom_le_finrank` (`Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`); `D ≠ 0` is `TauCeti.globalDim_ne_zero`, already cited in §3.1; the action is `TauCeti.ModularGroup.slLift`. Naming them would save the implementer the search.

## Verified sound

Previous findings: the previous review of this folder had no finding and one repaired small correction; nothing to recheck.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 `S² = D E` | pointed `C₃`, `S_ab = ζ^(ab)`; semion `S=[[1,1],[1,−1]]` | `C₃`: `(S²)_ac = Σ_b ζ^(b(a+c)) = 3·[a+c=0]`, so `3E`; with `E=I` entry (1,1) is 0, not 3. Semion: `S²=2I`, `D=2` | true; dual permutation needed | none |
| §3.3 `N_i·(S_ja)_j = (S_ia/d_a)(S_ja)_j` | Fibonacci, `i=a=τ` | row `1`: left `S_ττ=−1`, right `(−1/φ)·φ=−1`; row `τ`: left `φ−1`, right `(−1/φ)(−1)=φ−1` | equal | none |
| §3.3 characters `χ_a` distinct and exhaustive | Fibonacci; symmetric `Rep(C₂)` (S singular) | Fibonacci: `χ_1=(1,φ)`, `χ_τ=(1,−1/φ)`, 2 = rank. `Rep(C₂)`: `χ_1=χ_g=(1,1)`, sign character `(1,−1)` missed | true with invertibility; false without | none |
| §3.3 Verlinde, `S_(k*,a)` | `C₃`, `N_11^2=1` | with dual: `(1/3)Σ_a ζ^a ζ^a ζ^a = 1`; without: `(1/3)Σ_a ζ^(4a) = 0` | equal; dual needed | none |
| §3.3 `τ+τ- = D`, `(ST)³ = τ- S²`, `S⁴=D²I` | semion, `θ=(1,i)`, `T=diag(1,−i)`; `Vec_k` | `τ±=1±i`, product 2. `(ST)³=(2−2i)I=τ-·2I`; `τ+` gives `(2+2i)I`. `S⁴=4I`. `Vec_k`: all sides 1 | equal; `τ-` is the right sum | none |
| §3.3 projective action `s↦[S]`, `t↦[T]` | pinned `slLift a b (a⁴=1) (a²=b³)`, `a=[S]`, `b=[S][T]` | `[S]⁴=[D²I]=1`; `[ST]³=[τ- S²]=[S]²` as `τ-≠0` from `τ+τ-=D≠0`; statement elaborates | holds; statable | R01 |
| §3.3 `d_j≠0`, `D≠0` over `k` | pinned declarations | `TauCeti.leftDim_ne_zero_of_surjective`; `TauCeti.globalDim_ne_zero` (`[Field k] [IsAlgClosed k] [CharZero k]`) | provided | C01 |
| `Suggested.lean` over general `k` (R01) | scratch copy, `ℂ → k` | 7 defs, 7 theorems, projective action, `simpleDim ≠ 0`: 9 `sorry` warnings, 0 errors | statable | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | PivotalSpherical §2.1 | yes, on main | yes: scalar traces `leftTrace f = r_f • leftDim X` for objects with scalar endomorphisms | hypotheses covered |
| §3.3 | PivotalSpherical §6.9 | yes, on main | yes: nonvanishing of the (norm) global dimension for fusion categories over algebraically closed characteristic zero | spherical case is also the pinned `TauCeti.globalDim_ne_zero` |
| §3.3 | PivotalSpherical §10.1 | yes, on main | yes: the twist of `TauCeti.balancedOfBraidedPivotal` is ribbon for braided spherical finite semisimple `k`-linear categories with scalar simple endomorphisms | hypotheses covered |

- Source locators checked against the text, 5 (all of §3.3): EGNO Proposition 8.14.2 (printed p. 227, EGNO line 11279), Corollary 8.14.4 (pp. 227–228, line 11315), Corollary 8.14.5 (p. 228, line 11338), Proposition 8.15.4 (p. 230, line 11481), Theorem 8.16.1 (p. 231, line 11568); the standing hypothesis from §8.13 on is an algebraically closed field of characteristic 0 (line 11120), which is §3.3's generality. No locator is flagged unverified by the README. The other sampled targets (0.1–3.2) lie in untouched text.
- Library declarations opened at the pin, 7: `TauCeti.leftDim_ne_zero_of_surjective` (`Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`Pivotal/Character.lean`), `TauCeti.ModularGroup.slRelators`, `slPresentation`, `slLift` (`NumberTheory/Modular/SpecialLinearPresentation.lean`), Mathlib `card_algHom_le_finrank`, `Matrix.ProjGenLinGroup`.
- Cross-roadmap citations resolved, 3 (table above); the consumer ModularCategoryCongruenceAndGalois cites §3.3 at README lines 49, 78, 267, 279, 301 and defines its own `sMatrixDLN`, `thetaMatrix`, `objectDim`, no name of this file.
- Supplier-addition form: §3.3 stands at the end of Layer 3 with the next free id; no heading, layer or item of the README at the merge base is removed or retitled; its sources are locators the README already gives; no record line, no gap.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the two folders of the pull request.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning; no `set_option`, no sorry'd data. The file is unchanged, so the one-tactic probe and the signature comparison of the earlier review stand.
- Downstream use: §3.3 as consumed by ModularCategoryCongruenceAndGalois §0.1, 6 clauses: field `k` → Mathlib `IsAlgClosed`, `CharZero`; category and trace → Tau Ceti pivotal/spherical API; twist → PivotalSpherical §10.1; `S`, `T`, `E`, `d_i`, `τ±` → §3.3 (definitions of `Suggested.lean` after `ℂ → k`); identities → §3.3, no Lean statement (R01); projective action → `TauCeti.ModularGroup.slLift`, no Lean statement (R01).

Overlap check: read QuantumGroupModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, PivotalSpherical, HopfBraidingAndDoubles, ModularCategoryCongruenceAndGalois; each cites BraidedFusionAndModularData as owner of the generic S-matrix, Verlinde and Gauss-sum identities; the general-field identities of §3.3 are owned here only, the dual-first-index adapter by ModularCategoryCongruenceAndGalois; nothing shared.

Source independence: changed passages only: 6 passages of §3.3 compared with 1 source (EGNO Definitions 8.13.2 and 8.15.1, Propositions 8.14.2 and 8.15.4, Corollaries 8.14.4–8.14.5, Theorem 8.16.1), none shared beyond the formulas; largest share EGNO, 23 of 24 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]); EGNO Remark 8.16.3 names the Ng–Schauenburg congruence theorem. Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about hosted builds and about a later head `e083367` concern services outside the worktree and were not checked.
- Open pull requests other than those named in the overlap line were not read.

## Source issues

- **Misprint** in EGNO at the display preceding Corollary 8.14.5, printed page 228: the source says the matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X` (for pointed `C₃` the printed matrix is an involution, not conjugate to `diag(ζ^x)`); affects a stated result.

## For the human reviewers

- **Scope / sources.** 23 of the README's 24 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Head.** The description's Validation paragraph names a newer head, `e083367`, than the reviewed `d3fe092`; this review does not cover it.
- **Authorship.** The README (lines 21–24) states that drafting was AI-assisted.
