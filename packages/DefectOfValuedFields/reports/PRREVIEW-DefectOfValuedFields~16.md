# Review of DefectOfValuedFields (pull request #9170 at 73c8dcc)
**Verdict:** accepted

**Summary.** The three added lines correctly identify the consumer of §§8.1 and 8.5; no finding remains. There are no small corrections and three retained format notes, two about untouched text for a separate pull request. The folder is ready for human final approval; the earlier adaptation and licence question remains for the human reviewers.

## N01 — The dependency names an entire layer for one p-basis section

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1603–1604, “DerivedDeRhamCohomology Layer 0” includes unrelated cotangent-complex targets. The parenthetical title identifies §0.27(c) at this head; once the shared-folder numbering is settled, citing that section's final id would express the actual prerequisite.

## N02 — Untouched text: README §5.6 has ambiguous Check references

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1059–1063, under “Checks for §3.3”, “the second assertion of the second bullet” and “§5.6, Checks” would read more clearly as “§3.3's second bullet” and “the earlier Check of this section”. This is a note for a separate pull request.

## N03 — Untouched text: README §1.5's Checks do not distinguish the residual defect factor

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 383–386, both Checks have residual defect 1. A further Check could use a henselian `k₀` with an immediate degree-p defect extension `k₀(ϑ)`, and `k₀((π))(ϑ)/k₀((π))` with the composite valuation: coarse defect 1, residual defect p, total defect p. This is a note for a separate pull request.

## Previous findings

- R01 — repaired: the previously repaired residue-degree argument still applies the finite-generation theorem to `L = k(ȳ)`, not to the possibly non-finitely-generated residue field (README lines 1593–1597). This update changes neither the argument nor its hypotheses.
- N01 — not repaired: the Needs paragraph still cites DerivedDeRhamCohomology Layer 0 with a descriptive title (lines 1603–1604); retained above as a format note.
- N02 — not repaired: the two ambiguous references remain in §5.6's Checks (lines 1059–1063); retained above for a separate pull request.
- N03 — not repaired: §1.5's Checks still have residual defect 1 (lines 383–386); retained above for a separate pull request.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.1 as consumed in §1.2 | K = 𝔽₂(t), t-adic and trivial valuations | Abhyankar equality rr + residue trdeg = trdeg K | t-adic: 1+0=1; trivial: 0+1=1; graded transcendence degree 1 in both | matches the cited consumer | none |
| §8.5(b) as consumed in §2.3 | K = 𝔽₃(t), v = −ord_t | orthogonal p-basis exists, length n | basis (t), n=1; term log values −3 ord(c_e)−e distinct modulo 3; sum value equals maximum | sign translation and count agree | none |
| §8.5(c) as consumed in §2.3 | A = 𝔽₃[t⁻¹], x=t, a=t⁻¹ | a³x lies in A and remains a valuation p-basis | a³x=t⁻²; monomial orders 0,−2,−4 distinct modulo 3 | basis can be placed in the specified model | none |

Untouched statement rows stand as in the previous review of `09aa2c4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ResolutionInPositiveCharacteristicPartIII §1.2 | yes, README lines 131–155 | yes | Its (a) and Needs cite DefectOfValuedFields §8.1 for equality. |
| Downstream consumers | ResolutionInPositiveCharacteristicPartIII §2.3 | yes, README lines 400–420 | yes | Its Needs and route explicitly use §§8.1 and 8.5(b)–(c), including the length and placement in A. |

- Sources: 2 supporting locators reopened, K10b Lemma 2.5 and Corollary 2.6 (printed pp. 5–6); no source or locator is added by the change.
- Cross-roadmap references: both consumer sections resolved at this head; §8.5 and its unchanged Lean predicate and theorem reread. No Lean declaration changed, so the earlier binder and padding checks stand.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; no false positive was set aside.
- Independent verification: targeted build and direct Lean elaboration passed, each with 16 `sorry` warnings and no other warning; dependency and section output below.
- Record and scope: 3 README insertions only since the preceding review; no new target, layer or source; no changed fingerprint; `core = true`; no changes outside the four authorized roadmap folders.
- Pull-request text: the description explicitly records the downstream-consumer entries and still describes this folder's additive change accurately.
- Filed text: none found.

Independent check output:

```text
depcheck: 153 roadmaps, 795 edges, 0 problem(s)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: the previous audit of LocalFieldsRamificationPartII, LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields and PadicDifferentialEquationsAndRigidCohomology stands; this change adds no owned object. ResolutionInPositiveCharacteristicPartIII §§1.2 and 2.3 were reread: DefectOfValuedFields owns the criterion, and the consumer cites it. The description still orders the shared-folder collision with #9181 after this pull request.

Source independence: changed passages only; 1 added paragraph compared with the 2 cited consumer sections and the 2 supporting K10b locators; no copied source expression or reuse. The previous count remains K10a, 74 of 300 source-key mentions before the bibliography. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization, developed by Knaf–Kuhlmann (2005, 2009). The added p-basis criterion supplies ResolutionInPositiveCharacteristicPartIII §2.3 toward resolution in positive characteristic; the equivalent formal theorem is in openai/math `OrthogonalPBasis.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Settled uncertified sources Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 were not reopened; the added paragraph cites none directly.
- The carried scope and research-link evidence was not re-investigated. Unchanged sample targets and Lean signatures retain their previous review; the other three folders receive separate reviews.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 477–479 share the quantifiers, binders `c`, `e` and term-versus-sum formula with [openai/math, OrthogonalPMonomials.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean), declaration `OrthogonalPMonomials`, at `25d68c0`. The earlier question about adaptation and licence remains for human review.
