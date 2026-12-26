# Review of AccessibleTensorTowersAndCompactReconstruction (pull request #6785 at 8598f1d)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and no new finding arises in the 75 changed lines. §5.2 now takes the free action of the transparent fermion from FusionArithmeticAndLifting §2.2, and §7.4 defines `C^σ` as the model of the entrywise conjugated F- and R-symbols of PresentationsOfMonoidalCategories; the added inequality of §0.2 and the standing hypothesis of §§6.2–6.3 agree with the source at display (10) and Theorem 8.1. There are three small corrections and one format note, none blocking; the humans should note, as before, that the main source is an unpublished preprint.

## C01 — The description's integration order cannot be followed: this roadmap needs TensorEndomorphismLocalizations, which only #6764 adds

The description says "Integration order: this pull request lands before #6764 and #8038", and its own list of open suppliers names #6764 (TensorEndomorphismLocalizations) as merging first. The second is what the head requires: §§0.1, 0.2, 7.1 and 7.2 take the image algebras, the trace uniqueness and the sufficient construction from TensorEndomorphismLocalizations §§0.1, 0.2, 3.1 and 4.1, a roadmap that is not on main.

Both pull requests add a section with the id CA2d to CategoricalOperatorAlgebras: there it is "Automatic unitarity of braidings", here "Unitary semisimple modules and Morita transport", which also asks to "Prove that every braiding on a unitary fusion category is unitary". The second to merge renumbers its addition and its citations. With #6764 first, that is this pull request: its section takes the next free id, the citations of CA2d in §§6.3, 6.4, 7.2 and 7.3 follow it, and the braiding-unitarity sentence becomes a citation of the section #6764 adds. Rewrite the integration paragraph to say so.

## C02 — Two sentences of the description describe the previous head

"The balanced-object/finite-core argument uses the twist-free Drinfeld-isomorphism proof of EGNO Proposition 9.15.4(i)": §5.2 no longer proves it; it takes the free action from FusionArithmeticAndLifting §2.2 (lines 395–399). And the description names no new supplier for §7.4, which now defines `C^σ` through PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3 and 4.1–4.2 (lines 677–679). Text that would be right: "§5.2 takes the free action of the transparent fermion from FusionArithmeticAndLifting §2.2; §7.4 defines the scalar conjugates as models of the conjugated F- and R-symbols of PresentationsOfMonoidalCategories, a new supplier on main." The validation sentence also counts only the two matrix sanity checks, while the supplier file of CategoricalOperatorAlgebras now declares a third admitted statement, `braiding_unitary`.

## C03 — §2.2 now cites BraidedFusionAndModularData §1.2 for what its §0.1 states

The `*Needs:*` line of §2.2 (line 212) gained "BraidedFusionAndModularData §1.2". What §2.2 uses is the transparent centre, its characterization by transparent simple classes, and that a centralizer is a fusion subcategory; these are that roadmap's §0.1 ("Centralizer structure"). Its §1.2 is the criterion that the centre is trivial exactly when the canonical functor to the Drinfeld centre is an equivalence, which §2.2 does not use. The note of the previous review named §1.2 and was wrong on this point. Since §1.2 needs §0.1 nothing is lost, but an implementer of §2.2 would wait for the factorizability criterion: write §0.1.

## N01 — Three leftovers of notation

In §4.2 the object was renamed `Q`, but line 331 still reads `dim Ω_(ℓ,t+1)(D_(t+1))=w_T dim Ω_(ℓ,t)(D_t)`. The new letters `Q_i` and `R_i` of §6.2 (lines 524–527) meet the functor `Q` of §2.3, the Yang–Baxter operator `R` and "a simple R" of §6.3. §0.2 uses `r_(n+a_S)` (line 112) before §2.1 defines `r_k = dim Hom(1,Y^k)`.

## Previous findings

- R01 — repaired: "In sVec take the free action of the transparent fermion f on simple classes from FusionArithmeticAndLifting §2.2", and that section is on the `*Needs:*` line in place of PivotalSpherical §6.1.
- R02 — repaired: "For σ∈Aut(ℂ), define C^σ to be the model obtained by applying σ entrywise to the extracted F- and R-symbols of C, using PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3 and 4.1–4.2", also on the `*Needs:*` line.
- C01 — repaired: "[GRR] §4.1, opening paragraph (unit degrees and tensor-product injectivity), and §4.2, opening paragraph (Φ₀)".
- C02 — repaired: "choose a_S with S*⊆Y^(a_S), prove r_(n+a_S)≥dim Hom(S,Yⁿ), and deduce dⁿ≤(Σ_S FPdim(S))·max_S r_(n+a_S)".
- C03 — repaired: "the exact lifts of the stage inclusions from UniversalAbelianTensorFactorizations §1.2 and the finitely presented hulls of its §0.2".
- C04 — repaired: "Assume throughout §§6.2–6.3 that every braid algebra A_n of Y carries a C*-structure in which the braid generators are unitary", repeated at the head of §6.3.
- C05 — repaired: "OcneanuRigidity §§4.1, 9.1 own the central-coefficient vanishing, and §9.2 owns finiteness of tensor-functor classes".
- C06 — repaired: the description opens "Adds the roadmap AccessibleTensorTowersAndCompactReconstruction, and adds CA2c–CA2d to CategoricalOperatorAlgebras and §9.2 to OcneanuRigidity"; what it now leaves out is C01 and C02 above.
- N01 — partly repaired: §6.2 lists §2.2 and §6.4 names `TauCeti.BraidGroup.index_pureSubgroup`; the section added to §2.2 is not the one used (C03 above); InductionRestriction Layer 2 is still cited whole, which is not raised again.
- N02 — partly repaired: `ν(Q)`, `Q_i`, `R_i` replace the clashing letters, with the leftovers of N01 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2 return inequality | Fibonacci `Y=τ`, n = 3; `Y` invertible of order 2 | `r₄ = 2 ≥ dim Hom(τ,Y³) = 2`; `r₅ = 3 ≥ 1`; `d³ = 4.24 ≤ 2.618·3`; order 2: `r_(n+1) = 1 ≥ 1` for odd n | true; source display (10) | none |
| 0.1 locators | source §4.1 and §4.2 openings | `A₀ = A₁ = ℂ`, injectivity before Definition 4.1; `Φ₀ = id` before Proposition 4.3 | locators right | none |
| 5.2 fermion from FusionArithmeticAndLifting §2.2 | sVec; `sVec ⊠ Fib`; Ising | `f⊗1 = f`, `f⊗f = 1`; `f⊗τ ≠ τ`; Ising has `ψ⊗σ ≅ σ` but `ψ` is not transparent | supplier covers centre sVec over ℂ, no pivotal hypothesis | none |
| 6.2–6.3 standing hypothesis | Fibonacci; Yang–Lee; both directions of "equivalently" | forms give `ρ(b)† = ρ(b⁻¹)`, so `A_n` is a *-subalgebra; a C*-structure gives *-modules; Yang–Lee `1.38 ≠ 3.62`, no forms | agrees with Theorem 8.1 and the paragraph after it | none |
| 7.4 `C^σ` by conjugated symbols | σ = id; Fibonacci with `√5 ↦ −√5`; semion with complex conjugation | `Model(extract C) ≌ C`; `1+φ² = 3.62 ↦ 1+φ⁻² = 1.38 = σ(dim C)`; `R = i ↦ −i`, image of order 4 both sides | defined; pentagon and hexagons preserved by the supplier's §0.2 | none |
| 2.2 needs | sections of BraidedFusionAndModularData | §0.1 states `D′` fusion, transparent centre, transparent simple classes; §1.2 the triviality criterion | wrong section, right roadmap | C03 |
| 4.2 stage lifts | supplier §§0.2, 1.2 | §1.2 "construct the exact lift A(F₁)→A(F₂)"; §0.2 finitely presented presheaves and presentations of every object | cited as stated | none |

The rows of the untouched statements stand as in the previous review, of `48ba5df`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | BraidImageFiniteness §0.1 | yes, open new roadmap | yes | unchanged needs |
| 0.1 | TensorEndomorphismLocalizations §0.1 | yes, open new roadmap | yes | |
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes, main | yes | |
| 0.2 | TensorEndomorphismLocalizations §0.2 | yes | yes | positive-power generation, FP traces |
| 0.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 2.2 | BraidedFusionAndModularData §1.2 | yes, main | no: stated in its §0.1, which §1.2 needs | C03 |
| 4.2 | UniversalAbelianTensorFactorizations §§0.2, 1.1–1.2, 2.1 | yes, open new roadmap | yes | hull and presentations, Serre factorization, exact lifts, multilinear lifting |
| 5.2 | FusionArithmeticAndLifting §2.2 | yes, open new roadmap | yes | "For slightly degenerate categories prove the free action of the central fermion on simple classes"; characteristic zero, no pivotal structure in its conventions |
| 5.2 | TensorMoritaAndCentres §0.1 | yes, main | yes | relative tensor products |
| 6.2 | InductionRestriction Layer 2 | yes, main | yes | finite-index coset model |
| 6.2 | CategoricalOperatorAlgebras CA1a, CA2a | yes, main | yes | |
| 6.3 | CategoricalOperatorAlgebras CA2c, CA2d | yes, added by this pull request | yes | id CA2d also added by another open pull request (C01) |
| 6.3 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2 | yes, main | yes | |
| 6.4 | InductionRestriction Layer 2 | yes, main | yes | |
| 6.4 | CategoricalOperatorAlgebras CA2a, CA2d | yes | yes | |
| 7.4 | CategoricalOperatorAlgebras CA2a | yes, main | yes | |
| 7.4 | PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3, 4.1–4.2 | yes, main | yes | entrywise `map` along a ring homomorphism "for both structures"; functor `Model P ⥤ Model (P.map f)`; unique extracted F- and R-symbols; `Model (extract C) ≌ C`, braided |
| 7.4 | PivotalSpherical §§6.1–6.3 | yes, main | yes | squared norms, global dimension, pseudo-unitarity |

- Source locators checked against the text this round: 4 of Galindo–Rowell–Ruan v2 (§4.1 opening, §4.2 opening, display (10) with the sentence before it, Theorem 8.1 with the equivalence stated after it; GRR lines 544, 621–624, 687–697, 1634–1646); the others stand from the previous review.
- Library declarations opened at the pin: `TauCeti.BraidGroup.index_pureSubgroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`), `(pureSubgroup n).index = n.factorial`.
- Cross-roadmap citations resolved: 18 rows over 11 roadmaps, the changed sections only; four at the heads of open new roadmaps.
- Dependency check: `depcheck: 161 roadmaps, 841 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the seven roadmaps not on main read at the heads of the pull requests that add them. The worker's automatic checks all passed. Nothing changes outside the three roadmap folders and the fingerprint record; no unit of this folder changes fingerprint.
- Elaboration: `Suggested.lean`, unchanged since `48ba5df`, elaborates with two `sorry` warnings and nothing else; both elaborated types carry every binder.
- Seeded sample: of its targets the diff touches 0.2, 5.2, 6.2, 6.3 and 6.4, each in the tables above.
- Filed text: none found.

Overlap check: read TensorEndomorphismLocalizations, FusionArithmeticAndLifting, BraidedFusionAndModularData and PresentationsOfMonoidalCategories this round (WeaklyGroupTheoreticalBraidImages, BraidedFusionWittAndCores, GeometricBraidedFunctorsAndSemisimplicity, ConcreteFusionCategories and TensorGroupActionsAndEquivariantization as in the review of `48ba5df`); the free action of the fermion is owned by FusionArithmeticAndLifting §2.2 and cited; coefficient models and their base change by PresentationsOfMonoidalCategories and cited; the theorem that every braiding of a unitary fusion category is unitary is stated in the CA2d sections that this pull request and the one adding TensorEndomorphismLocalizations each add to CategoricalOperatorAlgebras (C01); nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (Galindo–Rowell–Ruan v2), none shared beyond formulas and the standard phrase for an invariant positive definite Hermitian form; largest share Galindo–Rowell–Ruan, about 50 of 83 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The headline targets are Theorems 1.1, 1.2, 8.1 and Corollaries 8.7–8.10 of Galindo–Rowell–Ruan (2026), which settle Conjecture 4.1 of Rowell–Wang (2012) and remove the pivotal hypothesis of Li–Ruan (2026); rests on the sources read here.

Scope: mainstream mathematics — headline targets are in Galindo–Rowell–Ruan, arXiv:2611.27972v2 (2026), an unpublished preprint, counted with refereed literature stating its notions and the conjecture: Rowell–Wang, Comm. Math. Phys. 311 (2012); EGNO, AMS Surveys 205 (2015); venues read from the book's title pages and the preprint's bibliography.

## Not verifiable

- The correctness of the proofs in Galindo–Rowell–Ruan beyond agreement of statements: a 42-page preprint, not refereed here.
- The count "28 unresolved references" in the description's integration paragraph: not recomputed.
- The sections CA2c–CA2d and §9.2 added to the two supplier roadmaps were read only where this roadmap cites them; each folder has a review of its own.
- Ownership against packages on the board: none are listed for this subject.

## Source issues

- none

## For the human reviewers

- Licence: the main source, arXiv:2611.27972v2 of 15 December 2026, is not published; about 50 of the README's 83 locators point to it, and every headline target rests on it (README lines 15–16 and 729–731).
