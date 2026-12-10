# Review of FiniteLinearConstraintCertificates (pull request #4976 at 08de356)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 14 README lines changed since `a5eeb62`, all in §4.2. The supplier citation of CertifiedModularFunctionComputation §3.5 that closed a circle of citations is gone from the layer, the enclosure is now stated as a hypothesis of §4.1, and the three terms of the projection paragraph are explained where they appear; the mathematics of the changed sentences was recomputed and is correct. There are no small corrections and no format notes; the three scope questions remain for the human reviewers.

## Previous findings

- R01 — repaired: §4.2 now reads "The complex affine enclosure is a hypothesis of §4.1. An error budget of the form δ+Σ_t e_t p_t requires nonnegative parameters and must hold without a previously imposed box"; no roadmap is named in the layer.
- N01 (format note) — repaired: "rational-complex centre (each coefficient lies in ℚ+iℚ)", "fixed gauge (the normalization in which a(F) is read)", "The scalar observer is the complex quantity z(F) to which the row is applied".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 projection identity with centre coefficients in ℚ+iℚ (reworded) | a=3+4i, C=1+i, c=i, p=2 | centre 2+3i; q=1, v=0; z=3; left \|3−2\|=1; right \|Re(1+i)\|=1; complex error √2≥1 | true; uses p real | none |
| §4.2 "enclosure is a hypothesis of §4.1" | §4.1 text and `actual_relative_affine_outer` read | §4.1 supplies z_j, q, v, δ, e with Re z≥0 and the norm bound; z=(Re a:ℂ), q=Re C, v=Re c is an instance | consistent; nothing imported | none |
| §4.2 "budget δ+Σ e_t p_t requires nonnegative parameters" | δ=0, e=1, p=−1; then p=2 | p=−1: bound −1<0, no z satisfies it (hypothesis vacuous, not an enclosure); p=2: bound 2≥0 | true | none |
| §4.2 row from §4.1 hypothesis (cited by the changed text) | q=−1, v=1, δ=0, e=1/2, p=2, z=0 | 0≤Re z≤q p+v+δ+e p=0; row −(q+e)p=1≤v+δ=1; without e: 2≤1 false | true | none |
| §4.2 "a(F) with projected centre … otherwise invalid" (context of the reworded sentence) | a=i, C=0, c=i, radius 0 | projected centre 0; ‖a−0‖=1>0 | true | none |

The rows for the untouched statements stand as in the previous review, of `a5eeb62`.

- Source locators checked against the text: 0 in this round; the changed passages carry no source locator, and of the sampled sections only §4.2's neighbours (4.1, cited by the change) fall near them; checked by the computations above.
- Library declarations opened at the pin: none new; the change cites none.
- Cross-roadmap citations resolved: the changed section now cites no other roadmap (so no citation table); CertifiedModularFunctionComputation is named only under `## Downstream instances`, as "downstream instance references, not prerequisites".
- Elaborated types: the diff changes no line of `Suggested.lean`; the 21 declarations are those of `a5eeb62`.
- Dependency check output: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12 declarations).
- Automatic checks: all passed. No change outside the roadmap folder.
- Pull request text: read against this head; it describes the §4.2 projection with the retained radius, the separate nonnegativity hypothesis and the control, says no Lean declaration changes, and lists no open supplier; the head contradicts no sentence of it.

Overlap check: read CertifiedModularFunctionComputation, IntegerHullsAndChvatalGomoryCuts, ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms, ExactPenalties, FiniteAffineBoundTightening, ConvexLifting, InteriorPointMethods (as in the previous review; the change touches no ownership); the affine complex enclosure is owned by CertifiedModularFunctionComputation §3.5 and is only a hypothesis here; the outward row of §4.2 is owned by this roadmap; nothing else shared.

Source independence: changed passages only; 2 changed passages (the reworded projection paragraph and the enclosure paragraph of §4.2) compared with 0 external sources, since they cite none, and with CertifiedModularFunctionComputation §3.5, no sentence shared; largest share Kaibel2010, 1 of 1 locators; arrangement not compared again, since the diff adds, removes or reorders no layer.

Research link: none found. The README rests on Farkas' lemma (Kaibel 2010, Theorem 1) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: every one of the 12 statements of `Suggested.lean` was proved on a probe copy in at most 15 lines (earlier review; statements unchanged); no refereed source states them; the only locator is Kaibel2010 Theorem 1 (README, References).
- Scope: the text is framed as validators and supplied certificates (README §§1.1–2.2, 4.8); whether this is mathematics rather than a checker specification is yours to decide. Research link: none found.
- Scope: the pull request description credits drafting and source review to named AI tools (description, last paragraph).
