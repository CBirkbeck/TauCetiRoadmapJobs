# Review of DefectOfValuedFields (pull request #9181 at 9dfa4a8)
**Verdict:** accepted

**Summary.** Accepted: the import update preserves the statements and elaborates successfully, and the earlier §8.5 repair remains valid. There is one small correction and two carried format notes, all concerning inherited text for a separate pull request; none blocks acceptance. D03 is resolved, D01–D02 remain deferred, and no new decision is requested of the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands
- D03 — resolved: the five Layer 8 fingerprint destinations now classify correctly as editorial; the stale DerivedDeRhamCohomology §0.27 references are absent from the record.

## C01 — Untouched text: README supplier contracts, line 2002, name the former convex-subgroup module

The file pointer in `TauCetiRoadmap/DefectOfValuedFields/README.md`, line 2002, no longer resolves at the pin. `TauCeti.ConvexSubgroup` is defined in `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`, line 90, which `Suggested.lean` now imports. A separate pull request should update that path; the declaration and mathematical contract are unchanged.

## N01 — Untouched text: §5.6's Check could identify the assertions it refers to more explicitly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1125–1128, “the second assertion of the second bullet” refers to §3.3, and “§5.6, Checks” refers to the preceding computation at lines 1118–1122. A separate pull request could make those pointers explicit.

## N02 — Untouched text: §1.5's Checks do not distinguish multiplication by the residual defect from omitting it

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, both residual defects are `1`. A separate pull request could add the composite valuation on `k₀((π))` over a henselian `k₀` with an immediate defect extension of degree `p`: then `d′ = 1`, `d̄ = p` and `d = p`.

## Previous findings

- R01 — repaired: §8.5, lines 1623–1628, still invokes the supplier's clause (c) with finite transcendence degree and trivial base valuation; the supplier retains that formula and equality criterion.
- C01 — repaired: the fingerprint record now classifies all five Layer 8 transitions as editorial and contains no stale §0.27 reference; D03 is resolved.
- N01 — not repaired: §5.6, lines 1125–1128, is unchanged; the optional clarification is carried as N01.
- N02 — not repaired: §1.5, lines 384–386, is unchanged; the suggested discriminating Check is carried as N02.
- Earlier deferred points — not repaired: deferred (D01), (D02).

## Verified sound

| Statement | Instances tried | Claimed side | Computed side | Result | Change |
|---|---|---|---|---|---|
| Imported convex-subgroup carrier; C01 | Additive ℚ, H={0}; additive ℤ, H=2ℤ | H contains every point between its members | {0}: 0≤x≤0 forces x=0; 2ℤ: 0≤1≤2 but 1∉2ℤ | intended carrier retained | import path only |
| §§5.2, 5.6 quotient condition | Multiplicative ℚ and ℤ, H=⊥; α corresponds to −1 | every α<1 admits α<β<1 | ℚ: −1<−1/2<0; ℤ: no integer strictly between −1 and 0 | nondiscrete/discrete cases distinguished | none |
| §5.6 Check, N01 | p=2, n=1, c₁=t^(−1/2) | v(ϑ−c₁)=−1/4 | 2v(ϑ−c₁)=v(t^(−1/2))=−1/2 | equality holds | pointer clarification only |
| §1.5 Checks, N02 | ℚ_p((t)), adjoining √t | d=d′d̄ | degree=2, e=2, f=1; d=1=1·1; omitting d̄ also gives 1 | does not distinguish omitted factor | optional Check |
| §8.5 retained repair | F=𝔽₂(t), t-adic over 𝔽₂ | trdeg F=rr Γ+trdeg κ iff trdeg gr F=trdeg F | 1=1+0; gr F=𝔽₂[T,T⁻¹], transcendence degree 1 | both sides true | none |

The rows for untouched statements stand as in the previous review, of `2a39658`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations*, clause (c) | yes, §5.7(c), README lines 1457–1460 at #9170 | yes: graded transcendence degree and Abhyankar equality | R01 remains repaired; D01–D02 retain rebase coordination |

- Change: 2 import lines since `2a39658`; no declaration, source or layer changed. Against the merge base: 107 README insertions only; `core = true` remains.
- Sources: reopened KR23 Lemma 2.1 and Proposition 3.7(2)–(3); these support the convex-subgroup condition used by the affected import's consumers.
- Library: opened `TauCeti.ConvexSubgroup`, `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean:90`, its membership instances and convexity law; compared the two directly dependent elaborated signatures with §§5.2 and 5.6, with no lost hypothesis.
- Supplier: one retained-repair citation reopened, as above; no new supplier citation or ownership target in the incremental diff.
- Automatic checks: the worker's targeted build and supplier-gap check passed; outside-folder reports are set aside below. Rerun: `depcheck: 160 roadmaps, 1127 edges, 0 problem(s)`; `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` passed with 15 `sorry` warnings and no other warning; no theorem changed or requires a new one-tactic probe.
- Fingerprints and description: all 12 transitions of this folder classify as editorial; only dependencies for the new sections were appended. The description correctly describes the base-relative change: the import migration is also on main, leaving no Lean diff. No change lies outside the five declared folders and their record.
- Filed text: none found.

Overlap check: reopened LocalFieldsRamificationPartII at #9170, which owns the graded-ring comparison used by §8.5. The prior scope audit of LocalUniformization and GaloisCharacterizationOfPadicallyClosedFields stands; the import update adds no mathematical object or competing owner.

Source independence: changed passages only; one import path, no changed source-derived prose, so 0 new wording comparisons. Largest share remains K10a, 75 of 328 source-key mentions as previously counted; no layer changed, so arrangement was not compared again.

Research link: the additions connect valuation independence (Blaszczok–Cubides Kovacsics–Kuhlmann, 2020) and Delon's inseparable-defect criterion (Kuhlmann, 2010, Theorem 3.5) to the Abhyankar equality used in local uniformization. This follows from the README's Summary, §§0.3, 2.5 and 8.1, and the opened sources BCK Proposition 3.1 and K10b §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Presence and numbering of supplier additions after the shared-folder rebase are not tested; D01–D02 retain that coordination.
- The unchanged Scope and Research link lines are carried from the previous report; the external formal development named there was not reopened.

Automatic checks set aside as false positives: the rule restricting changes to the roadmaps carried by this pull request flagged the README and Suggested.lean of SaturationAndQuantifierElimination, although that roadmap is explicitly included in this pull request and reviewed separately.

## Source issues

- **Misprint** in KR23 at Lemma 2.1, proof of the forward implication, arXiv v5 p. 10: the source puts positive α/2 between the two cuts; it should be −α/2, as the preceding sentence explains; affects the proof.

## For the human reviewers

- none
