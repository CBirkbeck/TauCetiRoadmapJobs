# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change refines three citations of EnhancedDerivedSheaves' layer E5:spectra-comparison to the two sections this pull request gives that layer; each was read against the section it now names, and each names the right one (.1 for the `HR`-module comparison, .2 for the concrete spectra, `ko` and the 2-completion tower). The folder is unchanged since the head the previous review read, and there is no finding. Two small corrections and one format note concern untouched text and do not block; nothing is left for a human to decide.

## C01 — Untouched text: the inherited gap gap:finite-quadratic-arf asks GeometricTopology for an Arf invariant that the pinned Tau Ceti already proves

*From GeometricTopology* (line 1340), §7.9 (lines 1153 and 1165), *Scope and ownership* (line 1296) and the docstring of `Suggested.lean` (line 30) treat the Arf algebra of quadratic forms on finite-dimensional `𝔽₂`-spaces as something GeometricTopology "must provide". GeometricTopology on `main` has Arf invariants of knots (§§4.5.3 and 4.7) and no section for the finite algebra, so §7.9 rests on a supplier section that does not exist while the library has the object. At the pinned Tau Ceti `f98bd9c`, `TauCeti/LinearAlgebra/QuadraticForm/Arf/Basic.lean` and `Arf/Classification.lean` hold every clause of the contract:
- `QuadraticMap.arf`, with the symplectic-basis formula `QuadraticMap.arf_eq_sum_of_toMatrix_polarBilin_eq_J`;
- `QuadraticMap.Equivalent.arf_eq` and `QuadraticMap.arf_prod`;
- the zero-count identity `QuadraticMap.gaussSum_eq_neg_one_pow_val_arf_mul_two_pow`;
- the classification `arf_eq_zero_iff_equivalent_pi_binaryQuadraticForm_zero` and `arf_eq_one_iff_equivalent_binaryQuadraticForm_one_prod_pi`;
- the Lagrangian criterion `arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`.

The repair is to cite these declarations under *From Mathlib and Tau Ceti*, from §7.9 and from the scope paragraph, and to drop the gap; nothing is added to GeometricTopology. The other open revision of this README (#5314) makes exactly this change at its head.

## C02 — Untouched text: the docstring of `Suggested.lean` and *From Mathlib and Tau Ceti* name Mathlib `6b7abb3` and Tau Ceti `a91d3aa`, not the pins, and list invertible coefficients with involution as missing

The repository pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`; the docstring (lines 10–12) and README lines 1310 and 1312 name `6b7abb3` and `a91d3aa`. The docstring also counts invertible coefficients with involution among the missing carriers, but `TauCeti.ModuleWithInvolution` and `TauCeti.ModuleWithInvolution.IsInvertible` (`TauCeti/Algebra/Module/Involution.lean`) are §0.1's object at the pin, and §0.1 does not name them.

The repair is to name the pinned commits, remove that item from the docstring's list, and add an *In Tau Ceti:* line after §0.1's statement. No headline becomes statable by it: Poincaré categories and the GW and L spectra are still absent. #5314's head makes all three changes.

## N01 — Untouched text: README line 1334 sets EnhancedDerivedSheaves' proposed names in code font

`eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are in code font on line 1334. EnhancedDerivedSheaves writes them in italics as proposed names, and neither its `Suggested.lean` nor the pinned libraries declare them. Italics, or "the proposed names of EnhancedDerivedSheaves", would tell a reader not to search for them.

## Previous findings

- The previous review (at `233ef48`) had no finding. Its two small corrections and its format note are on untouched text, are not repaired at this head (the folder is identical to that head's), and are carried as C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.1a *Needs* (changed) → EnhancedDerivedSheaves §E5:spectra-comparison.2 | sphere; `Hℤ` at p = 2 | .2: concrete sphere ↦ `S=Σ^∞S⁰`; 2-power cofibre tower of `Hℤ` ↦ `(ℤ/2^r)`, unit `ℤ→ℤ₂`. .1 has neither | .2 is the right section |
| Line 1334 (changed) → §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)`, R commutative | `R=ℤ`, `M=N=ℤ/p`; zero ring; noncommutative R | `π₀=π₁=ℤ/p` both sides (`Tor₁^ℤ(ℤ/p,ℤ/p)=ℤ/p`); zero ring: both 0; noncommutative: the line routes to GNQA §6.8a | holds; hypotheses cover the use |
| Line 1336 (changed) → §E5:spectra-comparison.2 for `ko` | `ko` of G5.4, a concrete commutative ring spectrum | .2: symmetric monoidal `DK(SpΣ,W_st) ≃ Sp`, unit to `S`; .1 compares only `HR`-modules | holds |
| §5.1a statement (its Needs line changed) | trivial `C₂` on `𝕊`, `ko`, `Hℤ` | `𝕊^{tC₂}`: `π₋₁=0`, `π₀=ℤ̂₂`, 2 ↦ 2 mod 4; `ko^{tC₂}=ℤ̂₂[u^{±1}]`, `|u|=4`: degrees −4,−2,0,4 give `ℤ̂₂,0,ℤ̂₂,ℤ̂₂`; `π₀(Hℤ)^{tC₂}=ℤ/2` | Checks agree with the statement |
| §5.7 (affected: still cites the layer) | `A=𝕊`, trivial action | uses `Hπ₀A` (.1) and `ko` (.2); the layer holds both | layer citation correct; no change |
| Headline: `K_{hC₂}→GW^s_cl→L^short` | `ℤ`, `π₀` | `ℤ→ℤ⟨1⟩⊕ℤ⟨−1⟩`, `1↦(1,1)`; cokernel by `(a,b)↦a−b` is `ℤ = W(ℤ)` | holds |
| Headline: `L^short_n ≅ L^gs_n` | `R=ℤ`, `n=0` | `L^short_0(ℤ)=ℤ` by signature; `L^gq_0→L^gs_0`: E8 ↦ 8 | consistent |
| C01: Tau Ceti Arf | `xy`, `x²+xy+y²` on `𝔽₂²` | zeros − ones: `3−1=2=(−1)^0·2`; `1−3=−2=(−1)^1·2`; matches the zero-count identity | the pin supplies the contract |
| C02: `IsInvertible` at the pin | `R(1)`, R commutative; zero module | `R→End_R(R)` bijective; zero module not invertible (`not_isInvertible_of_subsingleton`) | §0.1's object exists at the pin |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (this pull request's own EnhancedDerivedSheaves change) | yes: the concrete-to-abstract equivalence and the tower comparison with the 2-power tower and completion unit | lands with the subdivision it cites |
| §5.1a | GeometryOfNumbersAndQuadraticArithmetic §6.1a | yes, `main` and head | yes: coherent `C₂`-actions, Tate construction | unchanged item of the changed line |
| §5.1a | GeneralizedCohomology §G3.9 | yes, `main` | yes: integral localization and derived prime completion | unchanged item |
| §5.1a | GeneralizedCohomology §§G2, G5 | yes | yes: spheres (G2.5), Thom spectra (G5.3), `ko`, `KO`, Bott (G5.4) | unchanged item |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head | yes: the Eilenberg–Mac Lane ring, the module equivalence and its unit comparison, R commutative | |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: symmetric monoidal concrete-to-abstract comparison | |
| §5.7 (affected) | EnhancedDerivedSheaves Layer E5:spectra-comparison | yes | yes: the layer contains .1 and .2 | unchanged |

- Change: 3 lines, each a section-id refinement. Merge base and head have the same 9 layers, headings and items; `Suggested.lean` is unchanged. This folder, EnhancedDerivedSheaves and GeometryOfNumbersAndQuadraticArithmetic are identical at `233ef48` and at this head.
- Cross-roadmap citations resolved: 7 rows above; EnhancedDerivedSheaves' layer read in full at this head; GeneralizedCohomology G2.5, G3.9, G5.3, G5.4 and GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.8a located on `main`.
- Library declarations opened at the pin: 7 Arf declarations (`Arf/Basic.lean`, `Arf/Classification.lean`), `ModuleWithInvolution`, `IsInvertible`, `not_isInvertible_of_subsingleton` (`Algebra/Module/Involution.lean`).
- Source locators: none lies in the changed lines; none of the 15 sampled targets lies in a changed or affected passage except §5.1a, whose statement and locators are unchanged; the README flags no locator as unverified.
- Automatic checks: all passed; one gap inherited from `main` (C01). Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message; it declares nothing, so there was nothing for `#check @` or the one-tactic probe.
- Files outside the pull request's own folders: none changed (87 files, all READMEs of the folders listed as its own).
- Other open pull requests changing this README: #5314 changes other lines and leaves the three lines changed here as on `main`; its conflict with this pull request is in GeneralAlgebraicKTheoryPartII only; #5417 merges cleanly. The description lists this folder among the shared ones with the rebase rule. No cited id is dropped, and none is defined only by another open revision.
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and the rule that single-section citations name the section while the rest stay layer citations match lines 767, 1334, 1336 and the untouched layer citation at line 844. The downstream-use check is not run in a review of the change.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.1a, 6.8a and its changed lines at this head), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields; the change adds no owned object. Poincaré foundations and GW/L spectra: GeometryOfNumbersAndQuadraticArithmetic §6.8a; the `HR`-module and concrete-spectrum comparisons: EnhancedDerivedSheaves E5:spectra-comparison.1/.2; both consumed here. The finite `𝔽₂` Arf algebra is Tau Ceti's at the pin (C01).

Source independence: changed passages only; the three changed lines differ from `main` in a section id alone, so 0 passages compared with 0 sources; largest share paper-iii, 95 of the README's named source references; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is cited from Nikolaus–Scholze. Rests on the README summary and references.

## Not verifiable

- Nothing: the change touches no source locator, so no source text was needed.

## Source issues

- none

## For the human reviewers

- none
