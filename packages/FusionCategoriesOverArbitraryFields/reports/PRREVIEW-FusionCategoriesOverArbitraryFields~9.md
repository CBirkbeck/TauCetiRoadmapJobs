# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at 77eb0e8)
**Verdict:** needs changes

**Summary.** The index correction is sound, and all three earlier remarks are repaired. Changes are needed because the new ownership paragraph leaves the scalar-Hom construction and its universal property jointly owned with a roadmap now on main. There are no small corrections or format notes. The CatLib permission question remains for human review.

## R01 (P2) — The scalar-Hom construction still has two owners

The new ownership paragraph leaves implementers with two specifications of the same construction and no designated supplier. In `TauCetiRoadmap/FusionCategoriesOverArbitraryFields/README.md`, line 383, it says “Which of the two owns the scalar-Hom construction and its universal property is a reviewer decision that is still open”. But TensorGroupActionsAndEquivariantization §5.1 is now on main (merged pull request #7931): its README, lines 902–920, specifies scalar-extended Hom spaces, idempotent completion, the restriction-of-scalars universal property, and monoidal and rigid transport. Section 2.1 here, lines 162–167, specifies those same objects for arbitrary extensions, including that finite-Galois case. The new reciprocal references preserve both specifications; they do not assign ownership.

Keep TensorGroupActionsAndEquivariantization as the owner of the common construction. Preserve the arbitrary-field generality by adding its arbitrary-extension statement as a new unit at the end of that roadmap's Layer 5, then consume that unit in §2.1 and the supplier contracts here. Keep this roadmap's perfect-field algebra model, Deligne product and nonsplit consequences. The reverse references can describe these applications; the ownership paragraphs should state the resulting single direction of supply.

## Previous findings

- R01 — repaired: §2.2, lines 231–237, takes each index over its centre, distinguishes commutativity from splitness, and gives the nonsplit example with `D = ℚ(√2, ζ₃)` and `m = 1`.
- C01 — repaired: the Summary, lines 18–20, credits Tau Ceti with the envelope structures and TemperleyLieb with extension of monoidal functors along them.
- N01 — repaired: the comparisons in §§2.1–2.2 and Scope cite TensorGroupActionsAndEquivariantization by name and section, without pull-request links or numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: envelope structures and functor extension | Matrix envelope; idempotent completion | A=[[1,2],[0,1]]: A⊗[3]=[[3,6],[0,3]]. p=diag(1,0): p²=p, image dimension 1. | Native envelope operations; supplier credit agrees. | none |
| §2.1 shared scalar-Hom construction and universal property | ℝ→ℂ; scalar morphisms f=2, g=3, a=i, b=1−i | Extension of composite: 6i(1−i)=6+6i. Composite of extensions: (2i)(3−3i)=6+6i. Both specifications use this map. | Same construction in the common case. | R01: settle ownership |
| §2.1 no split-unit assumption | Finite ℂ-vector spaces viewed over ℝ; extend to ℂ | End(1)=ℂ≠ℝ; ℂ⊗ℝℂ=ℂ×ℂ. End dimension after extension: 2=2. | Construction exists with nonsplit unit. | none |
| §2.1 separability and semisimplicity | Fields of characteristic two: 𝔽₄/𝔽₂; E=𝔽₂(s), k=𝔽₂(s²) | 𝔽₄⊗𝔽₂𝔽₄=𝔽₄×𝔽₄. E⊗ₖE=E[ε]/(ε²): ε≠0, ε²=0. | Separable example semisimple; inseparable example fails. | none |
| §2.1 module-object Hom comparison | C=Vect_fd(ℝ), A=ℂ, X=ℝ², Y=ℝ³ | ℂ⊗ℝHomℝ(ℝ²,ℝ³)=M₃,₂(ℂ)=Homℂ(ℂ²,ℂ³); complex dimensions 6=6. | Matches TannakianCategories §4.1. | none |
| §2.1 finite separability in model comparison | Same inseparable E/k; C=Vect_fd(E) over k | Scalar-Hom completion gives projectives over R=E[ε]/ε². Module objects include R/(ε), dimension 1; free modules have even E-dimension. | The unrestricted module comparison would fail. | none |
| §2.2 index one iff commutative | D=ℚ(√2,ζ₃); D=ℍ | First: centre=D, index=1, [D:ℚ(√2)]=2. Second: centre=ℝ, index=2, dimension=4. | Commutativity criterion holds; splitness is stronger. | none |
| §2.2 nonsplit Rep(C₃) example | L=ℚ(√2), descent to ℚ | Δ=ℚ(ζ₃), D=L(ζ₃); indices 1,1; m=1/1=1. B=M₂(Δ), dimension over Δ=4. | Corrected example holds. | none |
| §2.2 split multiplicity comparison | ℂ/ℝ, split L-simple; descended Δ=ℝ or ℍ | ind(D)=1; m=1 or 2. dimℝΔ=1 or 4 equals orbit-size 1 times m². | Split formula and quotient agree. | none |

Rows for untouched statements stand as in the previous review, of 64e9440. No Lean statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TemperleyLieb §§7.1, 8.1 | yes, main | yes | Linear compatibility and extension of strong monoidal functors along both envelopes. |
| 2.1 | RepresentationTheory/SemisimpleAlgebras Layer 2 | yes, main | yes | Wedderburn presentations and block comparisons. |
| 2.1 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | yes | Cited only for the progenerator proof pattern. |
| 2.2 | RepresentationTheory/SemisimpleAlgebras Layer 2 | yes, main | yes | Matrix blocks and their division representatives. |
| 2.2 | RepresentationTheory/SemisimpleAlgebras §§4.1–4.3, 6.2 | yes, main | yes | Scalar extension, degree, opposites and separable splitting fields. |
| 2.1 | TensorGroupActionsAndEquivariantization §5.1 | yes, main and this head | yes | Prose comparison; shared construction is R01. |
| 2.1 | TannakianCategories §4.1 | yes, main | yes | Boundary comparison; its conventions require symmetric tensor structure and split unit. |
| 2.2 | TensorGroupActionsAndEquivariantization §5.5(c) | yes, main and this head | yes | Both indices are over the respective centres; first Check supplies the nonsplit example. |

- Sources: 2 locator groups reopened, EG §3.1, pp. 4–5, and Theorem 4.3 with proof, pp. 14–15, in arXiv v2; changed seeded targets are §§2.1–2.2.
- Pinned library: 7 declarations opened—`TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Basic.lean`, lines 195 and 312; `TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Basic.lean`, lines 121 and 176; `TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Rigid.lean`, line 184; `TauCeti/Algebra/CentralSimple/Index.lean`, lines 104 and 176.
- Cross-roadmap checks: 8 citation groups resolved above; the 5 prerequisite groups supply their stated inputs.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency rerun: `depcheck: 164 roadmaps, 1093 edges, 0 problem(s)`. No UPWARD or CYCLE.
- Independent section rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; BasedRingsAndFusionGradings was read at #6418, head 831061e.
- Lean: direct elaboration and a separate copy with all 13 `#check @name` commands pass with only six `sorry` warnings. Needed binders remain present; signatures are unchanged.
- Pull-request title and description agree with the changes. No changes beyond the two named folders and their fingerprint record relative to the merge base; `core = true` is present.
- Filed text: none found.

Overlap check: read FusionArithmeticAndLifting, MultitensorFusionGraphs, BasedRingsAndFusionGradings, BraidedFusionWittAndCores, TypeAFusionReconstruction, FusionExtensionsAndBrauerPicard, PivotalSpherical and ConcreteFusionCategories; none of these adds a competing scalar-extension specification. Ordinary based rings belong to BasedRingsAndFusionGradings; pointed carriers to PivotalSpherical and characteristic-zero pointed classification to ConcreteFusionCategories. Also read TensorGroupActionsAndEquivariantization and TannakianCategories: the former owns the existing scalar-Hom construction (R01); the latter owns its tensor-category module model.

Source independence: changed passages only: 5 passages compared with 1 source (EG) and 3 roadmap specifications (TemperleyLieb, TensorGroupActionsAndEquivariantization, TannakianCategories); no copied expression found. EG has the largest share, 12 of 18 source-citation groups in the mathematical text. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on EG as read here and both texts as read for the previous review.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- CatLib at commit 828e6f1: not reopened; source comparison and redistribution permission remain unverified.
- EG journal pagination: the text read is arXiv v2, which the README names for its page numbers.
- The description's historical hosted-check and author-response accounts were not independently verified.

## Source issues

- none

## For the human reviewers

- Licence: the README's [CatLib] reference names Ce Shen's file at 828e6f1, acknowledges overlapping carriers and the unit-support functional, and says redistribution permission is unverified. Its source and licence could not be independently inspected.

