# Review of BraidedFusionAndModularData (pull request #4744 at 52642cd)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. The five findings of the previous review are repaired in the README, and every identity now stated was recomputed and holds, but `Suggested.lean` does not state the Verlinde formula or the Gauss-sum product, both of which elaborate at the pins; the theorem named for Verlinde is the fusion-character identity of 1.1, which holds without modularity. There are four small corrections and two format notes, and two points for the human reviewers (the source base and the dependency on an open revision of PivotalSpherical).

## R01 (P2) — `Suggested.lean` states neither the Verlinde formula of 2.2 nor `τ+ τ- = dim(C)` of 3.1, although both are statable at the pins; `verlinde_diagonalization` is the pre-modular identity of 1.1 with an unused modularity hypothesis.

The overview names the Verlinde formula and the Gauss-sum relations as headline results, so the acceptance test should hold them. What the file states under the name is `Σ_a N_ij^a S_al = S_il S_jl / d_l`. That is EGNO (8.49), the character identity 1.1 already asks for, and it is true for every spherical braided fusion category: for symmetric `Rep(C₂)` (`S` all ones, `det S = 0`) both sides equal 1 for all `i, j, l`. So the hypothesis `h` is not used, and no declaration tests the formula that needs modularity and the dual: for pointed `C₃` with `S_ab = ω^(2ab)`, `Y = Z = 1`, `W = 2`, the formula of 2.2 gives `(1/3) Σ_x ω^(6x) = 1 = N_11^2`, and with `S_XW` in place of `S_X,Wᘁ` it gives `(1/3) Σ_x ω^(8x) = 0`.

Both statements elaborate against the pinned libraries in the file's own context, `sorry` the only warning:

```lean
noncomputable def gaussPlus : ℂ := by
  classical
  exact ∑ i : SimpleClasses C, endAlgEquivOfSimple ℂ i.repr
    (End.of ((balancedOfBraidedPivotal C).twist.hom.app i.repr)) * simpleDim C i ^ 2
theorem gauss_mul [DecidableEq (SimpleClasses C)] (h : (sMatrix C).det ≠ 0) :
    gaussPlus C * gaussMinus C = endAlgEquivOfSimple ℂ (𝟙_ C) (End.of (globalDim C)) := by
  sorry
theorem verlinde [DecidableEq (SimpleClasses C)] (h : (sMatrix C).det ≠ 0)
    (y z w : SimpleClasses C) :
    (Module.finrank ℂ (w.repr ⟶ y.repr ⊗ z.repr) : ℂ) =
      (endAlgEquivOfSimple ℂ (𝟙_ C) (End.of (globalDim C)))⁻¹ *
        ∑ x : SimpleClasses C, sMatrix C x y * sMatrix C x z *
          (sMatrix C * dualMatrix C) x w / simpleDim C x := by
  sorry
```

Add the two statements (in this or an equivalent form). The existing diagonalization theorem may stay; drop its hypothesis `h`, or say in its docstring that it is the identity (8.49) of 1.1 and holds without modularity.

## C01 — The module docstring names one headline as not statable and is silent on two others that are absent.

It says only that the Deligne/centre equivalence lacks its carrier. The modularity of the centre (2.3) and the projective `SL₂(ℤ)` representation (3.2) are also absent. For 2.3 the pinned Tau Ceti has the pivotal and spherical structures on `Center C` (`CategoryTheory.Center.pivotalCategory`, `sphericalCategory`) but no finite-semisimplicity or finiteness of simple classes of the centre (a target of PivotalSpherical 11.3), so `sMatrix (Center C)` cannot be formed. For 3.2 the presentation of `SL₂(ℤ)` is a target of 3.2 itself. Name both in the docstring with what each lacks.

## C02 — Section 2.3 states the factorizability of the centre only for a spherical fusion category, while the source and the roadmap's own 1.2 give it for every fusion category.

"For a spherical fusion category, first prove its Drinfeld centre is factorizable ([EGNO] Proposition 8.6.3)" (line 130). EGNO Proposition 8.6.3 has no pivotal hypothesis and Corollary 8.20.13 is for any fusion category; the pivot-free criterion of 1.2 was written for exactly this use. Write "For a fusion category over an algebraically closed field of characteristic zero, prove that its centre is factorizable, hence has trivial transparent centre by 1.2; for a spherical one over `ℂ`, prove that the centre is modular".

## C03 — FuchsianOrbifolds is a supplier of 3.2 and appears neither in the supplier contracts nor in the description.

The `*Needs:*` line of 3.2 (line 161) consumes FuchsianOrbifolds Layer 2 for the presentation `⟨S, T | S², (ST)³⟩` of `PSL₂(ℤ)` (it is in that layer's Examples, from Poincaré's theorem). The section "Exact supplier contracts" has no entry for it, and the description's "Suppliers:" sentence omits it. Add "From FuchsianOrbifolds: Layer 2, the presentation of `PSL₂(ℤ)` obtained from the modular triangle" to the contracts, and the name to the description.

## C04 — The docstring of `s_fourth` calls the relation "normalized"; it is the unnormalized one.

The statement is `S⁴ = dim(C)² · 1` for the unnormalized matrix, as in 3.2. Write "The fourth-power relation for the unnormalized matrix".

## N01 — The module docstring of `Suggested.lean` ends with a sentence about where elaboration evidence is recorded, and the README's authorship paragraph speaks of "repairs"; both describe the history of the text rather than the mathematics. The supplier contracts still name two files (`Pivotal/FrobeniusPerron.lean`, `Pivotal/Nondegenerate.lean`) where declarations would let a reader check the claim.

## N02 — In 3.1, "record their behavior under inverse braiding" does not say what is to be proved; the statement is that reversing the braiding exchanges `τ+` and `τ-` (for pointed `C₃`, `1 + 2ω` and `1 + 2ω²`).

## Verified sound

Previous findings at this head: R01 repaired ("For modular `C` and simples `Y,Z,W`", "For modular `C`, define `τ±`", "For modular `C`, prove `(ST)^3`"; controls in the Checks). R02 repaired ("first prove its Drinfeld centre is factorizable ([EGNO] Proposition 8.6.3), using … TensorMoritaAndCentres §§3.1–3.2"). R03 repaired (FiniteTensorAndExactModuleCategories §§0.4–0.5 named; braided product, induced functor and Proposition 6.3.3 criterion are targets of 0.2 and 1.2). R04 repaired ("This is a definite target, not a conditional library assumption"). R05 partly: the file exists and elaborates; the Verlinde formula and Gauss product are missing (R01 above). C01–C04 repaired; N01 partly; N02 done.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `S_ij`, `T = θ⁻¹`, library twist | pointed `C₃`, `q(a) = ω^(a²)`; pinned `BalancedCategory.twist_tensor` | `θ_(a+b) = θ_a θ_b ω^(2ab)`, `S_ab = ω^(2ab)`; pin: `θ_(X⊗Y) = (θ⊗θ) ≫ β ≫ β`, EGNO's sign | agrees | none |
| 0.1 centralizers (Def. 8.20.1) | `Rep(C₂)`; semion; `C₃`; `D = Vec ⊂ Rep(C₂)` | `C' = C`; `C' = Vec`; `ω^(2ab) = 1 ∀b ⇒ a = 0`; `D'' = C ⊋ D`, only `⊆` claimed | agrees | none |
| 0.2 functor `C ⊠ C^rev → Z(C)` (§8.6, (8.18)) | `Rep(C₂)`; semion | images meet in `C' = C`, not full, FPdim 4 = 4; 4 simples to 4 simples, equivalence | agrees | none |
| 1.1 characters `S_ij/d_j`, (8.49) | `C₃`; `Rep(C₂)` | `h_1(a) = ω^(2a)` multiplicative; `N_11^2 S_21 = ω = S_11²`; `Rep(C₂)`: 1 = 1 | true, pre-modular | R01 |
| 1.2 `C' = Vec` ⇔ factorizable ⇔ `det S ≠ 0` (Thm 8.20.7, Prop. 8.20.12, DGNO 3.7) | `Vec`; `Rep(C₂)`; semion; `C₃` | `det` 1; 0 with `σ` transparent; −2; `det² = −27` | both directions agree | none |
| 2.1 `S² = dim(C) E` (Prop. 8.14.2) | `C₃`; `Z(Vec(C₂))` | `Σ_b ω^(2b(a+d)) = 3δ_(a,−d)`; `4I` | agrees | none |
| 2.2 Verlinde (Cor. 8.14.4) | `C₃`, `N_11^2`; without dual; `Rep(C₂)` | `(1/3)Σω^(6x) = 1` ✓; `(1/3)Σω^(8x) = 0` ✗; `(1/2)·2 = 1 ≠ N_σσ^σ = 0` | true as stated; not in Lean | R01 |
| 2.2 eigenvector orientation (Cor. 8.14.5) | semion, `X = Y = σ` | `N_σ(1,−1)ᵀ = −(1,−1)ᵀ`, `S_σσ/d_σ = −1` | agrees | none |
| 2.3 centre modular, `dim = dim(C)²` (Prop. 8.6.3, Cor. 8.20.13–14) | `Vec(C₂)` | 4 simples, `dim 4 = 2²`, `S² = 4I` | true; narrower than source | C02 |
| 3.1 `τ+ τ- = dim(C)` (Prop. 8.15.4) | `C₃`; `Rep(C₂)`; sVec | `(1+2ω)(1+2ω²) = 3` ✓; `4 ≠ 2`; `τ± = 0` | true if modular; not in Lean | R01 |
| 3.2 `(ST)³ = τ- S²`, `S⁴ = dim² I` (Thm 8.16.1) | `C₃` with `T = θ⁻¹`; with `T = θ` | `(ST)³ = 3(1+2ω²)E = τ- S²` ✓; `T = θ` gives `3τ+ I = τ+ S² E` ✗; `S⁴ = 9I` | agrees; convention pinned | none |
| 3.2 presentation (8.63) | `s, t` in `SL₂(ℤ)`; `C₃` | `s² = −I = (st)³`, `s⁴ = I`; `[S²] = [E] ≠ 1` in `PGL₃` | agrees | C03 |
| Lean `sMatrix_sq`, `st_cube`, `s_fourth`, `sMatrix_det_ne_zero_iff` | `Vec`; `C₃`; `Rep(C₂)` | `1 = 1·1`; values above; iff: `det = 0` and `σ` transparent | agree with README | C04 |
| Checks (seven bullets) | each recomputed | `Rep(C₂)`: `τ+τ- = 4`, `dim 2`; sVec `1 − 1 = 0`; `C₃` `3E`; semion `τ- = 1 − i` | all true | none |

- Source locators checked against the text: 20 (EGNO Prop. 6.3.3, Thm 7.16.6, Thm 7.21.12, Def. 8.6.2, Prop. 8.6.3, (8.49), Prop. 8.13.11, Prop. 8.14.2, Cor. 8.14.4, Cor. 8.14.5, Def. 8.15.1, Prop. 8.15.4, (8.63), Thm 8.16.1, Def. 8.20.1 and the paragraph after it, Thm 8.20.7, Prop. 8.20.12, Cor. 8.20.13, Cor. 8.20.14; DGNO Prop. 3.7 with its ground field).
- Library declarations opened at the pin: `TauCeti.balancedOfBraidedPivotal`, `TauCeti.BalancedCategory.twist_tensor`, `TauCeti.endAlgEquivOfSimple_globalDim`, `TauCeti.globalDim_ne_zero`, `TauCeti.leftDim_ne_zero_of_simple`, `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.frobeniusPerronDim_tensorObj`, `TauCeti.frobeniusPerronGlobalDim`, `CategoryTheory.Center.pivotalCategory` and `sphericalCategory`, Mathlib `Matrix.ProjGenLinGroup`; no Deligne product and no presentation of `SL₂(ℤ)` in either library.
- Cross-roadmap citations resolved: 9 (FiniteTensorAndExactModuleCategories §0.4, §0.5; PivotalSpherical §6.4, §11.1, §§11.3–11.5 on main, §11.6 at its open revision; TensorMoritaAndCentres §3.1, §3.2; FuchsianOrbifolds Layer 2; PresentationsOfMonoidalCategories on main).
- Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning. Elaborated signatures compared with the README for all 11 declarations: the definitions keep only the binders their bodies use, the five theorems keep the full spherical braided fusion context; nothing changed.
- One-tactic probe: `simp` with the definitions unfolded closes none of the five theorems. The scratch statements of R01 elaborate with `sorry` only.
- Downstream use: Verlinde formula for modular `C`, 6 clauses: spherical braided fusion over `ℂ` → pinned classes; `S` → 1.1, `sMatrix`; modular → 1.2, `det ≠ 0`; `N_YZ^W` → pinned Hom ranks; `S_X,Wᘁ` → `sMatrix * dualMatrix`; `dim(C)` → pinned `globalDim`; Lean statement absent (R01).
- Downstream use: `C' ≃ Vec` iff `C ⊠ C^rev → Z(C)` is an equivalence iff `S` invertible (cited by TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard), 6 clauses: `C'` → 0.1; braided product and functor → 0.2 targets on FiniteTensorAndExactModuleCategories §0.4; full faithfulness → 1.2; FPdim of product → that roadmap's §0.5; FPdim of centre → PivotalSpherical §11.6 (open revision); equivalence criterion → 1.2 target (EGNO 6.3.3); `S` clause → `sMatrix_det_ne_zero_iff`.

Overlap check: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revision), HopfBraidingAndDoubles, OcneanuRigidity, PresentationsOfMonoidalCategories, and FiniteTensorAndExactModuleCategories; FPdim of the centre is owned by PivotalSpherical §11.6 (fusion) and TensorMoritaAndCentres §3.1 (finite tensor), the Deligne product and its FPdim by FiniteTensorAndExactModuleCategories §§0.4–0.5, centre transport by TensorMoritaAndCentres §3.2, factorizability of Hopf doubles by HopfBraidingAndDoubles §3.2; centralizers, the transparent centre, the braided product refinement, `S`/`T` identities and Gauss sums are owned only here, and the others cite this roadmap for them.

Source independence: 20 passages compared with 2 sources, none shared; largest share EGNO, 17 of 18 locators; contents compared with EGNO Chapter 8: independent (Layers 0–1 take §8.20 and §8.6 before §8.13; Layer 2 joins §8.14 with the end of §8.20; only Layer 3 follows §§8.15–8.16, forced by 3.2 needing 3.1).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- The index placement of the fusion matrix in EGNO Corollary 8.14.5 (which the previous review reported as a misprint) could be read only from a text extraction; the page could not be rendered. The README's own orientation in 2.2 was computed independently and is correct.
- Open pull requests other than those named in the overlap line were searched by object (Müger, transparent, factorizable, Verlinde, Gauss sum, the `SL₂(ℤ)` presentation, EGNO 6.3.3), not read in full.

## Source issues

- **Misprint** in EGNO at the proof of Proposition 8.6.3, printed page 209: the source says the braided equivalence of centres holds by "Theorem 8.5.3"; it should be Proposition 8.5.3; affects nothing.

## For the human reviewers

- **Scope / sources.** 17 of the README's 18 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 97) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–24) and the description state that drafting and repairs were AI-assisted and claim no independent expert review.
