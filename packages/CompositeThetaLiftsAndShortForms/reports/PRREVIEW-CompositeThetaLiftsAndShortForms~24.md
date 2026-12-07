# Review of CompositeThetaLiftsAndShortForms (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder's two files are unchanged since `a182f34`, and this round read the pull request's title and description against the head. The description now states this folder's change correctly: the paragraph on 6.1 (c), (d) and the table row for 5.1 agree with the README, so the small correction of the previous review is repaired. The folder is accepted with no findings, no small corrections and two format notes carried over, none blocking; the human reviewers decide the scope and licence questions about [ShortProof].

## N01 — In 6.1, `N` stands for a submodule in some passages and for the level prime in others.

The Method of (c) ("for `N = M′`", line 1622), the *Needs:* line (lines 1672–1676) and the contract from OneSidedPrimeSumBoundsAndAdmissibleData (lines 1746–1749) use `N` for a submodule, while statement (c) uses `N` for the level prime (`N^{ℓ(i+1)}`, `N^e`). Writing `M′`, the letter of 6.1's own statement, in the three submodule passages would remove the clash.

## N02 — 6.1 (c) states the general Fitting-ideal comparison without saying at the statement whose it is, unlike (a).

Starting (c) with "By OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e), …", as (a) does with §7.3 (d), would show at the statement that 6.1 recalls the comparison and does not own it. The Method and the scope section already say so.

## Previous findings

- The previous review (at `a182f34`) had no findings. The folder's two files are identical at that head and at this one; what changed since is in 18 sibling folders and the family index, so the citations into them were resolved again at this head.
- Its C01 (the description omits the Fitting-ideal extension of Layer 6 and lists 5.1's citation of HermitianFormsAndLattices as new): repaired. The description now has a paragraph "CompositeThetaLiftsAndShortForms 6.1 (c), (d), new" and the row "5.1: HermitianFormsAndLattices §5.1 (a further section of it, beside §4.12 (a))"; both agree with the head (rows below).
- Its N01 (`N` for a submodule and for the level prime in 6.1): not repaired. Carried as N01.
- Its N02 (6.1 (c) does not name the owner at the statement): not repaired. Carried as N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Description: 6.1 (c), (d) read the colength bounds of 1.8, 1.13, 1.14, 4.1, 4.3, 4.7–4.9 through `Fitt₀` | 6.1 *Origin:* and (c), (d) at the head | README names 1.8 (c), 1.13 (b), 1.14, 4.1 (b), 4.3, 4.7, 4.8, 4.9 (d): the same eight sections | agree |
| Description: 6.1 retitled under its number, keeps (a), (b) | headings and items at `c5393aa` and at the head | one heading removed, one added, both numbered 6.1; items (a), (b), (c), (d) present; 6 layers on both sides | agree |
| Description: cites OneSided §7.3 (e), `TauCeti.fittingIdeal`, `Matrix.fittingIdeal_coker_zero_eq_span_det` | supplier at this head; Tau Ceti at the pin | §7.3 (e) "*Fitting ideals*" present; `fittingIdeal (k : ℕ) : Ideal R` in RingTheory/FittingIdeal/Basic; the matrix lemma `(A : Matrix ι ι R)` in RingTheory/FittingIdeal/Determinant | resolve |
| Description: overview, Conventions, 4.9 *In standard terms*, docstring recall the Fitting form | README and `Suggested.lean` at the head | "zeroth Fitting ideal" in the overview (twice), in the Conventions, in the 4.9 paragraph ("Equivalently (6.1 (c))"), and in the docstring's 4.9 bullet | agree |
| Description table row "5.1: HermitianFormsAndLattices §5.1 (a further section of it, beside §4.12 (a))" | 5.1 *Needs:* at `c5393aa` and at the head | base: §4.12 (a) only; head: §5.1 and §4.12 (a) | agree |
| Description table: no other proof section of this folder gains a general roadmap | every `### k.n` *Needs:* paragraph, base against head | new names: Mathlib `IsCoprime…` (1.2), `MvPowerSeries.gaussNorm` (1.3), Tau Ceti (6.1, comparison layer); AdelicUnitary §8.6 only in 2.4 *In standard terms* | agree |
| Description: "No Lean declaration is removed or restated" | `Suggested.lean`, base against head | 0 declarations on both sides; 9 changed lines, all in the module docstring | agree |
| 6.1 (c) (cited by the description): colength dividing `z` ⇒ `z ∈ Fitt₀(M/(M∩M′))`, converse over a valuation domain | `ℤ_p`: `M = ℤ_p²`, `M′ = pℤ_p ⊕ ℤ_p`; `M = O`, `M′ = zO`, `z = 0` | `Fitt₀ = (p)`: colength divides `p` and `p ∈ (p)`, not `1` on either side; `Fitt₀(O/zO) = zO`; `z = 0`: both hold | holds |
| 6.1 (d) (cited by the description): `Fitt₀` of the cokernel of `d` is `(det d)` | `d = diag(w, w)`; `d = 1` | `Fitt₀(O/w ⊕ O/w) = (w²) = (det d)`; `d = 1`: quotient `0`, ideal `(1)` | holds |

The rows for the statements of the folder, which the change leaves untouched, stand as in the previous review, of `a182f34`.

- Source locators checked against the text: 0 this round. No passage of the folder changed, so no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pins: 2 (Tau Ceti `TauCeti.fittingIdeal` in RingTheory/FittingIdeal/Basic, `Matrix.fittingIdeal_coker_zero_eq_span_det` in RingTheory/FittingIdeal/Determinant).
- Cross-roadmap citations resolved again at this head: OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §5.3, §7.3; AdelicUnitaryGroupsAndAlgebraicModularForms §6.6, §8.6; IntegralRepresentationsOfGeneralLinearGroups §1.1. The changes to these three READMEs since `a182f34` lie outside the cited sections (before §1.1 of the first, between §1.2 and §5.3 of the second, after §1.2 of the third).
- The record: 6 layers at the merge base and at the head; one heading retitled under its number (6.1), items (a), (b) kept; no Lean declaration removed, added or restated.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file has the single import `Mathlib`, no declaration, no `sorry`, no `set_option`.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`, whose 24 sibling folders and index are the pull request's own.
- The title ("ShortGRH: the family on the literature's notions (standard objects and imported theorems)") describes the family's change and fits this folder's part of it.

Overlap check: read LocalGainOfThetaChains (open), ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head). Each shared object has one owner: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 owns the comparisons of the colength with elementary divisors, length and Fitting ideals, and this roadmap cites it; Tau Ceti owns Fitting ideals; ThetaLiftChainsAndTheSeesawIdentity owns the chain identity and the composite lift. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. No passage of the folder changed since `a182f34`, so 0 passages were compared this round; the previous review's comparison stands. Largest share: [ShortProof], 63 of 71 locators (text not read). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 prove the divisibility (4.9) and size (5.4, 5.7) halves of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, a step of the formal proof [ShortProof] of a zero-free half-plane for Dirichlet L-functions; Layer 1 adapts Stepanov's method (Bombieri 1973) and Schur algebras (Green 1980; Benson–Doty 2009), 5.1 adapts Borel 1963. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.4, 1.6, 1.8, 1.9, 1.13, 2.2, 2.5, 2.8, 2.11, 3.3, 3.4, 4.4, 4.7, 4.9, 5.5) lie in text that did not change and were not checked against their sources this round; their locators point to [ShortProof], which is not among the texts held for this roadmap.
- The description is long and was read up to the start of its section "How it was checked"; what follows was not checked.
- The description's figures for the umbrella's goal (3,008 and 3,233 items) concern the target list, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: 63 of the 71 source locators in the README point to [ShortProof], an unpublished formal Lean proof in a public GitHub repository (README, References). The four published works are cited only for adapted lemmas.
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of the locators, was not read, so neither the wording nor the arrangement was compared with it.
