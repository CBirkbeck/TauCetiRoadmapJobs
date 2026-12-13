# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change refines three citations of EnhancedDerivedSheaves' layer E5:spectra-comparison to the two subsections this pull request gives that layer. Each refinement points at the right subsection, and that subsection states what is used: the `HR`-module comparison is in .1, and the concrete-to-abstract spectrum and tower comparisons for `ko` and 2-completion are in .2. There is no finding. Two small corrections and one format note concern untouched text, and none blocks. The two corrections are already made at the head of the other open revision of this README (#5314). Nothing is left for a human to decide.

## C01 — Untouched text: the inherited gap gap:finite-quadratic-arf asks GeometricTopology for an Arf invariant that the pinned Tau Ceti already proves

The README's *From GeometricTopology* (line 1340), §7.9 (lines 1153 and 1165), *Scope and ownership* (line 1296) and the docstring of `Suggested.lean` (line 30) all treat the finite 𝔽₂ Arf algebra as a contract that GeometricTopology "must provide". GeometricTopology on `main` has no section for it. As a result, §7.9 rests on a supplier that does not exist, while the library already has the object. At the pinned Tau Ceti `f98bd9c`, `TauCeti/LinearAlgebra/QuadraticForm/Arf/Basic.lean` and `Arf/Classification.lean` contain every clause of the contract:
- `QuadraticMap.arf`, with the symplectic-basis formula `QuadraticMap.arf_eq_sum_of_toMatrix_polarBilin_eq_J` for any basis;
- `QuadraticMap.Equivalent.arf_eq` and `QuadraticMap.arf_prod`;
- the zero-count identity `QuadraticMap.gaussSum_eq_neg_one_pow_val_arf_mul_two_pow`, where `gaussSum` is `Z(q) − O(q)`;
- the classification `arf_eq_zero_iff_equivalent_pi_binaryQuadraticForm_zero` and `arf_eq_one_iff_equivalent_binaryQuadraticForm_one_prod_pi` into the planes `xy` and `x²+xy+y²`;
- the Lagrangian criterion `arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`.

The fix is to cite these declarations under *From Mathlib and Tau Ceti*, cite them from §7.9 and the scope paragraph, and drop the gap. This adds nothing to GeometricTopology. #5314's head of this README makes exactly this change.

## C02 — Untouched text: the docstring of `Suggested.lean` and *From Mathlib and Tau Ceti* describe Mathlib `6b7abb3` and Tau Ceti `a91d3aa`, not the pins, and so list invertible coefficients with involution as missing

The repository pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. The docstring (lines 10–12) and README lines 1310 and 1312 name `6b7abb3` and `a91d3aa`. The docstring also counts "invertible coefficients with involution" among the missing carriers. Yet `TauCeti.ModuleWithInvolution` and `TauCeti.ModuleWithInvolution.IsInvertible` (`TauCeti/Algebra/Module/Involution.lean`) are §0.1's object at the pin: for commutative `R` with the identity involution, the second action is ordinary scalar multiplication, so `R → End_R(R)` is bijective. §0.1 does not name these declarations either.

The fix is to name the pinned commits, remove that item from the docstring's list, and add an *In Tau Ceti:* line after §0.1's statements. This changes no headline's statability, since Poincaré categories and GW and L spectra remain absent. #5314's head makes all three changes.

## N01 — Untouched text: README line 1334 sets EnhancedDerivedSheaves' proposed names in code font

`eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are written in code font on line 1334. EnhancedDerivedSheaves writes them in italics as proposed names, and neither its `Suggested.lean` nor the pinned libraries declare them. Italics, or "the proposed names of EnhancedDerivedSheaves", would tell a reader not to search for them.

## Previous findings

- The previous review of this roadmap folder (on the other revision, #5314, at `d8eca89`) had no finding. Its one small correction, that §0.1 does not name the pinned Tau Ceti declarations, is not repaired at this head. It lies in untouched text that this change does not affect, and it is carried by C02 above. #5314 makes that repair.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.1a *Needs* (changed) → EnhancedDerivedSheaves §E5:spectra-comparison.2 | sphere; `Hℤ` at p = 2 | .2 sends concrete sphere to `S=Σ^∞S⁰`, `Hℤ`'s 2-power cofibre tower to `(ℤ/2^r)`, unit `ℤ→ℤ₂`; .1 has neither | .2 is the right section |
| Line 1334 (changed) → §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)`, R commutative | `R=ℤ`, `M=N=ℤ/p`; zero ring; noncommutative R | `π₀=π₁=ℤ/p` both sides (`Tor₁^ℤ(ℤ/p,ℤ/p)=ℤ/p`); zero ring: both 0; noncommutative: line routes to GNQA §6.8a | Holds; hypotheses cover the use |
| Line 1336 (changed) → §E5:spectra-comparison.2 for `ko` | `ko` of G5.4 as concrete commutative spectral ring | .2: symmetric monoidal `DK(SpΣ,W_st) ≃ Sp`, unit to `S`; .1 compares only `HR`-modules | Holds |
| §5.1a statement (Needs line changed) | trivial `C₂` on `𝕊`, `ko`, `Hℤ` | `𝕊^{tC₂}`: `π₋₁=0`, `π₀=ℤ̂₂`, 2↦2 mod 4; `ko^{tC₂}` degrees −4,−2,0,4: `ℤ̂₂,0,ℤ̂₂,ℤ̂₂`; `(Hℤ)^{tC₂}`: `π₋₂=π₀=ℤ/2` | Checks agree with statement |
| §5.7 (affected: still cites the layer) | `A=𝕊`, trivial action | uses `Hπ₀A` (in .1) and `ko` (in .2); the layer holds both; iso for `n≤−1` | Layer citation correct; no change |
| Headline: `L^short_n ≅ L^gs_n` | `R=ℤ`, `n=0` | `L^short_0(ℤ)=ℤ` by signature, `⟨1⟩↦1`; `L^gq_0→L^gs_0`: E8 ↦ signature 8 = ×8 | Consistent with the summary |
| Headline: `K_{hC₂}→GW^s_cl→L^short` | `ℤ`, `π₀` | `ℤ→ℤ⟨1⟩⊕ℤ⟨−1⟩`, `1↦(1,1)`; cokernel via `(a,b)↦a−b` is `ℤ`; `π₋₁K_{hC₂}=0` | Holds |
| Headline: comparison ranges | `ℤ`, `d=1` | `L^gs_n→L^s_n` bijective `n≥0`; polarisation iso `n≥2`; degree 0: `H↦(1,1)`, `E8↦(8,0)`, det −8: injective, not onto | Outside the range; consistent |
| C01: Tau Ceti Arf | `xy`, `x²+xy+y²` on `𝔽₂²` | `Z−O=3−1=2=(−1)^0·2`; `1−3=−2=(−1)^1·2`; matches `gaussSum_eq_neg_one_pow_val_arf_mul_two_pow` | Pin supplies the contract |
| C02: `IsInvertible` at pin | `R(1)`, R commutative; zero module | second action `s·x`, `R→End_R(R)` bijective; zero module not invertible (`not_isInvertible_of_subsingleton`) | §0.1's object exists at pin |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head (this pull request's EnhancedDerivedSheaves change) | yes: `symmetricSpectra_equiv_spectra`, `symmetricSpectra_towerComparison` with 2-power tower and completion unit | lands with the subdivision it cites |
| §5.1a | GeometryOfNumbersAndQuadraticArithmetic §6.1a | yes, main and head | yes: `C2Spectrum`, norm and Tate constructions | unchanged item of the changed line |
| §5.1a | GeneralizedCohomology §G3.9 | yes, main | yes: integral localization and derived prime completion | unchanged item |
| §5.1a | GeneralizedCohomology §§G2, G5 | yes (Layers 2 and 5) | yes: spheres (G2.5), Thom spectra (G5.3), `ko`, `KO`, `τ_{≥0}KO≃ko`, Bott (G5.4) | unchanged item |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head | yes: `eilenbergMacLane`, `moduleSpectra_equiv_derived`, `moduleSpectra_equiv_derived_unit`, commutative R | |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: concrete-to-abstract comparison, symmetric monoidal | |
| §5.7 (affected) | EnhancedDerivedSheaves Layer E5:spectra-comparison | yes | yes: the layer contains .1 and .2 | unchanged |

- Change: 3 lines, each a section-id refinement. The README at the merge base and at this head have the same layers, headings and items. `Suggested.lean` is unchanged, and the folder equals `main`'s except for these lines.
- Cross-roadmap citations resolved: 7 rows above. EnhancedDerivedSheaves was read at this head (layer E5:spectra-comparison and the diff), GeometryOfNumbersAndQuadraticArithmetic's diff at this head was read (it changes only the same EnhancedDerivedSheaves ids, and no id this README cites), and GeneralizedCohomology G3.9 and G5.4 were read on `main`.
- Library declarations opened at the pin: the eight Arf declarations of C01 and `TauCeti.binaryQuadraticForm` (`Binary.lean`); `TauCeti.ModuleWithInvolution.IsInvertible`, `not_isInvertible_of_subsingleton`; `TauCeti.WittRing` (`[Field K] [Invertible (2 : K)]`). No Poincaré-category, GW or L-spectrum carrier was found at either pin, so no headline becomes statable.
- Source locators: none lies in the changed lines; none of the 15 sampled targets lies in a changed or affected passage; the README flags no locator as unverified.
- Automatic checks: all passed, with one gap inherited from `main` (C01). Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message. The file declares nothing, so there was nothing to compare with `#check @` and nothing to probe with one tactic.
- Files outside the pull request's own folders: none changed.
- Other open pull requests changing this README: #5314 changes other lines and keeps the layer-level citations at its lines 770, 1341 and 1343, and its conflict with this pull request is only in GeneralAlgebraicKTheoryPartII; #5417 merges cleanly. The description states that whichever merges second is rebased. No cited id is dropped, and none is defined only by another open revision.
- Pull request text: the EnhancedDerivedSheaves entry "E5:spectra-comparison → 2" and the rule that single-section citations name the section while the rest stay layer citations match lines 767, 1334 and 1336 and the untouched layer citation at line 844. The description's count of 87 changed READMEs matches the diff. The downstream-use check was not run, because this is a review of the change.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.1a, 6.8a, 6.10b and its changed lines at this head), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields (scope and ownership on `main`). The change adds no owned object. The shared objects are owned as follows: Poincaré foundations and GW/L spectra by GeometryOfNumbersAndQuadraticArithmetic §6.8a; the `HR`-module and concrete-spectrum comparisons by EnhancedDerivedSheaves E5:spectra-comparison.1/.2; both are consumed here. `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9) and cited by Part II. The 𝔽₂ Arf algebra belongs to Tau Ceti at the pin (C01).

Source independence: changed passages only. The three changed lines differ from `main` only in a section id, so 0 passages were compared with 0 sources. The largest share is paper-iii, 95 of the README's named source references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (Annals 2026): Ranicki's short-complex comparison, the classical GW fibre sequence and the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is Nikolaus–Scholze (2018). This rests on the README summary and its references.

## Not verifiable

- Nothing: the change touches no source locator, so no source text was needed.

## Source issues

- none

## For the human reviewers

- none
