# Review of BraidedFusionAndModularData (pull request #5627 at 994b589)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 222 changed lines since `eafaf52`. The six remarks of the previous review are repaired: the new general-field block of `Suggested.lean` states the identities and the projective action of §3.3, and the mathematics of §3.3 and of that block was recomputed on the semion, pointed `C₃` and Ising categories and holds. One finding remains: two declarations of the new block are stated at a generality that no section of the README states (the transparency criterion over a general field, and the fusion-character identity without invertibility of `S`). There are two small corrections and one format note, none blocking; nothing is left for a human beyond the two facts listed at the end.

## R01 (P2) — The general-field block states the transparency criterion over `k`, which the README states only over `ℂ`, and the fusion-character identity without the invertibility that §3.3 assumes

The block is headed "General-field acceptance interfaces for README §3.3", but an implementer who proves every target of §3.3 has not proved `GeneralField.sMatrix_det_ne_zero_iff` (`TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean`, line 226): §3.3 opens with "Assume this actual `S` is invertible" (README line 183) and contains no criterion for invertibility, and the only place the README states one is §1.2, "For spherical `C` over `ℂ`, prove equivalence with invertibility of `S`" (line 100), whose *Needs:* is the `ℂ`-only §1.1; the overview says the same ("Trace/matrix Layers 1.1, 2 and §§3.1–3.2 work over `ℂ`", line 10). So the acceptance file tests a theorem over `k` that has no target, route, *Needs:* line or locator at that generality. In the same way `GeneralField.verlinde_diagonalization` (line 196) carries no hypothesis `(sMatrix k C).det ≠ 0`, and its docstring says it holds without modularity, while §3.3 states its character identity under the standing invertibility assumption.

Both Lean statements are true as written: [EGNO] fixes an algebraically closed field of characteristic zero from §8.13 on, formula (8.49) and Proposition 8.13.11(i) are for pre-modular categories, and Theorem 8.20.7 gives non-degeneracy iff `C′ = Vec` for braided fusion categories (with `s̃_XY = S_XY/(d_X d_Y)` and `d ≠ 0`, that is `det S ≠ 0`). So the smallest change is in the README, not in the Lean: in §3.3, say before "Assume this actual `S` is invertible" that symmetry, the unit row, `d_j ≠ 0` and the identity `Σ_k N_ij^k S_ka = S_ia S_ja / d_a` hold without that assumption ([EGNO] (8.49), Proposition 8.13.11), and add the criterion as a target over `k`: `S` is invertible iff the unit is the only transparent simple class ([EGNO] Theorem 8.20.7), with §0.1 on its *Needs:* line. Alternatively remove the criterion from the general-field block and add the hypothesis `h` to `verlinde_diagonalization`.

## C01 — The pull request and the open pull request that adds Layer 4 to this roadmap change the same place of the README, and neither states an order

The open pull request "Add finite and fusion tensor-category roadmap extensions" (#6418, same author) inserts `### 0.3` after §0.2 and `## Layer 4` directly after the last line of §3.2 of the README on `main`; this pull request rewrites the end of §3.2 and inserts §3.3 at that same line, so the two heads conflict in `TauCetiRoadmap/BraidedFusionAndModularData/README.md`. Nothing is planned twice (Layer 4 there cites §§3.1–3.2 and does not restate §3.3). One sentence in the description saying which of the two is rebased on the other would settle it.

## C02 — The description lists "the transparency criterion" among the interfaces of §3.3, and §3.3 has none

"Adds the general-field acceptance interfaces of BraidedFusionAndModularData §3.3: … the transparency criterion and the actual projective modular action." §3.3 at this head assumes invertibility and states no criterion for it (R01). After the repair of R01 by a sentence in §3.3 the description is right as it stands; after the other repair, drop the two words.

## N01 — The module docstring and the section comment of `Suggested.lean` narrate the file's history

"The original numerical block", "The appended GeneralField block" (lines 14–15), "The original complex declarations above remain intact" (lines 131–132): a reader a year from now needs "the block over `ℂ`" and "the block over general `k`". The sentence "Suggested interfaces are illustrative; the README is definitive and is not an exhaustive checklist of the mathematical targets" (lines 27–28) does not say which of the two it calls non-exhaustive.

## Previous findings

- R01 (the acceptance file states none of §3.3) — repaired: `Suggested.lean` lines 139–244 add the namespace `GeneralField` over `(k : Type u_k) [Field k] [IsAlgClosed k] [CharZero k]` with `sMatrix_sq`, `verlinde_diagonalization`, `verlinde`, `gauss_mul`, `st_cube`, `s_fourth` and `projective_action`; the docstring now reads "The appended GeneralField block states README §3.3 over algebraically closed characteristic-zero k". Two of its declarations go beyond §3.3 (R01 above).
- C01 — repaired: §3.3 *Needs:* reads "`TauCeti.leftDim_ne_zero_of_surjective` with nonzero simple objects and surjective scalar endomorphism maps" (line 228).
- C02 — repaired: §1.1 reads "consuming `TauCeti.leftDim_ne_zero_of_surjective`" (line 78).
- C03 — repaired: §3.2 reads "*Needs:* 3.1; `TauCeti.ModularGroup.slPresentation` and `TauCeti.ModularGroup.slLift`" and "Consume the existing presentation, with the second presented generator `r=st`"; the presentation `⟨s,t | (st)³=s², s⁴=1⟩` stays written out; the docstring's reason is corrected.
- C04 — repaired: the description says "The cumulative PR changes both roadmaps: it adds §3.3 to BraidedFusionAndModularData and its general-field Suggested block" and "It preserves all original sections".
- N01 — repaired: the *Needs:* line names `card_algHom_le_finrank`, `TauCeti.globalDim_ne_zero` and `TauCeti.ModularGroup.slLift`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 / `GeneralField.sMatrix_sq`: `S² = D E` | pointed `C₃`, `S_ab = ω^(2ab)`; Ising | `C₃`: `(S²)₁₁ = 1+ω+ω² = 0`, `(S²)₁₂ = 3 = D`; Ising `S² = 4I`, `E = I` | equal; identity permutation would fail on `C₃` | none |
| §3.3 / `gauss_mul`: `τ+ τ- = D` | `C₃`, `θ = (1,ω,ω)`; semion; `Rep(C₂)` | `C₃`: `(1+2ω)(1+2ω²) = 3`; semion `(1+i)(1−i) = 2`; `Rep(C₂)`: `4 ≠ 2`, `det S = 0` | equal under `det S ≠ 0`; control excluded by `h` | none |
| §3.3 / `st_cube`: `(S T)³ = τ- S²`, `T = diag(θ⁻¹)` | semion `S=[[1,1],[1,−1]]`, `T=diag(1,−i)` | `(ST)³ = (2−2i) I`; `τ- S² = (1−i)·2I`; `τ+` gives `2+2i` | equal; `τ-` is the right sum | none |
| §3.3 / `s_fourth`: `S⁴ = D² I` | `C₃`; Ising | `(3E)² = 9I`; `16 I` | equal | none |
| §3.3 / `verlinde`: `N_ij^k = D⁻¹ Σ_a S_ia S_ja S_(k*,a)/d_a`; Lean `(S·E)_xw = S_(x,w*)` | `C₃`, `N_11^2 = 1` | with `2* = 1`: `(1/3) Σ_a ω^(6a) = 1`; without the dual: `(1/3) Σ_a ω^a = 0` | equal; README and Lean agree | none |
| §3.3 eigenvector line / `verlinde_diagonalization` | `C₃`, `i=j=l=1`; semion `i=j=l=1` | `C₃`: lhs `S_21 = ω`, rhs `S_11² = ω⁴ = ω`; semion: `1 = 1`; `Rep(C₂)`, sign class: `S_0s = 1 = 1·1/1`, with `det S = 0` | true without `h`; §3.3 states it under invertibility | R01 |
| `GeneralField.sMatrix_det_ne_zero_iff` | `Rep(C₂)`, super vector spaces, semion | `Rep(C₂)`, sVec: `det S = 0`, non-unit class transparent (both sides false); semion: `det = −2`, `S_11 = −1 ≠ d²` (both true) | true over `k` ([EGNO] Thm 8.20.7); no README target over `k` | R01 |
| §3.3 / `projective_action`: `s↦[S]`, `t↦[T]` | pinned `slLift a b (a⁴=1) (a²=b³)`, `a=[S]`, `b=[S T]`; `SL(2,ℤ)`: `R = S*T`, `R³ = −I = S²`; `Vec` | `[S]⁴ = [D² I] = 1`; `[ST]³ = [τ- S²] = [S]²`, `τ- ≠ 0` since `τ+τ- = D ≠ 0`; `Vec`: target group trivial | holds; `ρ S = a`, `ρ T = ρ(S⁻¹R) = [T]` | none |
| §3.3 `S⁻¹ = D⁻¹ E S` | `C₃` | `S·E·S = E·S² = 3E² = 3I` (uses `S_(i*,j) = S_(i,j*)`) | equal | none |
| §3.3 exhaustive characters | `|I|` distinct `χ_a` (columns of invertible `S`), `finrank K_k(C) = |I|` | `Nat.card (K →ₐ k) ≤ |I|` by `card_algHom_le_finrank` | exhaustive | none |
| §3.2 as revised: relations of [EGNO] (8.63) against the pinned presentation | relators `s⁴`, `s² r⁻³`, `r ↦ R = S*T` | `(st)³ = s²` is `r³ = s²` | same presentation | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | PivotalSpherical §2.1 | yes, on main ("Scalar traces over a commutative ring") | yes | scalar reading of traces |
| §3.3 | PivotalSpherical §6.9 | yes, on main ("Nonvanishing in characteristic zero") | yes | `D ≠ 0`; also the pinned `TauCeti.globalDim_ne_zero` over general `k` |
| §3.3 | PivotalSpherical §10.1 | yes, on main ("The spherical-to-ribbon converse") | yes | twist of `TauCeti.balancedOfBraidedPivotal` is ribbon, any field |
| §3.2 | FuchsianOrbifolds Layer 2 | yes, on main (triangle-group presentation of the image of `PSL(2, ℤ)`) | yes | citation as on main; only the surrounding sentence changed |

- Source locators checked against the text, 9, all in EGNO: §8.13 standing hypothesis and Definitions 8.13.1–8.13.4 (EGNO lines 11119–11142), (8.49) and Proposition 8.13.11 (11207–11226), Proposition 8.14.2 (11279), Corollary 8.14.4 (11315), Corollary 8.14.5 (11338), Proposition 8.15.4 (11481), (8.63) (11559), Theorem 8.16.1 (11568), Theorem 8.20.7 (12131). Seeded-sample targets 1.1, 3.2 and 3.3 lie in changed passages and were checked; 0.1, 0.2, 1.2, 2.1–2.3 and 3.1 are untouched and unaffected. The README flags no locator as unverified.
- Library declarations opened at the pin, 7: `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`…/Pivotal/Character.lean`, general `k`, `CharZero`), `TauCeti.ModularGroup.slPresentation`, `slLift`, `slLift_S`, `slLift_R` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `TauCeti.ModularGroup.R` (`…/Modular/Generators.lean`); Mathlib `card_algHom_le_finrank`, `Matrix.ProjGenLinGroup`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, 0 errors, no `set_option`, no sorry'd data. Elaborated signatures of the 15 new declarations compared with §3.3: every theorem keeps `[IsAlgClosed k] [CharZero k]`, the fusion binders and `[Fintype (SimpleClasses C)]`; no binder lost. One-tactic probe (`rfl`, `simp`, unfold then `simp`) on all 15 theorems: none closes.
- Dependency check: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not raised).
- README at the merge base against the head: 4 layers, none removed or retitled; §3.2 keeps its statement and now names the pinned declarations; no change outside the pull request's two folders.
- Downstream use: `(S T)³ = τ- S²` and `S⁴ = D² I` over `k` (consumed by ModularCategoryCongruenceAndGalois §0.1 and Layer 4), 6 clauses: `k` → Lean binders; `C` spherical braided fusion → Lean binders, §3.3; `S` → `GeneralField.sMatrix`; `T` → `GeneralField.tMatrix`; `τ-` → `GeneralField.gaussMinus`; `det S ≠ 0` → hypothesis `h`.
- Downstream use: projective action `s↦[S]`, `t↦[T]` over `k`, 4 clauses: `PGL` of `k^I` → Mathlib `Matrix.ProjGenLinGroup`; generators → Mathlib `ModularGroup.S`, `ModularGroup.T`; lift → pinned `slLift`; relations → `st_cube`, `s_fourth`, `gauss_mul`.

Overlap check: read QuantumGroupModularData, PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (main), ModularCategoryCongruenceAndGalois (this pull request) and the revision of this roadmap in the open pull request that adds Layer 4; the general-field identities of §3.3 are owned here only, the dual-first-index/forward-twist adapter by ModularCategoryCongruenceAndGalois; nothing shared. BraidedFusionWittAndCores (open) was not read: its head is not among the checkouts given.

Source independence: changed passages only: 7 passages (§3.3 paragraphs 1–4, §3.2 as revised, two docstrings of the general-field block) compared with 1 source (EGNO), none shared beyond formulas; largest share EGNO, 16 of the 17 citing passages of the layers and contracts (the other is DGNO); contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]). Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about the hosted build of this head and about the tools used concern services outside the worktree and were not checked.
- Ownership against open pull requests other than those named in the overlap line was not checked.

## Source issues

- **Misprint** in EGNO at the display preceding Corollary 8.14.5, printed page 228: the source says the matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `X ⊗ Z`; affects a stated result.

## For the human reviewers

- **Scope / sources.** All but one of the README's source locators are to one textbook (EGNO 2015), read from an author's copy; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Authorship.** The README (lines 21–24) states that drafting was AI-assisted; the description names further tools.
