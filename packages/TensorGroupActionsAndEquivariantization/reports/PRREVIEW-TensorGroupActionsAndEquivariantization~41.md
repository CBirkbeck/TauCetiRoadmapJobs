# Review of TensorGroupActionsAndEquivariantization (pull request #7101 at 77eb0e8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `8c4420f`. The two paragraphs added to §§5.1 and 5.5 were checked in full (statements, cross-citations, the index convention, the fingerprint record) together with the untouched text they bear on. The mathematics of both paragraphs is right, but the paragraph added to §5.1 ends by declaring that the owner of the scalar extension `D_L` and its universal property is undecided, which leaves an object of a roadmap on `main` without an owner and contradicts the section's own proof sketch: one finding (P2). There is one small correction (the notation of the sentence added to §5.5) and no format note; nothing is left for a human to decide.

## R01 (P2) — The sentence added to §5.1 leaves the scalar extension `D_L` and its universal property without an owner

The paragraph added to §5.1 (README line 925) ends: "Which of the two owns the construction and its universal property is open." An implementer of §5.1 can no longer tell whether the construction and its universal property are targets of this section or belong to FusionCategoriesOverArbitraryFields §2.1, and that section's own text says the same of itself, so each roadmap points at the other and neither owns the object. The sentence also disagrees with the untouched text around it: the proof sketch of §5.1 (line 911) says that the extension of scalars on morphisms and its action of Γ "are constructed here", the statement asks to "prove its universal property", and the scope section gives Layer 5 to this roadmap. It is, besides, a statement about the state of a discussion, which a README does not carry.

The ownership is not in fact undecided. This roadmap is on `main` and FusionCategoriesOverArbitraryFields is not, and where a roadmap on `main` and a new one state the same object, the one on `main` owns it and the new one cites it or narrows its statement. The smallest change is to replace that one sentence by the ownership the section already has, for example: "This section owns `D_L` and its universal property for the finite Galois extension L/K of this layer." The first three sentences of the paragraph can stay as they are. The alternative the description proposes is equally sound: state the construction paragraph of §5.1 and its universal property for an arbitrary extension of fields (the construction and the universal property use neither finiteness nor separability; the semisimplicity sentence keeps its separability hypothesis), keep the finite Galois hypothesis for the semilinear action and what follows, and say that this section owns it. That version makes §5.1 require more, so its fingerprint entry becomes `strengthened`. With either, what remains of §2.1 of the other roadmap is settled in its own review.

## C01 — The sentence added to §5.5 writes the algebra being decomposed in the other roadmap's notation

The paragraph added to §5.5 (line 1090) speaks of "the Wedderburn decomposition of L ⊗_k End(S)". In this section the base field is K, there is no k, and S is the simple object of the L-linear category C, with End(S)=D already an L-algebra; read in the section's notation the phrase names `L ⊗_K D`, which is not the algebra the comparison is about. The algebra meant is that of the simple object of the category over the base field, which here is Ŝ with End(Ŝ) ≅ Δ: the decomposition is `L ⊗_K Δ ≅ ∏_(g ∈ Γ/H) M_m(End(T_g(S)))`, and its dimensions agree with (c) (the row below). Writing `L ⊗_K End(Ŝ)`, or adding "in that roadmap's notation, where S is the simple object over the base field k", removes the ambiguity.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.5 added sentence: both indices over the centre, so ind(D)=1 iff D commutative, not iff S split | Rep(C₃), L=ℚ(√2), K=ℚ, nontrivial simple S | D=F=ℚ(√2,ζ₃), dim_L D=2, so S not split; dim_F D=1, ind(D)=1 | true | none |
| §5.5 added sentence: the first Check is a nonsplit simple with ind(D)=1 | same | H=Γ=C₂, F^H=ℚ(ζ₃), dim_(F^H) B=|H|²·1=4, B≅M₂(ℚ(ζ₃)), Δ=ℚ(ζ₃), ind(Δ)=1, m=1/1=1 | true | none |
| §5.5 added sentence: m of (c) against the Wedderburn decomposition (C01) | general, then the same instance | dim_L(L⊗_KΔ)=[F^H:K]·ind(Δ)²=[F:L]·|Γ/H|·ind(Δ)²; ∏_(Γ/H) M_m(D): |Γ/H|·m²·[F:L]·ind(D)²; equal iff m=ind(Δ)/ind(D). Instance: 2=2 | consistent with (c) once the algebra is L⊗_K End(Ŝ) | C01 |
| §5.5 added sentence, split case as the other roadmap's §2.2 states it | ℂ/ℝ, c=−1 (second Check) | D=L=ℂ, Δ=ℍ, m=2; ℂ⊗_ℝℍ≅M₂(ℂ), dim_ℝ End=4=|O|·m²=1·4 | agrees | none |
| §5.1 added sentence: the other roadmap's §2.1 states the same Hom-space extension for an arbitrary extension, no split unit | read §2.1 at this head; purely inseparable L/K (second Check of §5.1) | §2.1 begins "For `k → K`" with no finiteness or separability; Vec_L over K extended to L has L⊗_K L with nilpotents, so only semisimplicity needs separability | true as a description | none |
| §5.1 added sentence: ownership "is open" (R01) | untouched proof sketch and scope section of this README | line 911: constructed here; scope: Layer 5 owned here; other roadmap not on `main` | contradicts the section; no owner | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | TannakianCategories §4.1 | yes, on `main` | yes: modules `(X, α : A → End X)` in a tensor category and `A ⊗_k Hom(X,Y) ≅ Hom(iX,iY)` | untouched `*Needs:*` item |
| 5.1 | FusionCategoriesOverArbitraryFields §2.1 (prose, not a need) | yes, at this pull request's head | yes: Hom spaces `K ⊗ₖ Hom(X,Y)` for arbitrary `k → K`, and a comparison with this section | not on `main`; added by this pull request |
| 5.5 | FusionCategoriesOverArbitraryFields §§2.2–2.3 (prose, not a need) | yes, at this pull request's head | yes: §2.2 compares with §5.5(c) and the Wedderburn decomposition; §2.3 the multiplicity and orbit | notation: C01 |

- Previous findings: the previous review had none outstanding; its note for the human reviewers (the two roadmaps did not cite each other) is answered by the two added paragraphs, with R01 remaining.
- Sources: 3 locators reopened in EGa arXiv v2 for the two changed sections: §3.1 and Remark 3.2, printed pp. 4–5 (EGa lines 144–188; the source itself extends scalars along an arbitrary extension of a perfect field), and Example 3.10, pp. 10–11 (EGa lines 379–402). The change adds no locator.
- Cross-roadmap citations resolved: 3 (table above). No `*Needs:*` line changed; no supplier added or dropped.
- Automatic checks: all passed, the targeted build and the supplier-gap check included; none set aside. Dependency check rerun: `depcheck: 163 roadmaps, 1095 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` unchanged; elaborated with exit 0 and three `sorry` warnings only. No declaration added, removed or restated.
- Record: 6 layers at the merge base, all kept with their ids and titles; no heading or item removed. Fingerprints: §§5.1 and 5.5 both recorded `editorial`; neither paragraph adds a hypothesis, a conclusion or a target, so the kind is right as the text stands (see R01 for the alternative repair). `core = true` present. No change outside the folder beyond the pull request's own other roadmap and its fingerprint record.
- Pull request text: the description's account of this folder (the two cross-references, the `editorial` record, that the §5.1 generalisation is not in the commit) agrees with the head.
- Filed text: none found.

Overlap check: read FusionCategoriesOverArbitraryFields (this pull request) and TannakianCategories §4.1 in full for the shared objects, and searched ConcreteFusionCategories, FusionExtensionsAndBrauerPicard and BraidedFusionAndModularData on `main` for scalar extension and semilinear actions (nothing shared); BraidedFusionWittAndCores and FiniteTypeAVOARealization as in the previous review. Scalar extension of tensor categories in the Tannakian sense: TannakianCategories §4.1. The scalar extension `D_L` with its universal property: this roadmap's §5.1 on `main`, declared undecided by the change (R01). The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 added passages compared with 1 source (EGa §3.1 and Example 3.10), none shared; the change adds no locator and no layer, so the share and the arrangement stand as in the previous review (EGa the largest share in Layer 5; arrangement independent).

Research link: Layer 5 is the descent and forms theory of Etingof–Gelaki (IMRN 2012) §3, Propositions 3.5 and 3.8, used there to classify forms and fields of definition of fusion categories; its Tannakian case is the descent of Deligne–Milne as TannakianCategories §4.3 states it. Rests on the README's locator lines and the EGa text read.

Scope: mainstream mathematics — the new layer states the Galois descent and forms theory of Etingof–Gelaki, IMRN 2012 no. 13, 3040–3063 (Crossref-verified, DOI 10.1093/imrn/rnr119), with abelian-category descent as in Sosna, Appl. Categ. Structures 22 (2014) (Crossref-verified); no notion is the author's own.

## Not verifiable

- The published IMRN text of EGa was not read; the locators are those of arXiv v2, which the README names.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
