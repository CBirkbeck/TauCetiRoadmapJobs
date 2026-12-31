# Review of DerivedDeRhamCohomology (pull request #9170 at c21305b)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0d7bd27`, so this round checked the pull request's title and description against the head, the earlier remarks, the automatic checks and the elaboration. Accepted: no finding. The description's stale dependency phrase is repaired and the description agrees with this head; one small correction remains, on text the pull request does not touch, and there are no format notes. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: README §0.23 and `Suggested.lean` lines 63 and 73 still present results the library proves as open targets

An implementer reading §0.23 is sent to prove results the pinned Tau Ceti already has. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, §0.23 (line 318) says “The second states the finite p-basis theorem and the third the finiteness criterion with the rank formula in `Suggested.lean`”, and `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` there (lines 63 and 73) still end in `sorry`. `TauCeti/RingTheory/Kaehler/PBasis.lean` has `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`, and `TauCeti/FieldTheory/Frobenius/PBasis.lean` has `TauCeti.isPBasis_iff_fintype`, which identifies the finite-family predicate used here.

This pull request neither changes nor affects that text, so it is for a separate pull request: keep §0.23's statements, name the declarations on an *In Tau Ceti:* line, and drop the two admitted restatements from `Suggested.lean`.

## Previous findings

The previous report had no finding; its two small corrections:

- C01 — repaired: the description now reads “LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields, JetSchemesAndArcSpaces and ResolutionInPositiveCharacteristicPartV, all on main”; all five folders are on `main`.
- C02 — not repaired, in text the pull request does not touch: §0.23 and the two admitted declarations stand as before. Written again as C01 above, for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.29(a), cited by the description and by ResolutionInPositiveCharacteristicPartIII §2.4 | `K=𝔽₂(s,t)`, `x=(s,t)`, `y=(s+t, st)` | rows `(1,1)`, `(t,s)`; `det=s+t≠0`; `s,t` roots of separable `X²+(s+t)X+st`, so `K=K²(y)`, `[K:K²]=4`: p-basis | both sides true | none |
| 0.29(a), negative control | same `K`, `y=(s+t, s²+t²)` | second row `(0,0)`, `det=0`; `y₂=y₁²∈K²`, so `[K²(y):K²]≤2<4` | both sides false | none |
| 0.29(c), cited by the description for DefectOfValuedFields §8.5 | `K=k(s,t)`, `k` perfect, `p=2` | p-basis `(s,t)` has `2` members; `trdeg(K/k)=2`; `(s+t,st)` is a transcendence basis with `K` separable of degree `2` over it | count and equivalence agree | none |

The rows for the untouched statements stand as in the previous review, of `0d7bd27`.

No section of the folder changed, so no changed section cites another roadmap; the citation table of the previous review stands.

- Change since `0d7bd27`: 0 lines in the folder; outside it, `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md` and `Suggested.lean` (the pull request's own supplier addition, reviewed separately). Changes outside the four named folders and the named fingerprint record: none. No unit of this folder changes fingerprint; `core = true` present.
- Title and description against the head: 14 statements checked. The added heading §0.29 and the three added declarations are as described; `main` has §0.27 and no §0.28, #9181's head has §0.28 *p-bases of rings*, #9143's head has its own §0.27; the two consumer entries (ResolutionInPositiveCharacteristicPartIII §§2.1, 2.4, 3.2, 4.1 and DefectOfValuedFields §8.5) are in the README; the declarations named for LocalFieldsRamificationPartII (`Valuation.gauss`, `Valuation.gaussRatFunc`, `Valuation.eq_gaussRatFunc_iff`, `valueGroup_eq_sup_zpowers_of_gauss`, clause (e)) are at this head and at the pin; the merge order lists ResolutionInPositiveCharacteristicPartIII directly before PartII. No sentence contradicted.
- Seeded sample: none of the 15 targets lies in a changed passage (there is none).
- Pinned declarations opened: `TauCeti/RingTheory/Kaehler/PBasis.lean` (`IsPBasis.kaehlerBasis`, `IsPBasis.derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`, `finiteDimensional_kaehlerDifferential_iff`, `finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`), `TauCeti/FieldTheory/Frobenius/PBasis.lean` (`isPBasis_iff_fintype`), `TauCeti/RingTheory/Polynomial/Gauss/Valuation/RatFunc.lean` (`gaussRatFunc`, `eq_gaussRatFunc_iff`).
- Automatic checks: all passed. Run again here: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with 14 `sorry` warnings and nothing else.
- Overlaps: #9181 and #9143 conflict with this pull request in this folder; the description states the order (this one first, #9181 rebased, #9143 takes the next free id). No id cited is dropped by an open pull request, and this pull request drops none.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology, PrismaticCohomologyPartII; nothing shared (no change since the previous review, whose owners stand: cotangent and derived-module algebra in DerivedModuleAlgebra, derived de Rham and PD envelopes here, crystalline comparisons in CrystallineCohomology, prismatic constructions in PrismaticCohomology and PartII).

Source independence: changed passages only; the folder has no changed passage, so no passage was compared in this round (the previous review compared 8 passages with 2 Stacks chapters, none shared); largest share Bhatt12, 54 of 174 citation groups; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's overview and Bhatt (2012), §1.2, place the derived de Rham and period targets in the crystalline and semistable comparison programme. The addition supplies characteristic-p field coordinates, formal shifts and separating bases to the explicitly named valuation and resolution consumers; it starts from p-bases and Kähler differentials already at the pins.

Scope: mainstream mathematics — the addition is characteristic-p field theory from Matsumura, *Commutative Ring Theory* (Cambridge University Press, 1987; corrected paperback 1989), §26, and Stacks Tag 07P2. The [publisher's catalogue](https://www.cambridge.org/core/books/commutative-ring-theory/02819830750568B06C16E6199F3562C1) verifies the venue. No cited source author matches CBirkbeck; the addition develops existing p-basis theory for named consumers.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, §26: no legal full text was found by the previous review, and nothing in this round depends on it.

## Source issues

- **Misprint** in StacksPBasis at Tag 07P2, Lemma 15.48.2, proof, printed p.119: the source says `L(x)` is presented by `zᵖ−x`, although `x` is outside `L`; it should be `L[z]/(zᵖ−xᵖ)` with `z↦x`; affects the proof.

## Filed text

Filed text: none found.

## For the human reviewers

- none
