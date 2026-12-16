# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `1fc077c`: all of them lie in the generated `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which are identical to `main`'s. `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to this folder is still the three section-id refinements of the EnhancedDerivedSheaves citations, re-read against that roadmap's sections at this head (its README changed since the previous review; the two cited sections state the same results). There is no finding. Two small corrections and one format note on untouched text are carried and do not block; nothing is left for a human to decide.

## C01 — Untouched text: the inherited gap gap:finite-quadratic-arf asks GeometricTopology for an Arf invariant that the pinned Tau Ceti already proves

*From GeometricTopology* (line 1340), §7.9 (lines 1153 and 1165), *Scope and ownership* (line 1296) and the docstring of `Suggested.lean` (line 30) treat the Arf algebra of quadratic forms on finite-dimensional `𝔽₂`-spaces as something GeometricTopology "must provide". GeometricTopology on `main` has no section for the finite algebra, so §7.9 rests on a supplier section that does not exist while the library has the object. At the pinned Tau Ceti `f98bd9c`, `TauCeti/LinearAlgebra/QuadraticForm/Arf/Basic.lean` and `Arf/Classification.lean` hold the clauses of the contract: `QuadraticMap.arf`, `QuadraticMap.arf_prod`, the zero-count identity `QuadraticMap.gaussSum_eq_neg_one_pow_val_arf_mul_two_pow`, and the Lagrangian criterion `arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`, with the classification theorems beside them.

The repair is to cite these declarations under *From Mathlib and Tau Ceti*, from §7.9 and from the scope paragraph, and to drop the gap; nothing is added to GeometricTopology. The other open revision of this README (#5314) makes this change.

## C02 — Untouched text: the docstring of `Suggested.lean` and *From Mathlib and Tau Ceti* name Mathlib `6b7abb3` and Tau Ceti `a91d3aa`, not the pins, and list invertible coefficients with involution as missing

The repository pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`; the docstring (lines 10–12) and README lines 1310 and 1312 name `6b7abb3` and `a91d3aa`. The docstring also counts invertible coefficients with involution among the missing carriers, but `TauCeti.ModuleWithInvolution` and `TauCeti.ModuleWithInvolution.IsInvertible` (`TauCeti/Algebra/Module/Involution.lean`) are §0.1's object at the pin, and §0.1 does not name them.

The repair is to name the pinned commits, remove that item from the docstring's list, and add an *In Tau Ceti:* line after §0.1's statement. No headline becomes statable by it: Poincaré categories and the GW and L spectra are still absent.

## N01 — Untouched text: README line 1334 sets EnhancedDerivedSheaves' proposed names in code font

`eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are in code font on line 1334. EnhancedDerivedSheaves writes them in italics as proposed names, and neither its `Suggested.lean` nor the pinned libraries declare them. Italics, or "the proposed names of EnhancedDerivedSheaves", would tell a reader not to search for them.

## Previous findings

- The previous review (at `1fc077c`) had no finding. Its two small corrections and its format note are on untouched text, are not repaired at this head (`README.md` and `Suggested.lean` are identical to that head's), and are carried as C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.1a *Needs* → EnhancedDerivedSheaves §E5:spectra-comparison.2 (supplier README changed since `1fc077c`) | sphere; `Hℤ` at p = 2 | .2 still sends the concrete sphere to `S=Σ^∞S⁰` and the 2-power cofibre tower to the abstract one with the completion unit; only its *Needs* gained E4.1 | still the right section |
| Line 1334 → §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)`, R commutative | `R=ℤ`, `M=N=ℤ/p`; zero ring | `π₀=π₁=ℤ/p` on both sides (`Tor₁^ℤ(ℤ/p,ℤ/p)=ℤ/p`); zero ring: both sides 0; statement unchanged, *Needs* gained four items | holds |
| §0.4 transport, as the changed status text describes it (pairings on finite projectives, coefficient `M`) | `R` commutative, `M=R(1)`, `P=Rⁿ`; `P=ℤ/2` over ℤ; zero module | `Hom_R(Rⁿ,R)=Rⁿ`, evaluation `P→P**` bijective; `P=ℤ/2`: `P*=0`, evaluation not injective, so "finite projective" is needed; zero module: both 0 | consistent with §0.4 |
| §0.3 Tate inputs named in the changed status text | `C₂` on ℤ trivial and by sign; trivial on `𝔽₂` | trivial ℤ: odd `ℤ[2]=0`, even `ℤ/2`; sign ℤ: even `ℤ[2]=0`, odd `ℤ/2`; `𝔽₂`: odd `𝔽₂[2]=𝔽₂` | parities as stated |

The rows for the untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: the concrete-to-abstract equivalence and the tower comparison with the completion unit | re-read; statement unchanged since `1fc077c` |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head | yes: the Eilenberg–Mac Lane ring, the module equivalence and its unit comparison, R commutative | re-read; only its *Needs* line grew |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: symmetric monoidal comparison of concrete and abstract spectra, for `ko` | |
| `STATUS.md` (generated, changed) | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes, `main` and head | yes: perfect-derived Poincaré categories and GW and L spectra | that README is unchanged since `1fc077c` |

- Change since `1fc077c`: 42 lines, all in `STATUS.md` and `PROGRESS.md`, both generated and identical to `main`'s copies; the folder differs from `main` only in the three README lines of the section-id refinement. Same 9 layers, headings and items as the merge base.
- Supplier folders since `1fc077c`: EnhancedDerivedSheaves' README gained §E5:abstract.6 and items of two *Needs* lines in the cited layer; GeometryOfNumbersAndQuadraticArithmetic, GeneralizedCohomology, GeometricTopology, StablePeriodicCurved and QuadraticFormInvariants changed only in generated status files.
- Library declarations opened at the pin `f98bd9c`: `QuadraticMap.arf`, `arf_prod`, `gaussSum_eq_neg_one_pow_val_arf_mul_two_pow`, `arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq` (`Arf/Basic.lean`, `Arf/Classification.lean`); `ModuleWithInvolution`, `IsInvertible` (`Algebra/Module/Involution.lean`); `TauCeti.IsCoherentRing`, `Rep.FiniteCyclicGroup.tateCohomologyTrivialLinearEquivOdd`.
- Source locators: none lies in the changed lines; none of the 15 sampled targets lies in a changed passage; the README flags no locator as unverified.
- Automatic checks: all passed; one gap inherited from `main` (C01); a bare `import Mathlib` noted, no remark. Dependency check: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message; it declares nothing, so there was nothing for `#check @` or the one-tactic probe.
- Files outside the pull request's own folders: none in the diff against the merge base; the `.github` and `Completed/` files changed since `1fc077c` came with the merge of `main`.
- Other open pull requests changing this README: #5314 (conflict in GeneralAlgebraicKTheoryPartII only) and #5417 (merges cleanly); the description lists this folder as also changed by both. No cited id is dropped, and none is defined only by another open revision.
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and the rule that single-section citations name the section while the rest stay layer citations match lines 767, 1334, 1336 and the layer citation at line 844; the description's new sentences on EnhancedDerivedSheaves' Dependencies and docstring concern that folder.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.1a, 6.8a), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields; the change adds no owned object. Poincaré foundations and GW/L spectra: GeometryOfNumbersAndQuadraticArithmetic §6.8a; the `HR`-module and concrete-spectrum comparisons: EnhancedDerivedSheaves E5:spectra-comparison.1/.2; both consumed here. The finite `𝔽₂` Arf algebra is Tau Ceti's at the pin (C01).

Source independence: changed passages only; the changed lines are generated status text with no source locator, so 0 passages compared with 0 sources; largest share paper-iii, 95 of the README's named source references; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is cited from Nikolaus–Scholze. Rests on the README summary and references.

## Not verifiable

- The declarations the changed `STATUS.md` and `PROGRESS.md` link for §0.4 (coefficient dual, transport of pairings) are of a Tau Ceti commit later than the pin, which has no such files; they are generated text, identical to `main`, and were not checked against a library.

## Source issues

- none

## For the human reviewers

- none
