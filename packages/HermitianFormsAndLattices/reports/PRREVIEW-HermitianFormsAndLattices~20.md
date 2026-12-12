# Review of HermitianFormsAndLattices (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `f0da4ff`. The three changes are correct: the citations of GeometryOfNumbersAndQuadraticArithmetic follow its sections to their new numbers §§2.12.1–2.12.4, which state what is cited; the lattice predicate is named `Submodule.IsFullLattice`, which is the pinned Mathlib's name for a finitely generated spanning submodule; and the entries for EndoscopicTransferAndUnitaryTraceComparisonPartII, PELModuliPartII and SelmerIwasawaCohomologyPartII describe those roadmaps as they now read. No finding and no small correction; two format notes, not blocking. The human reviewers' decision on published theorems still applies to 3.4 and 5.3; nothing else is left for a human.

## N01 — 6.5 says only the case `k + 2 ≤ n` is also had as an identity of measures; the anisotropic case `k = n − 1` is had in that form too

Carried from the previous review; the passage is unchanged. In "*The form of the formal proof*" of 6.5 the clause "the case `k + 2 ≤ n` also as an identity of measures" reads as if the anisotropic case were not; [FormalProof]'s `swMeas_lt` has the measure identity for `k < n` with `k + 2 ≤ n` or `V` anisotropic, in one statement. "both also as identities of measures" would say so; the sentence is true as it stands.

## N02 — The list of supplier sections in the scope paragraph is out of order after the renumbering

In "Consumed, not restated" (line 4331) the list now reads "2.9.3, 2.9.3a and 2.12.1–2.12.2, 2.12.3, 2.12.4, 2.9.6": an "and" in the middle and §2.9.6 after §2.12.4. "2.9.2, 2.9.3, 2.9.3a, 2.9.6, 2.12.1–2.12.4, 2a.1–2a.5" would read in order. Every id in it exists.

## Questions for the author

- 6.5, "for `k = n − 1` when `V` is anisotropic, with `Φ_∞` a Schwartz function" (carried, passage unchanged): where does the formal proof state this case for Schwartz functions, and without hypotheses? The measure identity found at the previous review (`swMeas_lt`, `swMeas_edge_aniso`) is stated under two named statements (`OneVecBinary`, `OneVecBinaryMass`), and I did not find where they are supplied.
- Does the description say that the sections this pull request adds to GeometryOfNumbersAndQuadraticArithmetic for this roadmap stand at the end of its Layer 2 as §§2.12.1–2.12.4, that this roadmap gains PotentialAutomorphyDworkMotivesPartII §0.7 as a supplier (1.5), that 5.3's target is the bound for the congruence levels of a unimodular lattice, and that 3.4 states the coherence criterion in dimension one? The copy of the description I was given is cut short before any paragraph on this roadmap, so I could not check; the part I read says nothing this head contradicts.

## Previous findings

- N01 — not repaired: 6.5 still reads "the case `k + 2 ≤ n` also as an identity of measures"; written again as N01 above (a format note; the sentence is true).
- The previous report had no finding (R) and no small correction; its two questions are carried above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GeometryOfNumbersAndQuadraticArithmetic §2.12.1 | yes, at this head (last group of its Layer 2) | yes: `ℍ^r ⊥ V_an`, `r` and `V_an` unique, for `F/F₀` as in its 2.9.2 (any field with a nontrivial involution) | route there uses `μ + μ̄ = −h(y, y)`, as 1.2 says |
| 1.3 | GeometryOfNumbersAndQuadraticArithmetic §2.12.2 | yes | yes: Jacobson's theorem, `F₀` of characteristic `≠ 2`, `q_h ≅ ⟨1, −d⟩ ⊗ ⟨a_i⟩`, isotropy | same Jacobson locator (§2, Theorem and (7), p. 267) |
| 2.1 | GeometryOfNumbersAndQuadraticArithmetic §2.12.3 | yes | yes: characteristic zero, every residue characteristic; (a) dimension and determinant class, (b) both classes in every `n ≥ 1`, (c) isotropy in dimension `≥ 3` | 2.1 claims it only "for `F` of characteristic zero" |
| 2.1 | ClassFieldTheory §6.1 | yes, on main (Layer 6, "Mathematical interface") | yes: for a nonarchimedean local field `K` and finite Galois `L/K`, `localArtinEquiv : Kˣ / N_{L/K}(Lˣ) ≃ Gal(L/K)^ab`; for `E/F` separable quadratic this gives `[F^× : N(E^×)] = 2` | the route of 2.1 uses only this index; the citation is untouched by the change |
| 2.4 | GeometryOfNumbersAndQuadraticArithmetic §2.12.4 | yes | yes: Witt index `⌊n/2⌋`, or `n/2 − 1` for `n` even and `sgn(V) = −1`; `sgn(V) = χ((−1)^{n(n−1)/2} det V)` | §2a.3 for the product formula, unchanged |
| Layer 1 Dependencies; scope; supplier contract | GeometryOfNumbersAndQuadraticArithmetic §§2.12.1–2.12.4 | yes | yes, as above | no citation of the former numbers 2.9.3b, 2.9.3c, 2.9.4a, 2.9.4b remains in the README or anywhere under `TauCetiRoadmap/` |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions and 4.0: a lattice is `Submodule.IsFullLattice E L`, "finitely generated, spanning `V`" (changed; 4.0 is in the seeded sample) | Mathlib at the pin; `L = 0`; `L = O_E e₁ ⊂ E²`; `L = O_E^n` | `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`) extends `IsLattice` (`fg`, independence over `R` gives independence over `A`) by `span_eq_top`; `0` and `O_E e₁`: span `≠ ⊤`, excluded; `O_E^n`: all three hold. `IsLattice` alone admits `O_E e₁` | agrees; the former name would have admitted non-spanning submodules | none |
| 1.2 Witt decomposition as a corollary of §2.12.1 (changed citation) | `⟨1, −1⟩`; `⟨1, 1⟩` over `ℚ(i)/ℚ` | `(1, 1)` isotropic, `⟨1, −1⟩ ≅ ℍ`, `det ℍ = −1`; `N(x) + N(y) = 0` forces `x = y = 0`: both sides `r = 1`, resp. `r = 0` | agrees | none |
| 2.4 normalised sign as §2.12.4's `sgn` (changed citation) | `n = 2`, `V = ℍ`; `ℍ^r` | `sgn(ℍ) = χ(−det ℍ) = χ(1) = 1`; `sgn(ℍ^r) = χ((−1)^{r(2r−1)}(−1)^r) = 1`; Witt index `1 = ⌊2/2⌋` | agrees with `ε(V_v)` of 2.4 | none |
| Downstream consumers: EndoscopicTransferAndUnitaryTraceComparisonPartII uses 2.1(a), (b), 4.1(a), (b), 4.2(a) (changed) | that README at this head | cites "HermitianFormsAndLattices §2.1" (its lines 133, 235, 344, 448) and "§§2.1, 4.1, 4.2" (354, 438, 566); it names neither former gap any longer | agrees | none |
| Scope: PELModuliPartII takes 3.1–3.2 from this roadmap; SelmerIwasawaCohomologyPartII asks AdelicAlgebraicGroups (changed) | both READMEs at this head | PELModuliPartII cites "HermitianFormsAndLattices §§3.1–3.2" (lines 1493, 1651, 2052); SelmerIwasawaCohomologyPartII line 992 asks AdelicAlgebraicGroups for the Hasse classification and existence | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `f0da4ff`.

- Source locators checked against the text: none; the change adds or alters no source locator (the Jacobson locator of 1.3 is untouched and equals the one §2.12.2 gives).
- Library declarations opened at the pin: 2 (`Submodule.IsFullLattice`, `Mathlib/Algebra/Module/Lattice/Full.lean`; `Submodule.IsLattice`, `Mathlib/Algebra/Module/Lattice/Basic.lean`).
- Cross-roadmap citations resolved at this head: GeometryOfNumbersAndQuadraticArithmetic §§2.12.1–2.12.4, 2.9.2, 2.9.3a; EndoscopicTransferAndUnitaryTraceComparisonPartII, PELModuliPartII and SelmerIwasawaCohomologyPartII for the consumer and scope sentences.
- Record comparison: no layer or heading removed, retitled or added since the previous review; against the merge base, 0 headings removed, 1 supplier heading added, 0 Lean declarations removed, added or restated.
- Changes outside the folder against the base: all in roadmap folders that are the pull request's own; none elsewhere.
- Automatic checks: every check passed. Dependency check: `depcheck: 37 roadmaps, 170 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 66 and 113), nothing else; the only change to the file is one name in the module docstring, so the three elaborated types are as in the previous review.
- Headline theorems: unchanged; Landherr's theorem (3.1, 3.2) is stated, the others are named in the module docstring with the carriers they lack.
- Overlap check: read OrbitMeasuresOnAdelicGroups, ThetaLiftsForDefiniteUnitaryGroups, GeometryOfNumbersAndQuadraticArithmetic; ownership as in the previous review (the general Hermitian theory with GeometryOfNumbersAndQuadraticArithmetic, cited here; `τ(G_m) = 1` and quotient measures with OrbitMeasuresOnAdelicGroups; ThetaLiftsForDefiniteUnitaryGroups only consumes); the change touches none of it. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; the 6 changed passages were compared with 2 texts (GeometryOfNumbersAndQuadraticArithmetic §§2.12.1–2.12.4, the pinned Mathlib's docstring of `Submodule.IsFullLattice`); they are section numbers, a declaration name and two sentences on consumers, and share no wording; largest share Kirschmer, 39 citations in the layers; contents not compared, because the change adds, removes or reorders no layer.

Research link: Layers 5–7 are the Hermitian mass formula, local densities and Siegel's main theorem (Shimura 1964, 1997; Gan–Hanke–Yu 2001; Weil 1965; Braun 1941), used by the family's theta lifts on definite unitary groups in the formal proof of GRH for Dirichlet L-functions; rests on the README's overview and labels and on Kirschmer 2016, Chapter 4.

## Not verifiable

- 6.5: that the formal proof has the anisotropic case `k = n − 1` for Schwartz `Φ_∞` unconditionally (carried; the passage is unchanged).
- The description of the pull request beyond its first paragraphs: the copy read is cut short.

## Source issues

- none

## For the human reviewers

- The decision on published theorems in the general roadmaps was applied: 3.4's criterion for every `n` and 5.3's clauses (a)–(c) are cited from GeometryOfNumbersAndQuadraticArithmetic §§2a.3 and 2.4.7, which state them in full; the change since the previous review does not touch them.
