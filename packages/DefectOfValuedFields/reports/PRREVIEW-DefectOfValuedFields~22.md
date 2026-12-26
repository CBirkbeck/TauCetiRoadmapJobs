# Review of DefectOfValuedFields (pull request #9181 at 2a39658)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The pull-request description accurately accounts for its additions and unchanged Lean file, and the earlier repair of §8.5 still holds. There are no small corrections and two carried format notes on text outside this pull request's change; the three deferred points remain on record, with nothing new for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands
- D03 — stands

## N01 — Untouched text: §5.6's Check could identify the assertions it refers to more explicitly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1125–1128, “the second assertion of the second bullet” refers to §3.3, and “§5.6, Checks” refers to the preceding computation at lines 1118–1122. A separate pull request could make those pointers explicit.

## N02 — Untouched text: §1.5's Checks do not distinguish multiplication by the residual defect from omitting it

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, both residual defects are `1`. A separate pull request could add the composite valuation on `k₀((π))` over a henselian `k₀` with an immediate defect extension of degree `p`: then `d′ = 1`, `d̄ = p` and `d = p`.

## Previous findings

- R01 — repaired: §8.5, lines 1623–1628, still attributes the equivalence to the supplier's clause (c), interpreted using §8.1; its finite-transcendence-degree and trivial-base-valuation hypotheses cover the use.
- C01 — not repaired: deferred (D03).
- N01 — not repaired: §5.6, lines 1125–1128, is unchanged; the optional clarification is carried as N01 above.
- N02 — not repaired: §1.5, lines 384–386, is unchanged; the suggested discriminating Check is carried as N02 above.
- Earlier deferred points — not repaired: deferred (D01), (D02).

## Verified sound

| Statement | Instances tried | Claimed side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.5, comparison cited in the description | `F = 𝔽₃(s,t)`, lexicographic valuation, `v(s)=(1,0)`, `v(t)=(0,1)` | Without transcendence defect iff graded transcendence degree equals `2` | `Γ=ℤ²`, `κ=𝔽₃`; `2=2+0`; `gr=𝔽₃[S±¹,T±¹]` has transcendence degree `2` | both sides true | none |
| §2.7(a), valuation-independent p-monomials cited in the description | `𝔽₂(t)`, t-adic; families `(t)` and `(1+t)` | valuation independence iff symbol p-independence | `(t)`: even/odd values cannot cancel; symbol `T` p-independent. `(1+t)`: `v((1+t)+1)=1>0`; symbol `1` satisfies `1+1=0` | both directions agree | none |

The rows for untouched statements stand as in the previous review, of `776b120`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | LocalFieldsRamificationPartII §5.7(a) | yes, README lines 1400–1412 at this head | yes: principal symbols and homogeneous pieces as residue-field lines | supplier updates leave these clauses unchanged |
| 2.7 | DerivedDeRhamCohomology §0.23 | yes, README lines 296–308 | yes: p-monomials form a basis over p-th powers | the supplier's changes are in §0.27, not this interface |
| 8.5 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations*, clause (c) | yes, §5.7(c), README lines 1402–1405 at #9170 | yes: graded transcendence-degree formula and Abhyankar equality criterion | the description names #9170 first; coordination remains D01–D02 |

- Changes: 0 folder lines since `776b120`; against the merge base, 107 README insertions, no deletion, no removed or retitled layer, and no Lean change; `metadata.toml` retains `core = true`.
- Sources: 1 locator reopened, K10b §1.2, equation (1.2) and its following definition, printed p. 2; no seeded target changes in this round.
- Library: 1 declaration reopened, `AddMonoidAlgebra.gaussNorm_mul`, `TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean:219`; its newly cited special case does not change the interface consumed here.
- Supplier citations: 3 interfaces reopened above; the broader ownership and signature audits of `776b120` stand.
- Automatic checks: the targeted build and supplier-gap check passed at this head; the two outside-folder reports are set aside below. Rerun output: `depcheck: 159 roadmaps, 916 edges, 0 problem(s)`; `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborated again successfully, with 15 `sorry` warnings and no other warning; no changed signature requires a new binder or one-tactic probe.
- Fingerprints and description: seven Layer 2 transitions remain editorial; five Layer 8 transitions remain unclassified (D03). The description names both additions, supplier/consumer entries, unchanged Lean, and shared-folder order; no discrepancy for this folder. No changed file lies outside the five declared roadmap folders and their record.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (this head and #9170), LocalUniformization (main), and GaloisCharacterizationOfPadicallyClosedFields (main); graded valuation rings and their transcendence-degree comparison belong to LocalFieldsRamificationPartII; transcendence defect and henselianity of composite valuations belong here; local uniformization belongs to LocalUniformization. No changed interface creates a second owner; the previous broader audit stands.

Source independence: changed passages only; 0 changed folder passages, hence 0 new wording comparisons; the reopened K10b definition supports the retained comparison. Largest share remains K10a, 75 of 328 source-key mentions as previously counted; no layer changed, so arrangement was not compared again.

Research link: the additions connect valuation independence (Blaszczok–Cubides Kovacsics–Kuhlmann, 2020) and Delon's inseparable-defect criterion (Kuhlmann, 2010, Theorem 3.5) to the Abhyankar equality used in local uniformization. This follows from the README's Summary, §§0.3, 2.5 and 8.1, and the opened sources BCK Proposition 3.1 and K10b §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Presence and numbering of the supplier additions after the shared-folder rebase are not tested; D01–D02 retain that coordination.
- The unchanged Scope and Research link lines are carried from the previous report; the external formal development named there was not reopened.

Automatic checks set aside as false positives: the rule restricting changes to the roadmaps carried by this pull request flagged the README and Suggested.lean of SaturationAndQuantifierElimination, although that roadmap is explicitly included in this pull request and reviewed separately.

## Source issues

- none

## For the human reviewers

- none
