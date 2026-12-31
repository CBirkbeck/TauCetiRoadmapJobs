# Review of DefectOfValuedFields (pull request #9170 at 0d7bd27)
**Verdict:** accepted

**Summary.** Accepted: the one change in the folder since the review of `3420867` is the import line of `Suggested.lean`, which now names the module that holds `TauCeti.ConvexSubgroup` at the pinned Tau Ceti; the file elaborates, and the supplier sections that §8.5 rests on still state what it uses under their present ids. No finding. There are two small corrections (one on the description, one on untouched text of the README that the pin's module move makes stale) and three format notes carried over, two of them on untouched text. The earlier adaptation and licence question remains for the human reviewers.

## C01 — The description says one id added here is also added by another open pull request, but DefectOfValuedFields §8.5 is a second

A reader of that sentence alone counts one collision. The description says "One of the ids added here is also added, with other content, by other open pull requests: LocalFieldsRamificationPartII §5.7 by #8690 (ValuationsOfOrderedFields) and by #9181." At the head of #9181 (`078d2a2`), `TauCetiRoadmap/DefectOfValuedFields/README.md` still has the heading `### 8.5 Transcendence defect and the graded ring` (line 1619), other content under the id this pull request gives to *Valuation p-bases of function fields over a perfect field*. The preceding paragraph now says so in substance ("a §2.7 and a §8.5 of its own", and that the section of #9181 takes the next free id on rebase), so only the count is off.

The text that would be right: "Two of the ids added here are also added, with other content, by other open pull requests: DefectOfValuedFields §8.5 by #9181, and LocalFieldsRamificationPartII §5.7 by #8690 (ValuationsOfOrderedFields) and by #9181."

## C02 — Untouched text: the Tau Ceti contract for `TauCeti.ConvexSubgroup` names a file that the pinned library no longer has

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, under "From Tau Ceti" (line 1975), the entry reads "`TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`: the order-convex subgroups …". At the pinned Tau Ceti that path is a directory; the structure is declared in `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`, the module `Suggested.lean` now imports. A reader who opens the path given finds nothing. The line is the base branch's, not this pull request's: writing `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean` there is for a separate pull request.

## N01 — The dependency names an entire layer for one p-basis section

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1602–1604, "DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)" includes unrelated cotangent-complex targets. The section is `### 0.29` at this head; once the shared-folder numbering is settled, citing that id would express the actual prerequisite.

## N02 — Untouched text: README §5.6 has ambiguous Check references

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1059–1063, under "Checks for §3.3", "the second assertion of the second bullet" and "§5.6, Checks" would read more clearly as "§3.3's second bullet" and "the earlier Check of this section". This is a note for a separate pull request.

## N03 — Untouched text: README §1.5's Checks do not distinguish the residual defect factor

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 383–386, both Checks have residual defect 1. A further Check could use a henselian `k₀` with an immediate degree-p defect extension `k₀(ϑ)`, and `k₀((π))(ϑ)/k₀((π))` with the composite valuation: coarse defect 1, residual defect p, total defect p. This is a note for a separate pull request.

## Previous findings

The previous report (of `3420867`) had no finding (no R01). Its other remarks:

- C01 — partly repaired: the description now says #9181 adds "a §2.7 and a §8.5 of its own" and that its section "takes the next free id", but the next paragraph still counts "One of the ids added here"; written again as C01.
- N01 — not repaired: the Needs paragraph of §8.5 still cites "DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)" (lines 1602–1604); retained above.
- N02 — not repaired: the two ambiguous references remain in §5.6's Checks (lines 1059–1063); retained above, for a separate pull request.
- N03 — not repaired: §1.5's Checks still both have residual defect 1 (lines 383–386); retained above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| `not_isDependentArtinSchreier_iff`, `HasIndependentDefect` (the statements that use the changed import) | carrier `TauCeti.ConvexSubgroup (baseValueGroup K U)` at `Suggested.lean` lines 252, 277 | import `TauCeti.Algebra.Order.Group.ConvexSubgroup.Basic` | pin: `ConvexSubgroup/` holds `Basic.lean`, `Discrete.lean`, `Rank.lean`; `structure ConvexSubgroup extends Subgroup Γ` in `Basic.lean`; old `ConvexSubgroup.lean` absent; elaboration: 16 `sorry` warnings, 0 errors | agrees; statements unchanged | none |
| §8.5(a), via DerivedDeRhamCohomology clause (c) as renumbered to §0.29 | K = 𝔽₂(t), t-adic; imperfect k = 𝔽_p(s), K = k | `[K:K^p] = p^n ≥ (Γ:pΓ)·[κ:κ^p]`; p-basis has trdeg(K/k) members for perfect k | 𝔽₂(t): p-basis (t), 2 = 2¹ ≥ 2·1; imperfect: p-basis {s} has 1 member, trdeg 0, so (c) needs perfect k, as §0.29(c) states | agrees; clause (c) text identical under the new id | none |

The rows for the untouched statements stand as in the previous review, of `3420867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | DerivedDeRhamCohomology §0.23 | yes, README line 296 | yes | finite p-bases, `[K:K^p] = p^N` |
| 8.5 | DerivedDeRhamCohomology Layer 0 (section on p-bases of fields, clause (c)) | yes, now `### 0.29`, README line 474 | yes | (c): perfect k, K/k finitely generated, every p-basis has trdeg(K/k) elements; cited by title, so the renumbering from 0.27 breaks nothing here |
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, README line 1341 | yes | Abhyankar inequality, unchanged statement |

- Folder change since `3420867`: 2 lines, the import line of `Suggested.lean`; it came with the merge of the base branch, whose own `Suggested.lean` carries the same line. Against the base branch the folder still has 94 insertions and 0 deletions.
- Library declarations opened at the pin: `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`); `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`). Every other `TauCeti/….lean` path the README names exists at the pin (C02 is the one that does not).
- Cross-roadmap citations resolved: the three of §8.5 above; the DerivedDeRhamCohomology consumer entry for §8.5 (its README line 5473) names §0.23 and clause (c) of §0.29, true at this head.
- Automatic checks: the targeted build, the dependency check, the section check and the supplier-gap check passed. Independent runs: direct elaboration of `Suggested.lean` gives 16 `sorry` warnings, no error, no other warning; dependency and section output below.
- Record: no layer or item removed or retitled; no unit of this folder changes fingerprint; `core = true`; nothing changed outside the four folders the pull request owns and its fingerprint-change record.
- Pull-request text: title and description read against this head; the sentences on this folder hold (new §8.5 at the end of Layer 8, two declarations appended, consumer entry, `TauCeti.IsPBasis` contract and import), and so does "the one added here is §0.29"; C01 is the one inaccuracy.
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1127 edges, 0 problem(s)
sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: the previous audit of LocalFieldsRamificationPartII, LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields, AxKochenErshov and PadicDifferentialEquationsAndRigidCohomology stands; the change adds no object, so nothing shared is added. ResolutionInPositiveCharacteristicPartII (#9181) was read at its head: its own §8.5 collides in id only (C01): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the one changed passage is an import line, so no passage was compared anew; the previous count stands (K10a, 74 of 300 source-key mentions before the bibliography); no layer added, removed or reordered, so the arrangement comparison stands.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization, developed by Knaf–Kuhlmann (2005, 2009). The added p-basis criterion supplies ResolutionInPositiveCharacteristicPartIII §2.3 toward resolution in positive characteristic; the equivalent formal theorem is in openai/math `OrthogonalPBasis.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- No source was reopened: the changed passage is an import line and the seeded sample falls in no changed passage. The settled uncertified sources (Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14) remain uncertified.
- The carried scope and research-link evidence was not re-investigated. The other three folders of the pull request have reviews of their own; their text was read only where §8.5 cites it.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside this folder reported the section added to DerivedDeRhamCohomology as numbered 0.29 where 0.28 is the next free id; that concerns the DerivedDeRhamCohomology folder, which the pull request owns and which has a review of its own, and this folder cites that section by its layer and title, so nothing here depends on the id.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 477–479 share the quantifiers, binders `c`, `e` and term-versus-sum formula with [openai/math, OrthogonalPMonomials.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean), declaration `OrthogonalPMonomials`, at `25d68c0`. The earlier question about adaptation and licence remains for human review.
