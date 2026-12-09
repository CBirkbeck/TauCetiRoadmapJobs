# Review of WeylsLawForDirichletEigenvalues (pull request #3529 at 899f793)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason that the new pins bring: the Tau Ceti commit this head now pins declares the spaces `H¹_Γ(Ω)`, the min–max eigenvalues and boxes that `Suggested.lean` still copies or redefines, and it proves 1.1 and 1.2, which the roadmap still plans and claims to own (one finding, P2). The 33 changed lines themselves are correct: the renamed completeness lemma, the three moved files and the adapted definitions were checked at the pin, and the file elaborates. There are five small corrections (two of them carried from the previous review) and two format notes; the three points for the human reviewers stand.

## R01 (P2) — The pinned Tau Ceti now has the carriers this roadmap copies and proves 1.1–1.2, so Layer 1's first half and three definitions duplicate the library

A user who holds the library's eigenvalues cannot apply Weyl's law as stated here: every theorem of `Suggested.lean` is about this file's own copy of `mixedEigenvalue`, a different constant from `TauCeti.PDE.mixedEigenvalue`, and an implementer of 1.1–1.2 would re-prove what the library has. For a roadmap that is not on main, what the pinned Tau Ceti already states is cited, not planned.

At the pinned commit (`f98bd9c`; none of these files existed at the pin the previous review read):

- `TauCeti.w1pVanishingOnSubmodule` and `TauCeti.w1pVanishingOnSubmodule_frontier` (`Analysis/Sobolev/W1p/BoundaryPart.lean`) are `H¹_Γ(Ω)` and the identity `H¹_{frontier Ω}(Ω) = H¹₀(Ω)` that Convention 2 and the routes of 1.1, 1.4, 2.1 take from PDE §1.8 as a target.
- `TauCeti.PDE.mixedEigenvalue mu Ω Γ a b c k` (`Analysis/PDE/Spectrum/Mixed/MinMax.lean`) is Convention 3's infimum for general coefficients; `mixedEigenvalue_frontier` identifies it at `Γ = frontier Ω` with `TauCeti.PDE.dirichletEigenvalue` (`Analysis/PDE/Spectrum/MinMax.lean`), with no hypothesis.
- `exists_hilbertBasis_dirichletEigenvalue`, `isLeast_dirichletEigenvalue`, `monotone_dirichletEigenvalue`, `tendsto_dirichletEigenvalue_atTop`, `dirichletEigenvalue_pos` and `isDirichletEigenvalue_iff_exists_dirichletEigenvalue_eq` (same file), with `exists_isCoercive_laplacian_of_isBounded` and `energyFormH1_comm_of_isSymm_ae`, are 1.1 and the five clauses of 1.2 on nonempty bounded open sets with no boundary regularity. I wrote 1.1 and the first four clauses of 1.2 with `TauCeti.PDE.mixedEigenvalue volume Ω (frontier Ω) (fun _ ↦ 1) 0 0` in place of the copy; each closes in a few lines from these declarations and elaborates without error.
- `TauCeti.PDE.boxDomain a b` (`Analysis/PDE/Spectrum/Box.lean`) is `openBox a b` for `ι = Fin (n + 1)`.
- `TauCeti.isLeast_minMax_of_hilbertBasis` and `TauCeti.PDE.mixedEigenvalue_eq_of_hilbertBasis` are the min–max half of Convention 8 (b).

So the sentences "the definition is copied verbatim from PDE §1.8" (Convention 2), "copied verbatim from PDE §4.6" (Convention 3), and the Scope paragraph's "This roadmap owns … the identification of the PDE roadmap's Dirichlet min–max values with the Dirichlet eigenbasis on every bounded open set (1.1–1.2)" describe an ownership the pin has taken over.

The smallest change that fits: import `TauCeti.Analysis.PDE.Spectrum.Mixed.MinMax` and `TauCeti.Analysis.PDE.Spectrum.Box`; delete the two copied definitions and `openBox`; write `λ_k(Ω)` as `TauCeti.PDE.mixedEigenvalue volume Ω (frontier Ω) (fun _ ↦ 1) 0 0 k` (or `dirichletEigenvalue`) and `μ_k` with `Γ = ∅`, boxes as `boxDomain`; remove `exists_hilbertBasis_dirichlet` and `dirichlet_minMax_spectrum` from `Suggested.lean` and turn 1.1–1.2 into entries of "From Tau Ceti" with the names above (the two Checks of 1.2 can stay as Checks of Convention 3); cite `TauCeti.w1pVanishingOnSubmodule_frontier` where the routes use that identity; and say in Scope that 1.1–1.2 are in the library. The remaining twelve theorems keep their statements with the library's carriers.

## C01 — Routes of 2.1, 2.2, 1.4 and Convention 8 re-derive steps the pin now provides

Not a duplicated target (none of 2.1, 2.2, 1.4 is proved at the pin as stated), but an implementer following the routes would redo library work. `Analysis/PDE/Spectrum/Box.lean` has the sine products as weak eigenfunctions (`exists_value_ae_eq_boxSineMode_and_energyFormH1_eq`), their completeness and orthogonality in every dimension (`ae_eq_zero_of_forall_setIntegral_mul_boxSineMode_eq_zero`, `setIntegral_boxSineMode_mul_boxSineMode_eq_zero`), the exact spectrum (`isDirichletEigenvalue_laplacian_boxDomain_iff`) and multiplicities (`finrank_eigenspace_dirichletSolutionOperator_boxDomain`): 2.1's route reduces to listing these in order. `mixedEigenvalue_laplacian_eq_of_complete` (`Spectrum/Mixed/MinMax.lean`) gives `λ_k(Γ) = κ_k` from a complete orthogonal family of eigenfunctions with no Rellich property, which is what 2.2 needs after its cosine basis; `mixedEigenvalue_laplacian_intervalDomain_empty` (`Spectrum/Mixed/Interval.lean`) is 2.2 for `d = 1`. `dirichletEigenvalue_laplacian_le_of_domain_le` is the one-set case of 1.4 in eigenvalue form (the Example of Layer 1 derives it). Naming these in the routes and `*Needs:*` lines would be enough.

## C02 — One supplier entry points at a file that no longer holds the declaration

In "From Tau Ceti", `TauCeti.PDE.UniformlyEllipticOn.mul_norm_sq_le_energyFormH1_self_of_subset_ball` is given as in `Analysis/PDE/EnergyForm/Sobolev.lean`; at the pin it is in `Analysis/PDE/EnergyForm/Poincare.lean` (`energyFormH1_comm_of_isSymm_ae` is still in `Sobolev.lean`). The Dependencies line of Layer 1 names `Analysis/PDE/EnergyForm/Sobolev` only.

## C03 — The description and Convention 2 say "copied verbatim" of a definition this head edits

The description says `w1pVanishingOnSubmodule` and `mixedEigenvalue` are "copied verbatim from the PDE roadmap" and that the review "confirmed that the two copied definitions are byte-identical to the PDE roadmap on main". At this head the copy of `w1pVanishingOnSubmodule` differs from PDE's on main in the proof of `zero_mem'` (`from map_zero _` here, a `simpa` there); `mixedEigenvalue` is identical. The description also does not say that the head was adapted to new pins, nor that the library suppliers changed files (`SineCosineSeries`, `Uniqueness`, `Spectrum/Interval/Basic`). With R01 applied the copies go and the sentences should say that the carriers are Tau Ceti's; otherwise "same statement, proof term adapted to the pins" is the accurate wording.

## C04 — Bracketing from outside (2.3) is stated for boxes, while its route proves it for any pieces that carry a Neumann eigenbasis

Carried from the previous review, unchanged at this head. The route of 2.3 uses of each piece only that restrictions land in `H¹_∅` of the piece and that the piece has an orthonormal eigenbasis to which Convention 8 applies. It would be more useful to state 2.3 for finitely many pairwise disjoint open pieces each carrying such an eigenbasis, with boxes as the instance used, or to say in one sentence that the route gives this.

## C05 — "Countably many images" in the Summary and in the docstring of `IsEuclideanTile` is not what the definition says

Carried from the previous review, unchanged. The definition takes a sequence `g : ℕ → …` with `gᵢ(Ω)` pairwise disjoint for `i ≠ j`, which for nonempty `Ω` forces infinitely many distinct images: `IsEuclideanTile univ` is false (`g₀(Ω) = g₁(Ω) = ℝ^d`). For bounded `Ω`, the only case 3.3 uses, the readings agree. Write "a sequence of" in the Summary bullet and the docstring, or index by an arbitrary countable type.

## N01 — Two names of another repository are in code font

Carried: in "Prior formalization", `DirichletLaplacian.variationalEigenvalue` and `EuclideanLaplacian.neumannPolyaEigenvalueBenchmark` are names in facebookresearch/atlas-lean; a reader searching the pinned libraries finds nothing. Plain text, or the repository named beside each.

## N02 — The first Check of 1.2 uses simplicity of the interval eigenvalues without saying so

Carried: `isDirichletEigenvalue_laplacian_intervalDomain_iff` gives the set `{m²}`; `λ_k = (k + 1)²` also needs each to be simple (2.1 with `d = 1`).

## Previous findings

- none: the previous report (of `b2aff1e`) had no finding. Its two small corrections and two format notes are not addressed at this head and are written again as C04, C05, N01, N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conv. 2 `w1pVanishingOnSubmodule` (edited proof) | copy vs PDE on main; vs library | statement identical, `zero_mem'` proof differs in 2 lines; library has `TauCeti.w1pVanishingOnSubmodule` with `_frontier` for every open `Ω`, every `p` | duplicate of a pinned carrier | R01, C03 |
| Conv. 3 `mixedEigenvalue` (edited: `W1p.value`) | copy vs PDE on main; `Ω = ∅` in library | 0 differing lines; library `dirichletEigenvalue` on `∅`: `sInf ∅ = 0`, as Convention 3 says; `mixedEigenvalue_frontier` has no hypothesis | duplicate of a pinned carrier | R01 |
| 1.1 `exists_hilbertBasis_dirichlet` | restated with `TauCeti.PDE.mixedEigenvalue … (fun _ ↦ 1) 0 0` | closes by `mixedEigenvalue_frontier` + `exists_hilbertBasis_dirichletEigenvalue`; 0 errors | proved at the pin | R01 |
| 1.2 `dirichlet_minMax_spectrum` (edited: `W1p.value`) | same restatement, clauses 1–4; clause 5 read | `dirichletEigenvalue_pos`, `monotone_`, `tendsto_…_atTop`, `isDirichletEigenvalue_iff_…` close it, 0 errors; clause 5 is `isLeast_dirichletEigenvalue` | proved at the pin | R01 |
| Conv. 5 `openBox` | vs `TauCeti.PDE.boxDomain`, `ι = Fin (n + 1)` | both `{x | ∀ i, aᵢ < xᵢ < bᵢ}`; empty when some `bᵢ ≤ aᵢ` in both | same set | R01 |
| 2.2 completeness step (changed citation) | `a = 0`, `L = 1`, even extension to `(−1, 1]` | `∫₋₁¹ f̃ e^(−iπnx) = 2∫₀¹ f cos(πnx) = 0` for every `n ∈ ℤ`; lemma needs `IntegrableOn f (Ioc a b)`, concludes `f = 0` a.e. on `Ioc a b` | route correct with the renamed lemma | none |
| "From Tau Ceti" sine/Fourier bullet (rewritten) | both signatures read | sine: `IntegrableOn g (Ioc a b)`, integrals vanish for `k ≥ 1`; Fourier: `fourierCoeffOn hab f n = 0`, `n : ℤ`; both conclude a.e. zero on `Ioc a b` | bullet matches | none |

The rows for the untouched statements stand as in the previous review, of `b2aff1e`.

- Library declarations opened at the pin: the 2 renamed or moved names of the diff (`MeasureTheory.IntegrableOn.ae_eq_zero_of_forall_fourierCoeffOn_eq_zero` in `Analysis/Fourier/Uniqueness.lean`, `TauCeti.ae_eq_zero_of_forall_integral_mul_sin_eq_zero` in `Analysis/Fourier/SineCosineSeries.lean`), `isDirichletEigenvalue_laplacian_intervalDomain_iff` in `Analysis/PDE/Spectrum/Interval/Basic.lean`, and the 14 new library declarations named in R01 and C01; every other name and file of the two supplier lists was located again at the new pins, with one moved file (C02).
- Elaboration of `Suggested.lean` at this head: 14 `sorry` warnings, nothing else. Probe file with 1.1 and 1.2 on the library's carriers: no error.
- Signatures: the three declarations the diff touches were compared with the README; binders unchanged.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; no change outside the roadmap folder against the merge base with main.
- Cross-roadmap citations: PDE §§1.8, 4.4, 4.6 read again on main; `w1pVanishingOnSubmodule_frontier`, `mixedEigenvalue` and "Weyl's law is not a target" are there as cited.

Overlap check: read PDE (main and its open revisions), FirstDirichletEigenvalueAndFaberKrahn, SquaredRectanglesAndElectricalNetworks; `H¹_Γ(Ω)`, `mixedEigenvalue` and the mixed eigenbasis are PDE's and are now also in the pinned Tau Ceti (R01); counting functions, Weyl's law on Euclidean sets and Pólya's inequality are stated by no other roadmap; nothing shared with the other two.

Source independence: changed passages only; the 5 changed passages cite library declarations and no source text, so 0 passages were compared with sources; largest share Laugesen, 12 of 25 citations, as in the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Pólya's conjecture, which 3.3 proves for tiles, is the subject of Filonov–Levitin–Polterovich–Sher (2023, balls) and Freitas–Lagacé–Payette (2019); 3.1 is the bracketing case of the Weyl law that Frank (2022), after Rozenblum, treats under minimal assumptions. Rests on the README's references and the three texts read.

## Not verifiable

- Boulton–Levitin, *Trends and Tricks in Spectral Theory*, and Azarfar, *Weyl's asymptotic law*: not read from a legal place, as in the previous review; no changed passage cites either.
- The three public formalisations named under "Prior formalization" were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** Azarfar's notes are unpublished and are linked in the README's References (last entry) at a faculty page of a person other than their author; the text could not be read and 3.1's "every `d`" locator rests on it.
- **Licence.** The README (Scope and ownership, "Prior formalization") records that facebookresearch/atlas-lean carries a notice excluding use for developing machine-learning models and that lean-dojo/PDEAtlas proves the content of 1.1–1.2; `Suggested.lean` was not compared with either repository.
- **Not tested.** Boulton–Levitin (5 of 25 citations) could not be read from a legal place; its wording and locators were not compared. The source with the largest share, Laugesen, was read in full at every locator in the previous review.
