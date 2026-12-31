# Review of DefectOfValuedFields (pull request #9170 at c21305b)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the folder is unchanged since `0d7bd27`. The description now correctly counts both section-id collisions, repairing the previous C01. One small correction and three format notes remain, all carried from the previous review; the earlier adaptation and licence question remains for human review.

## C01 — Untouched text: README's Tau Ceti contract names the old convex-subgroup module

The supplier path in `TauCetiRoadmap/DefectOfValuedFields/README.md`, line 1975, leads to no file at the pin: it says `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`, while `TauCeti.ConvexSubgroup` is declared in `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`, line 90. Correct that path in a separate pull request; this line belongs to the base text.

## N01 — The dependency names an entire layer for one p-basis section

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1602–1604, the dependency names DerivedDeRhamCohomology Layer 0 and the p-basis section's title. Once shared-folder numbering is settled, citing §0.29 would identify the actual prerequisite.

## N02 — Untouched text: README §5.6 has ambiguous Check references

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1059–1063, “the second assertion of the second bullet” and “§5.6, Checks” would read more clearly as “§3.3's second bullet” and “the earlier Check of this section”; for a separate pull request.

## N03 — Untouched text: README §1.5's Checks do not distinguish the residual defect factor

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 383–386, both Checks have residual defect 1. A composite-valuation example with coarse defect 1 and residual defect p would distinguish that factor; for a separate pull request.

## Previous findings

The review of `0d7bd27` had no R findings. Its other remarks are accounted for as follows:

- C01 — repaired: the description now says “Two of the ids added here” and names DefectOfValuedFields §8.5 and LocalFieldsRamificationPartII §5.7.
- C02 — not repaired: README line 1975 still names `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`; carried as C01, for a separate pull request.
- N01 — not repaired: §8.5 still cites DerivedDeRhamCohomology Layer 0 with the p-basis section's title; carried as N01.
- N02 — not repaired: §5.6's two Check references are unchanged; carried as N02, for a separate pull request.
- N03 — not repaired: §1.5's two Checks still have residual defect 1; carried as N03, for a separate pull request.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.5(b), valuation p-bases and transcendence defect, named in the description | k=𝔽₂, K=k(t), t-adic; x=(t), c=(t,1) | Orthogonal p-basis; N=trdeg=rr+residue trdeg | ord(t²+t)=1=min(2,1); [K:K²]=2=2·1; N=1=1+0 | Both conditions true; count 1 | none |

The rows for untouched statements stand as in the previous review, of `0d7bd27`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | DerivedDeRhamCohomology §0.23 | yes, README line 296, also on main | yes | finite p-bases and p-degree |
| 8.5 | DerivedDeRhamCohomology Layer 0, p-bases of fields | yes, §0.29, README line 474 | yes | clause (c) gives the count over a perfect field; title citation survives numbering |
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, README line 1341, also on main | yes | Abhyankar inequality; unchanged by this round's §5.7 edits |
| 8.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, README line 1461, also on main | yes | valuation p-basis comparison only |

- Incremental change: 0 lines; against the merge base, 94 insertions and 0 deletions, one section and two Lean declarations added; no layer or item removed.
- Source locators newly checked: 0; no changed mathematical passage intersects the seeded sample. Scope, research-link evidence and the earlier source audit are carried forward.
- Pinned declarations opened: `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`, line 99), `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`, line 90).
- Signatures: the two elaborated §8.5 declarations retain prime characteristic, perfectness, finite generation and the valuation-ring containment hypothesis where required; no binder or signature changed.
- Citations: four supplier references above and ResolutionInPositiveCharacteristicPartIII §2.3 resolved; its use of §8.5(b),(c) agrees with the consumer entry.
- Automatic checks: the targeted build, dependency check, section check and supplier-gap check passed at this head; independent direct elaboration passed with 16 `sorry` warnings and no other warning or error. Independent dependency and section outputs follow.
- Pull-request text: its supplier-additions paragraph matches the section, declarations, consumer entry, p-basis contract and import; the repaired collision count agrees with #9181's distinct §8.5 at line 1620. No new correction. No changes outside the four named folders and their fingerprint record; `core = true`; no fingerprint classification for this folder is needed.
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1127 edges, 0 problem(s)
sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: the previous scope audit of LocalFieldsRamificationPartII, LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields, AxKochenErshov and PadicDifferentialEquationsAndRigidCohomology stands; no object was added this round. Re-read LocalFieldsRamificationPartII's Abhyankar inequality and PadicDifferentialEquationsAndRigidCohomology's valuation p-basis comparison. The general §8.5 criterion remains owned here. At #9181, §2.7 cites this criterion by title and its §8.5 has different content: the second to merge renumbers its addition and its citations, as the description now records.

Source independence: changed passages only; 0 roadmap passages changed, so 0 fresh source comparisons. The previous audit stands (largest share K10a, 74 of 300 source-key mentions before the bibliography); no layer added, removed or reordered, so the arrangement comparison stands.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization, developed by Knaf–Kuhlmann (2005, 2009). The added p-basis criterion supplies ResolutionInPositiveCharacteristicPartIII §2.3 toward resolution in positive characteristic; the equivalent formal theorem is in openai/math `OrthogonalPBasis.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The settled uncertified sources (Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14) remain uncertified; no source was reopened in this zero-line re-review.
- The other three folders have reviews of their own; their text was checked here only for its effect on this folder and the description's claims about it.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside this folder reported DerivedDeRhamCohomology's two files because its addition uses §0.29 rather than §0.28; that folder is expressly part of this pull request and has its own review. This folder cites the addition by layer and title, so its citation is unaffected.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 477–479 share the quantifiers, binders `c`, `e` and term-versus-sum formula with [openai/math, OrthogonalPMonomials.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean), declaration `OrthogonalPMonomials`, at `25d68c0`. The earlier question about adaptation and licence remains for human review.
