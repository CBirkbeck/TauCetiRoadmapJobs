# Review of CharacteristicClasses (pull request #5314 at 26cc846)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `d35dedd`, together with the pull request's title and description read against this head. The one change, a scope sentence opening §5a.8, repairs the earlier small correction on the coefficient field and is true: §5a.8 is graded algebra over an arbitrary field, and the only compact-group object it touches is the invariant-polynomial algebra of §5a.2, which lives over ℚ or ℝ. The title and description agree with the folder's change (two new units, §5a.8 and §6.6, 121 insertions and no deletion, no Lean declaration changed). No finding; one small correction and one format note are carried over from the earlier review, both in text this change does not touch and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: C2.1 (line 1102) names `TauCeti.exists_isThomClass_of_compactSpace`, which the pinned Tau Ceti does not declare

A reader looking for the mod 2 existence result finds nothing under that name. The pinned declaration is `TauCeti.exists_isThomClass_of_two_eq_zero` (cited at the pin in `TauCeti/Topology/VectorBundle/EulerClass.lean` and `TauCeti/Topology/VectorBundle/Thom/Moebius.lean`): a Thom class without an orientation whenever 2=0 in the coefficient ring. The sentence at line 1102 gives the result a compact base and "a coefficient ring with a single unit" instead. In a separate pull request, name the pinned declaration with its own hypotheses.

## N01 — The supplier-table row for C5a.8 (line 3557) names no declaration and points to §5a.8 instead

The sentence under the table says "Every declaration named in this table is consumed"; listing the Tau Ceti and Mathlib names in the row would let the table be read on its own.

## Previous findings

The review of `d35dedd` had no finding (no R-numbered remark). Its other remarks:

- C01 (§5a.8's field against C5a's ℚ/ℝ convention) — repaired: "Unlike the rest of C5a, this section is graded algebra over an arbitrary field k, characteristic two included; a compact group enters it only through the invariant-polynomial algebra of §5a.2, where k is ℚ or ℝ."
- C02 (undeclared Thom-class name in C2.1) — not repaired: line 1102 still reads `TauCeti.exists_isThomClass_of_compactSpace`; untouched text, carried as C01 above.
- N01 (supplier-table row without names) — not repaired: line 3557 unchanged; carried as N01 above.

## Verified sound

The diff changes no statement; the rows are for the new sentence and the statements it qualifies.

| statement | instances tried | values computed (README / independent) | result | change |
| --- | --- | --- | --- | --- |
| New sentence: §5a.8 holds over every field, characteristic two included | 𝔽₂, V=⟨x,y⟩ in degree 1; 𝔽₃, V=⟨x₁⟩; ℚ, V=⟨x₃⟩ | A₊=⟨x,y,xy⟩, A₊·A₊=⟨xy⟩, Q=V (dim 2); A₊=⟨x₁⟩, A₊²=0, Q=k·x₁; Q=ℚ·x₃ | true | none |
| New sentence: the compact group enters only through I of §5a.2, with k=ℚ or ℝ | SU(2); U(2); U(1) | I=ℝ[det], QI=ℝ·det in weight 4; ⟨tr²,det⟩/⟨tr²⟩ of dimension 1; §5a.2 builds I on `X*(T)⊗ℚ` and its real scalar change, no other field | true | none |
| New sentence against C5a's opening ("coefficients Q or R"; positive characteristic not inferred) | Λ(V) over 𝔽₂ versus the free graded-commutative basis at the pin | §5a.8's all-characteristic claim concerns Λ(V) only (x²=0 imposed); the pinned basis comparison is invoked "where 2 is invertible" | no conflict once the section declares its exception | none |
| §5a.8 Checks, re-evaluated under the new opening | Λ(x₃,x₅); k[u], \|u\|=2; tensor algebra on x, \|x\|=1 | A⁸=k·x₃x₅, Q⁸=0, Q³=Q⁵=k; Q²=k·u, Q⁴=0, u²≠0; 2x²=0 forces char 2, Q¹=k·x | hold over every k | none |
| Dependencies line and consumer line for C5a.8 | read against the new opening | "C5a.8 consumes … and C5a.2"; BorelRegulators §4.1 on `main` asks for the graded augmentation quotient and names C5a.2's quotient as the same construction | consistent | none |

The rows of the earlier review for untouched statements (§6.6 and the rest of §5a.8) stand as in the previous review, of `d35dedd`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5a.8 | no other roadmap (§5a.2 of this roadmap only) | yes | yes | §5a.2 constructs I, I₊ and QI=I₊/(I₊)² with rational structure and real scalar change, which is what the new sentence asserts |

- Changed passage: 4 lines added, 1 line rewritten, all inside the unit §5a.8 that this pull request adds; against `main` the folder still shows 121 insertions and 0 deletions, 2 headings added, no layer removed or retitled, no Lean declaration changed.
- Library names: `TauCeti.exists_isThomClass_of_two_eq_zero` found at the pin; `exists_isThomClass_of_compactSpace` found nowhere in the pinned Tau Ceti (C01). The declarations §5a.8 names were opened in the previous review and the change touches none.
- Cross-roadmap: BorelRegulators on `main` still carries its two tokens for these units (§§2.1 and 4.1 needs lines), as the description's "tokens kept" says.
- Pull request text against this head: the title and the description's sentences on this folder (the table row "CharacteristicClasses | §5a.8, §6.6 | BorelRegulators (tokens kept)", "19 new units in 5 supplier roadmaps" = 7+2+6+2+2, "No existing statement of a supplier is moved or renumbered", the row declining BorelRegulators' Serre-comparison request as outside C5a's compact-group scope, the named `TauCeti.Indecomposables`) agree with the head; the scope sentence added since `d35dedd` lies inside a unit the description already announces, so nothing is left unstated.
- Automatic checks: all passed on this head (one note on the form of the import header, not a remark). A rerun that was not told of the pull request's nine other roadmap folders reports those as changes outside this folder; they are the pull request's own, each reviewed separately, and nothing else outside the ten folders changes.
- Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CharacteristicClasses/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else; the file is unchanged.
- Seeded sample: none of the sampled targets falls in the changed passage; §5a.2, which the new sentence cites, was re-read in full.

Overlap check: read TopologicalKTheory, AlgebraicTopology, TangentialBordism; nothing shared (as in the previous review; the change adds no object). The other open pull requests listed as changing this roadmap conflict only in other folders, and the description states the order for this one.

Source independence: changed passages only; 1 passage (the new opening sentence of §5a.8) compared with 0 sources, since it cites none and is scope commentary of the roadmap's own; largest share of the README's locators: dupont-ccc (uncertified, text not held), by the earlier count about 12 of 70; contents not compared, since the change adds, removes and reorders no layer.

Research link: C6's Chern character and Riemann–Roch statements are those of Atiyah–Hirzebruch (1959); C2.4a is Thom (1954). The new §6.6 fixes the normalization BorelRegulators uses for Borel's regulator (Borel 1977; Burgos 2002, Proposition 9.22, as that roadmap cites them). Rests on the README's references and BorelRegulators' citations.

## Not verifiable

- dupont-ccc, Proposition 8.3 (cited by §5a.2, which the new sentence points to): uncertified, no legal text held; not checked.

## Source issues

- none

## For the human reviewers

- none
