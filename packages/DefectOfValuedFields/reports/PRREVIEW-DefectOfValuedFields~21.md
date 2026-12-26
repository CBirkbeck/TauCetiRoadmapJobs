# Review of DefectOfValuedFields (pull request #9170 at 3420867)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `73c8dcc`, and the two supplier sections that §8.5 rests on still state what it uses after their repairs; no finding. There is one small correction, on the pull request's description (it leaves DefectOfValuedFields §8.5 out of its list of ids that another open pull request also adds), and three format notes carried over, two of them on untouched text. The earlier adaptation and licence question remains for the human reviewers.

## C01 — The description counts two colliding ids, but DefectOfValuedFields §8.5 is a third

A reader of the description would conclude that #9181 needs no renumbering in this folder. The description says "Two of the ids added here are also added, with other content, by other open pull requests: LocalFieldsRamificationPartII §5.7 … and DerivedDeRhamCohomology §0.27", and earlier that "DefectOfValuedFields keeps one definition of a valuation p-basis and one §8.5". At the head of #9181 (`2a39658`), `TauCetiRoadmap/DefectOfValuedFields/README.md` has a heading `### 8.5 Transcendence defect and the graded ring` (line 1619), other content under the id this pull request gives to *Valuation p-bases of function fields over a perfect field*; #9181 cites the section added here by its title, not as §8.5, and cites its own section as `DefectOfValuedFields §8.5`.

The text that would be right: "Three of the ids added here …: DefectOfValuedFields §8.5 by #9181, LocalFieldsRamificationPartII §5.7 by …", and, in the preceding paragraph, "#9181 cites the section added here by its title, so that DefectOfValuedFields keeps one definition of a valuation p-basis; its own section *Transcendence defect and the graded ring* takes the next free id after §8.5 on rebase, and its citations of it follow."

## N01 — The dependency names an entire layer for one p-basis section

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1603–1604, "DerivedDeRhamCohomology Layer 0" includes unrelated cotangent-complex targets. The parenthetical title identifies §0.27(c) at this head; once the shared-folder numbering is settled, citing that section's final id would express the actual prerequisite.

## N02 — Untouched text: README §5.6 has ambiguous Check references

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1059–1063, under "Checks for §3.3", "the second assertion of the second bullet" and "§5.6, Checks" would read more clearly as "§3.3's second bullet" and "the earlier Check of this section". This is a note for a separate pull request.

## N03 — Untouched text: README §1.5's Checks do not distinguish the residual defect factor

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 383–386, both Checks have residual defect 1. A further Check could use a henselian `k₀` with an immediate degree-p defect extension `k₀(ϑ)`, and `k₀((π))(ϑ)/k₀((π))` with the composite valuation: coarse defect 1, residual defect p, total defect p. This is a note for a separate pull request.

## Previous findings

The previous report (of `73c8dcc`) had no finding (no R01). Its format notes:

- N01 — not repaired: the Needs paragraph of §8.5 still cites "DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)" (lines 1603–1604); retained above.
- N02 — not repaired: the two ambiguous references remain in §5.6's Checks (lines 1059–1063); retained above, for a separate pull request.
- N03 — not repaired: §1.5's Checks still both have residual defect 1 (lines 383–386); retained above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.5(a), via DerivedDeRhamCohomology §0.27(c) as it stands at this head | K = 𝔽₂(t), t-adic; K = 𝔽_p(s,t) with `f ↦ ord_t f(φ,t)`; imperfect k = 𝔽_p(s), K = k | `[K:K^p] = p^n ≥ (Γ:pΓ)·[κ:κ^p]`; p-basis has trdeg(K/k) members for perfect k | 𝔽₂(t): p-basis (t), 2 = 2¹ ≥ 2·1; 𝔽_p(s,t): p² > p·1; imperfect: p-basis {s} has 1 member, trdeg 0, so (c) needs perfect k, as it states | agrees; §0.27(c) unchanged by the supplier's repair (only (b) changed) | none |
| DerivedDeRhamCohomology consumer entry for §8.5 (added since `73c8dcc`) | the three uses of clause (c) in §8.5's route | "function field, its residue field, a subfield of that residue field" | route (a): K/k; (b)⇐: κ_K/k, τ members; (b)⇒: L = k(ȳ) ⊆ κ_K, s = trdeg(L/k) | entry is true | none |

The rows for the untouched statements stand as in the previous review, of `73c8dcc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | DerivedDeRhamCohomology §0.23 | yes, README line 296 | yes | finite p-bases, `[K:K^p] = p^N`; untouched since `73c8dcc` |
| 8.5 | DerivedDeRhamCohomology Layer 0 (section on p-bases of fields, clause (c)) | yes, `### 0.27`, README line 409 | yes | (c): perfect k, K/k finitely generated, every p-basis has trdeg(K/k) elements; the repair since `73c8dcc` changed only (b) |
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, README line 1285 | yes | Abhyankar inequality; the changes since `73c8dcc` lie in §5.7, Layer 5 Dependencies, contracts and References |

- Folder change since `73c8dcc`: 0 lines (diff of the two heads on the folder is empty); the supplier changes since then were read in full for what §8.5 cites.
- Library declarations opened at the pin: `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), as imported and used by `IsValuationPBasis`; the import's module exists.
- Automatic checks: every one passed (targeted build, dependency check, section check, supplier-gap check); none set aside.
- Independent runs: direct elaboration of `Suggested.lean` gives 16 `sorry` warnings, no error, no other warning; dependency and section output below.
- Record: against the merge base the folder has 94 insertions and 0 deletions; no layer or item removed or retitled; no unit of this folder changes fingerprint; `core = true`; nothing changed outside the four folders the pull request owns.
- Pull-request text: title and description read against this head; the sentences on this folder (new section at the end of Layer 8, declarations appended, consumer entry, `TauCeti.IsPBasis` contract and import) hold; C01 is the one inaccuracy.
- Filed text: none found.

```text
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: the previous audit of LocalFieldsRamificationPartII, LocalUniformization, GaloisCharacterizationOfPadicallyClosedFields and PadicDifferentialEquationsAndRigidCohomology stands; nothing shared is added. ResolutionInPositiveCharacteristicPartII (#9181) was read at its head: it defines no second valuation p-basis (its §2.7 defers to the section added here by title); its own §8.5 collides in id only (C01): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared anew; the previous count stands (K10a, 74 of 300 source-key mentions before the bibliography); no layer added, removed or reordered, so the arrangement comparison stands.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization, developed by Knaf–Kuhlmann (2005, 2009). The added p-basis criterion supplies ResolutionInPositiveCharacteristicPartIII §2.3 toward resolution in positive characteristic; the equivalent formal theorem is in openai/math `OrthogonalPBasis.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- No source was reopened: the folder has no changed passage and the seeded sample falls in none. The settled uncertified sources (Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14) remain uncertified.
- The carried scope and research-link evidence was not re-investigated. The other three folders of the pull request have reviews of their own; their text was read only where §8.5 cites it.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 477–479 share the quantifiers, binders `c`, `e` and term-versus-sum formula with [openai/math, OrthogonalPMonomials.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean), declaration `OrthogonalPMonomials`, at `25d68c0`. The earlier question about adaptation and licence remains for human review.
