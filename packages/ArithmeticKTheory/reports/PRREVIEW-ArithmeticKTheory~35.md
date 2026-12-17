# Review of ArithmeticKTheory (pull request #6704 at 2e1b24c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `9c74256`, and a reading of the pull request's title and description against this head. Accepted, with no finding. The repairs are correct: §9.1 now cites the three Tau Ceti declarations its route can reuse, each exists at the pin with the statement the README gives, the comparison with Tau Ceti's ℓ¹ bound is true, and the second Check claims only what its example shows. One small correction (the description counts eleven roadmaps where it names twelve) and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description says the text differs from #3027 "in eleven roadmaps" and then names twelve

The sentence "The text is carried unchanged from #3027, except in eleven roadmaps." is followed by one sentence or more for each of twelve: AnabelianGeometryAndNonabelianChabauty, PadicFamilies, WachLatticesOverTheCyclotomicTower, StableHomotopyKTheory, ArithmeticKTheory, DeformationAndDerivedPatchingAlgebra, GlobalGaloisDeformations, IntegralIwasawaTheory, PadicHodgeTheory, LubinTateFormalModulesAndQuasiCanonicalLifts, PhiGammaModulesAndIwasawaCohomology and VonNeumannAlgebras. A reader who checks the list against the count looks for a roadmap that is not there. The READMEs of all twelve do differ from #3027's at its present head, so the list is right and the count is not: "except in twelve roadmaps".

What the description says of this folder is accurate: against #3027 the folder differs by exactly the 28 lines it describes (the *Needs:* line of §9.1, the Dependencies of Layer 9, the Tau Ceti contract, and the second Check), and against `main` by Layer 9 with its overview sentences.

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

The statement is about `H_k(C_•)`, and the *Needs:* line (line 4547) lists determinants, linear independence, torsion, the index–determinant theorem, Hadamard's inequality and the torsion bound through a lattice only. Naming the carrier would fix the form of the statement: Mathlib's `ChainComplex` with `HomologicalComplex.homology` over `ModuleCat ℤ`, or the kernel of `d₀ : (ι → ℤ) →ₗ[ℤ] (μ → ℤ)` modulo the range of `d₁ : (κ → ℤ) →ₗ[ℤ] (ι → ℤ)` with `d₀ ∘ₗ d₁ = 0`.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

§7.5's assembly of the odd-primary fourth stem (lines 3644–3645), Layer 7's Dependencies (line 3890) and the GeneralizedCohomology supplier contract (line 5062) say "G3 item 9"; §7.5's *Needs:* line (line 3756) says "G3.9", as GeneralizedCohomology numbers that section on `main`. One form throughout would be easier to search. The text is `main`'s and is a matter for a separate pull request.

## Previous findings

The previous review, of `9c74256`, had no finding (no R01). Its other remarks:

- C01 — repaired: the *Needs:* line of §9.1, Layer 9's Dependencies and the Tau Ceti contract name `Submodule.natCard_torsion_quotient_le_of_disjoint` and `Matrix.abs_det_le_prod_norm_toLp`; the contract names the two ℓ¹ theorems as the weaker form.
- C02 — repaired: the Check now ends "the largest coordinate cannot replace the Euclidean norm", as the Examples paragraph says.
- N01 — not repaired: the *Needs:* line still names no carrier for the complex; carried as N01.
- N02 — not repaired (untouched text of `main`): "G3 item 9" beside "G3.9"; carried as N02.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §9.1, Check 2 as reworded | boundaries `(2,1)`, `(−1,2)` | `|det| = 2·2 − (−1)·1 = 5` / Euclidean `(√5)² = 5`; largest coordinate `2² = 4 < 5`; ℓ¹ `3² = 9 ≥ 5` | true; claims only that the largest coordinate fails |
| *Needs:* `Submodule.natCard_torsion_quotient_le_of_disjoint`, as the route's last step | `M = ℤ²`, `N = ⟨(2,0),(4,0)⟩`, `L = ⟨(2,0),(0,1)⟩` | torsion of `M ⧸ N` is `⟨(1,0)⟩`, order 2; image of `L` is `⟨(0,1)⟩`, free, meets it in 0 / `Nat.card (M ⧸ L) = 2` | `2 ≤ 2`; README sentence equals the declaration |
| same, disjointness needed | `L = M`, same `N` | torsion order 2 / `Nat.card (M ⧸ L) = 1`; image of `L` contains `(1,0)` | hypothesis excludes it, as README states it |
| route gives the disjointness | `x ∈ L`, `n·x ∈ N`, `L` = chosen boundaries + unit vectors | `n·x` in the real span of the chosen boundaries, so unit-vector coefficients 0 / `x` in their span `⊂ N` | image of `x` is 0: hypothesis holds |
| `Matrix.abs_det_le_prod_norm_toLp` "for a real square matrix, with the Euclidean norms of the rows" | rows `(2,1)`, `(−1,2)` | `|det| = 5` / `‖(2,1)‖₂·‖(−1,2)‖₂ = √5·√5 = 5` | matches `|A.det| ≤ ∏ i, ‖WithLp.toLp 2 (A i)‖` |
| contract: `Set.exists_natCard_torsion_quotient_span_le_prod` | `Λ₀ = {(2,0),(4,0)}` in `ℤ²` | torsion of `ℤ² ⧸ ⟨Λ₀⟩` order 2 / subfamily `{(2,0)}`, a basis of the rational span, ℓ¹ product 2 | as described |
| contract: `TauCeti.natCard_torsion_quotient_span_le_pow` "weaker than §9.1" | `Λ₀ = {(2,1),(−1,2)}` | ℓ¹ bound `b = 3`, `3^|ι| = 9` / §9.1: `b = √5`, `a = 2`, bound 5; torsion 5 | weaker; in general `‖v‖₂ ≤ ‖v‖₁` and `a ≤ |ι|`, `b ≥ 1` |
| §9.1 implies the ℓ¹ form for infinite `Λ₀` | `Λ₀ = {(2n,0) : n ≥ 1}` | span is `⟨(2,0)⟩`, generated by a finite subset of `Λ₀` / §9.1 on that subset: `2¹ ≤ 2²` | holds (finite generation of subgroups of `ℤ^ι`) |

The rows for the untouched statements stand as in the previous review, of `9c74256`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.1 | (no other roadmap) | — | — | the changed *Needs:* line cites Mathlib and Tau Ceti only; rows below |
| §9.1 | Tau Ceti `Matrix.abs_det_le_prod_norm_toLp` | `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` | yes | real square matrix, Euclidean rows |
| §9.1 | Tau Ceti `Submodule.natCard_torsion_quotient_le_of_disjoint` | `TauCeti/Algebra/Module/Torsion/Cokernel.lean` | yes | any commutative ring `R`; `[Finite (M ⧸ L)]`, `Disjoint (L.map N.mkQ) (torsion R (M ⧸ N))` |
| §9.1 | Tau Ceti `OrthonormalBasis.norm_det_le_prod_norm` | `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` | yes | unchanged citation |
| contract | Tau Ceti `Set.exists_natCard_torsion_quotient_span_le_prod`, `TauCeti.natCard_torsion_quotient_span_le_pow` | `TauCeti/Algebra/Module/Torsion/Cokernel.lean` | yes | named as the weaker ℓ¹ form, not as inputs |

- Library declarations opened at the pins: 5 (the four the diff names and `OrthonormalBasis.norm_det_le_prod_norm`), each with the namespace and the statement the README gives; `Matrix.natCard_torsion_quotient_range_mulVecLin_le_pow` read as well.
- Source locators: the diff changes none. Of the seeded sample no target lies in the changed passages; Soulé 1999, Lemma 1 (printed p. 5) and Proposition 3 (printed p. 6) were read again beside §9.1 (`soule-perfect-forms` lines 175 and 240) and agree.
- Cross-roadmap citations: the changed text cites no roadmap. No open pull request drops an id this README cites and this pull request drops none. §9.1 is also added by the pull request this one is split from, with the same text apart from the 28 lines; the description states the split and that the parent stops carrying these files once it merges `main`, so no renumbering arises.
- Record: against the merge base the head keeps Layers 1–8 with their titles and adds Layer 9; no heading or Lean declaration is removed. The diff since `9c74256` adds, removes or reorders no layer.
- Dependency check: `depcheck: 41 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folders the pull request owns.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with `declaration uses sorry` at lines 67, 73, 98 and 115 and nothing else.
- The pull request's text: the title's "19 sections in twelve roadmaps" recounts (5 + 3 + 2 + 9 sections in 12 roadmaps, citations in three more, two `Suggested.lean` docstrings). The bullet for ArithmeticKTheory and the sentence on its differences from the parent pull request agree with the diffs; the one slip is C01.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII and K2SymbolsBrauerPartII (the list by results is empty), as the previous review did, and the change bears on none of them. Owner of Gabber's lemma: ArithmeticKTheory §9.1; of Hadamard's inequality and of the ℓ¹ cokernel bound: Tau Ceti, cited. Nothing else is shared.

Source independence: changed passages only. 4 passages compared (the reworded Check, the *Needs:* line, Layer 9's Dependencies, the Tau Ceti contract paragraph) with 1 source (`soule-perfect-forms`, pp. 5–6), none shared: they describe Tau Ceti declarations, which the source does not mention. Largest share of the changed passages' locators: none added. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: §9.1 is the lemma Soulé (1999, Theorems 1–2) combines with Voronoi's cell decomposition to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, from which he deduces vanishing of eigenspaces of cyclotomic class groups toward Vandiver's conjecture, the hypothesis of §7.5's conditional table. Rests on `soule-perfect-forms` §§2–3 and the README's overview.

Scope: mainstream mathematics — the one target the pull request adds here, Gabber's bound, is Proposition 3 of Soulé, Journal für die reine und angewandte Mathematik 517 (1999), 209–221 (de Gruyter; venue verified in the Crossref record of DOI 10.1515/crll.1999.095); the author is not the pull request's; Tau Ceti already has Hadamard's inequality and the ℓ¹ analogue.

## Not verifiable

- The published version in the Journal für die reine und angewandte Mathematik 517 (1999) was not read; the README cites arXiv version 1 by its own numbering and printed pages, and says so.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the degree-k basis; affects nothing.

## For the human reviewers

- none
