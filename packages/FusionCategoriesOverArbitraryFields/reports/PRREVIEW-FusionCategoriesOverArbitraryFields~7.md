# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at 64e9440)
**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the comparison added to §2.2 says that only split simples have `ind(D) = 1`, which is false whenever the endomorphism algebra is a field larger than `L`. Both remarks of the previous review are repaired, and the pointed `C₂` converse now stated in §3.2 is correct. There is one small correction and one format note, neither blocking. Two questions are left for a human: the CatLib permission, and which roadmap owns the scalar-Hom construction that this roadmap and the open Layer 5 of TensorGroupActionsAndEquivariantization both specify.

## R01 (P2) — In §2.2, "only the split case has `ind(D) = 1`" is false: `ind(D) = 1` whenever `D` is a field, split or not

The comparison paragraph added to §2.2 (`TauCetiRoadmap/FusionCategoriesOverArbitraryFields/README.md`, line 217) ends its account of the general descent formula `m = ind(Δ) / ind(D)` with "only the split case has `ind(D) = 1`". A reader would conclude that for a nonsplit `L`-simple the multiplicity is always a proper quotient of `ind(Δ)`, and would compute it wrongly for every simple whose endomorphism algebra is a commutative field larger than `L`.

The index in TensorGroupActionsAndEquivariantization §5.5 is taken over the centre `F` of `D` (its proof sketch uses `dim_F D` and `r·ind(Δ) = |H|·ind(D)`), so `ind(D) = 1` exactly when `D = F`, while split means `D = F = L`. The cited section's own first Check is a counterexample: for Rep(C₃) over `L = ℚ(√2)` descended to `ℚ`, the nontrivial simple has `D = F = ℚ(√2, ζ₃) ≠ L`, so it is not split, yet `ind(D) = 1`; there `B ≅ M₂(ℚ(ζ₃))`, `Δ = ℚ(ζ₃)` and `m = 1/1 = 1`. The same happens in this roadmap's own setting: a simple with `End(S) = ℚ(ζ₃)` over `k = ℚ`, extended to the Galois but non-splitting `L = ℚ(√2)`.

The smallest repair replaces the clause: "in the split case `D = L`, so `ind(D) = 1` and `m = ind(Δ)`; in general `ind(D) = 1` exactly when `D` is commutative, which does not require `D = L`."

## C01 — The Summary credits TemperleyLieb with the envelopes that §2.1 and the supplier contracts credit to Tau Ceti

The new Summary paragraph (line 18) says "TemperleyLieb supplies additive monoidal envelopes". §2.1 (lines 162–164, 184–187) and the contracts (lines 384–385, 399–401) say, as TemperleyLieb §§7.1 and 8.1 themselves do, that the monoidal structures on `Mat_` and `Karoubi` are Tau Ceti's and that TemperleyLieb supplies the linear compatibility and the extension of additive strong monoidal functors along them. "TemperleyLieb supplies the extension of monoidal functors along the additive and Karoubi envelopes" would agree with the rest of the text.

## N01 — Three citations of another roadmap go through a pull-request number

Lines 193, 213 and 362 cite TensorGroupActionsAndEquivariantization §§5.1 and 5.5(c) with links to pull request 7931, and line 362 writes the number in the text. The links stop pointing at the sections once that revision merges; the roadmap's name and section, without the number or the link, is enough.

## Previous findings

- C01 — repaired: §3.2, lines 265–272, states "every fusion category with split simple unit, simple classes `1, Z` and `Z² = 1` is equivalent to exactly one of `Vec_{C₂}` and `Vec_{C₂}^ω`" with the cocycle route and [EG] §4.2.1.
- N01 — repaired: §3.3, lines 287–288, now reads "The classification is over every perfect field of characteristic different from two, including positive characteristic, using the pointed converse of 3.2."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2 pointed `C₂` converse over closed `K` | characteristic 0, 3, 2; normalized cocycle on `C₂=⟨g⟩` | Only free value ω(g,g,g). Pentagon at (g,g,g,g): ω(g,g,g)²=1. Roots: 2, 2, 1. dψ(g,g,g)=ψ(g,g)ψ(g,1)/(ψ(1,g)ψ(g,g))=1. Aut(C₂) trivial. | Exactly two classes iff characteristic ≠ 2. | none |
| §2.2 split formula `dimₖ End(S) = \|O\| m²` | ℝ→ℂ: End=ℂ; End=ℍ; End=ℝ. ℚ→ℚ(ζ₃): End=ℚ(ζ₃) | (\|O\|,m): (2,1)→2; (1,2)→4; (1,1)→1; (2,1)→2. Centre Z has [Z:k]=\|O\|, m=ind over Z. | Holds; needs L ⊇ Z, true for a splitting field. | none |
| §2.2 "only the split case has `ind(D)=1`" | L=ℚ(√2), k=ℚ, D=ℚ(√2,ζ₃); L=ℂ, D=ℂ | First: F=D≠L, ind(D)=1, nonsplit, m=1. Second: split, ind(D)=1. | False in the first instance. | R01 |
| §2.2 general `m = ind(Δ)/ind(D)` as quoted | ℂ/ℝ with c=−1; Rep(C₃) ℂ→ℝ | Δ=ℍ, D=ℂ: m=2/1=2. Δ=ℂ, D=ℂ: m=1. Agree with split formula: 1·2²=4, 2·1²=2. | Quotation of §5.5(c) is faithful. | none |
| §2.1 "neither separability nor split unit is required" for scalar-Hom | K/k purely inseparable, D=Vec_K over k | K⊗ₖHom defined, K-linear; K⊗ₖK has nilpotents, so semisimplicity fails, construction does not. | Sentence true; separability enters semisimplicity only. | none |

Rows for untouched statements stand as in the previous review, of f9d31ad. No Lean statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | Linear compatibility of the `Mat_`/`Karoubi` lifts; strong monoidal extension along both. |
| 2.1 | RepresentationTheory/SemisimpleAlgebras Layer 2 | yes, main | yes | Artin–Wedderburn with uniqueness. |
| 2.1 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | yes, as a proof pattern | Progenerator and `Hom(P,−)` model. |
| 2.2 | RepresentationTheory/SemisimpleAlgebras Layer 2, §§4.1–4.3, 6.2 | yes, main | yes | Scalar extension, degree, opposite algebra, splitting fields. |
| 3.2 | RepresentationTheory/SemisimpleAlgebras §§6.1–6.2 | yes, main | yes | Division representatives; splitting fields. |
| 3.2 | PivotalSpherical §8.1 | yes, main | yes | Twisted graded category; cohomologous cocycles. |
| 3.2 | ConcreteFusionCategories §0.1 | yes, main | yes, characteristic zero only, as stated | Unchanged since the previous review. |
| 3.3 | RepresentationTheory/SemisimpleAlgebras §6.1 | yes, main | yes | Uniqueness of the representative. |
| 3.3 | ConcreteFusionCategories §0.1 | yes, main | yes, characteristic zero only | As in 3.2. |

- Source locators checked against the text: none new; the one locator the change adds, [EG] §4.2.1 (arXiv v2, p. 14), was read for the previous review. The seeded sample falls in the change at 2.1, 2.2, 3.2 and 3.3.
- Open-revision sections read at their head: TensorGroupActionsAndEquivariantization Layer 5 conventions, §5.1 and §5.5 (a)–(d) with Checks and proof sketch; the roadmap is on main without Layer 5.
- Library declarations opened: `TauCeti.Algebra.index` (`TauCeti/Algebra/CentralSimple/Index.lean`), the index §5.5 names.
- Automatic checks: the dependency check rerun gives `depcheck: 149 roadmaps, 977 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check gives `sections: 0 finding(s)`, with BasedRingsAndFusionGradings read at its open head; no supplier gap. The only failed scan is the pull-request number in the README, which is N01.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; it is unchanged since f9d31ad.
- Title and description agree with this head: the README alone changed, and the description names the comparisons, the §3.2 converse and the open revision. No file outside the folder changes.
- Filed text: none found.

Overlap check: read TensorGroupActionsAndEquivariantization (main, and Layer 5 with its scope at the open head), PivotalSpherical, ConcreteFusionCategories, BasedRingsAndFusionGradings; the scalar-Hom category with its universal property is specified both in §2.1 here (arbitrary extension) and in that open Layer 5 §5.1 (finite Galois extension); neither is on main, and the owner is for the humans below. Pointed `C₂` converse in positive characteristic: owned here, no competitor.

Source independence: changed passages only: 5 passages (§2.1 comparison, §2.2 comparison, §3.2 converse, scope, contracts) compared with 1 source, EG, and with the text of TensorGroupActionsAndEquivariantization §§5.1 and 5.5, none shared. EG has the largest share of the locators, as before. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on EG as read here and both texts as read for the previous review.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- CatLib at commit 828e6f1: not reopened; the source comparison and redistribution permission remain unverified.
- EG journal pagination: the text read is arXiv v2, which the README names for its page numbers.
- The description's account of the hosted checks and of the earlier author responses was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README's [CatLib] reference names Ce Shen's file at 828e6f1, acknowledges overlapping carriers and the unit-support functional, and says redistribution permission is unverified. Its source and licence could not be independently inspected.
- Ownership: §2.1 here (README lines 160–166) and Layer 5 §5.1 of the open revision of TensorGroupActionsAndEquivariantization both specify the scalar-extended Hom category and its universal property, here for arbitrary `k → K`, there for finite Galois. Which owns it, and the merge order, is undecided.
