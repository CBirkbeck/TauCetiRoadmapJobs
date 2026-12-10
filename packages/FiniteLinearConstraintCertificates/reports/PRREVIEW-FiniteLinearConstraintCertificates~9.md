# Review of FiniteLinearConstraintCertificates (pull request #4976 at a5eeb62)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. This is an incremental re-review of the 25 README lines changed since `09eefd2`. The mathematics of the new real-projection paragraph and of its integer-key control in §4.2 is correct (values recomputed below), and the previous format note is applied. But the new sentence that names CertifiedModularFunctionComputation §3.5 as the supplier of the enclosure interface closes a circle of citations with that open roadmap, which cites this one in its §§3.5 and 4.8, so neither can merge first. There is also one format note; the three scope questions remain for the human reviewers.

## R01 (P2) — §4.2 now names CertifiedModularFunctionComputation §3.5 as a supplier, while that roadmap cites this one, so no merge order exists.

The new sentence of §4.2 (line 458), "CertifiedModularFunctionComputation §3.5 supplies the affine complex enclosure interface", is a supplier citation inside a layer. CertifiedModularFunctionComputation is not on main: it is an open pull request, and its README at its head cites this roadmap in its own layers (§3.5 part 4, "For rational real centers supplied to FiniteLinearConstraintCertificates §3.4, part 1"; §3.5 part 5; §4.8, which invokes the candidate-superset theorem of §4.6 here). Each README therefore cites sections of a roadmap that is not on main, and whichever merges first carries a citation that resolves nowhere; the description of this pull request now also lists that pull request as a supplier that must merge first. The sentence also contradicts this README's own account: `## Downstream instances` (lines 721–728) calls the same roadmap one of the "downstream instance references, not prerequisites", `## Exact supplier contracts` lists only Tau Ceti and Mathlib, and the *Needs:* line of §4.2 does not name it.

Nothing stated in §4.2 needs the citation: the enclosure is a hypothesis of §4.1 and of `actual_relative_affine_outer`, and the projection argument of the preceding paragraph is complete on its own. The smallest change is to state the requirement in this roadmap's own words and drop the name from the layer, for example: "The complex affine enclosure is a hypothesis. An error budget of the form δ+Σ_t e_t p_t is valid only for nonnegative parameters and must hold without a previously imposed box." The rest of the paragraph (signed keys; neither projection nor enclosure establishes integrality or nonnegativity) stands as written, and the roadmap stays named where it already is, among the downstream instances.

## N01 — Three terms of the new §4.2 paragraph are not introduced in this README.

"rational-complex centre", "scalar observer" and "fixed gauge" (lines 448–454) appear nowhere else in the text. A clause each would do: coefficients in ℚ+iℚ; the complex quantity z(F) to which the row is applied; the normalisation in which the coefficient a(F) is read.

## Previous findings

- The previous report (of `09eefd2`) had no finding (no R item). Its one other remark, for the record:
- N01 — repaired: the *Needs:* line of §4.8 now reads "is a conditional composition target; the actual-object providers are hypotheses".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 projection identity `‖z−(Σq p+v)‖=\|Re(a−(ΣC p+c))\|` | a=3+4i, C=1+i, c=i, p=2 | centre 2+3i; q=1, v=0; z=3; left \|3−2\|=1; right \|Re(1+i)\|=1; complex error √2≥1 | true; uses p real | none |
| §4.2 "same radius gives the row, given Re(a)≥0" | same instance, δ=0, e=1 | radius 2≥√2≥1; row −(q+e)p=−4≤v+δ=0 | true | none |
| §4.2 "a(F) with projected centre … otherwise invalid" | a=i, centre i (C=0, c=i), radius 0 | projected centre 0; ‖a−0‖=1>0. Real centre: norms equal. Im a=0: \|Re(a−centre)\|≤‖a−centre‖ | true both ways | none |
| §4.2 integer-key control | q=−1, v=1, δ=0, e=1/2, p=2, z=0 | centre −1; ‖z−centre‖=1=e·p; row −(q+e)p=1≤v+δ=1; without e: 2≤1 false | true | none |
| §4.2 against `actual_relative_affine_outer` | signature read | z : ρ→X→ℂ, `hreal` on `(z r F).re`, `herr` with real-cast centre; z=(Re a:ℂ) is an instance | consistent | none |
| §4.2 sentence on CertifiedModularFunctionComputation §3.5 | that README at its open head, §3.5 parts 1, 2, 4, 5 | bound `\|a_i(n;F)−(C_n p+c_n)\|≤δ_n+Σ e_nj p_j` for p≥0, no finite box; signed key needs Σ\|p_j\| | content true; citation circular | R01 |
| §4.8 *Needs:* (changed wording) | Lean signature of `target_iff_orbit_of_verified_lift` read | lift, stability, equivariance, injectivity are binders | true | none |

The rows for the untouched statements stand as in the previous review, of `09eefd2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.2 | CertifiedModularFunctionComputation §3.5 | yes, at the head of its open pull request (not on main) | yes: affine complex enclosure, nonnegative parameters, no prior box, signed keys excluded | circular with that README's citations of §§3.4, 4.6 here: R01 |

- Source locators checked against the text: 0 in this round; the changed passages carry no source locator and the sampled sections falling in them (4.2, 4.8) were checked by the computations above.
- Library declarations opened at the pin: none new; the change cites none.
- Cross-roadmap citations resolved: 1 (the row above), read at the open head; that roadmap is not on main and not in the merge order.
- Elaborated types: the diff changes no line of `Suggested.lean`; the 21 declarations are those of `09eefd2`.
- Dependency check output: `CYCLE through open pull requests: FiniteLinearConstraintCertificates (#4976) cites CertifiedModularFunctionComputation; CertifiedModularFunctionComputation (#5005) cites FiniteLinearConstraintCertificates (no merge order exists while all of these stand)`; `depcheck: 31 roadmaps, 141 edges, 1 problem(s)`. Both citations were read and are there; no UPWARD line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12 declarations).
- Automatic checks: all others passed. No change outside the roadmap folder.
- Pull request text: read against this head; it states the §4.2 projection, the retained radius, the separate nonnegativity hypothesis and the control, says no Lean declaration changes, and lists the new dependency; the head contradicts no sentence of it.

Overlap check: read CertifiedModularFunctionComputation (§3.5 and its ownership paragraphs, at its open head), and, as in the previous review, IntegerHullsAndChvatalGomoryCuts, ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms, ExactPenalties, FiniteAffineBoundTightening, ConvexLifting, InteriorPointMethods; the affine complex enclosure is owned by CertifiedModularFunctionComputation §3.5 and is only a hypothesis here; the real-part reduction is stated in both (§3.5 part 4 there, §4.2 here) as a two-line remark, owner of the outward row this roadmap; nothing else shared.

Source independence: changed passages only; 3 changed passages (the two new paragraphs and the control of §4.2, the *Needs:* line of §4.8) compared with 0 external sources, since they cite none, and with CertifiedModularFunctionComputation §3.5 part 4, no sentence shared; largest share Kaibel2010, 1 of 1 locators; arrangement not compared again, since the diff adds, removes or reorders no layer.

Research link: none found. The README rests on Farkas' lemma (Kaibel 2010, Theorem 1) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: every one of the 12 statements of `Suggested.lean` was proved on a probe copy in at most 15 lines (earlier review; statements unchanged); no refereed source states them; the only locator is Kaibel2010 Theorem 1 (README, References).
- Scope: the text is framed as validators and supplied certificates (README §§1.1–2.2, 4.8); whether this is mathematics rather than a checker specification is yours to decide. Research link: none found.
- Scope: the pull request description credits drafting and source review to named AI tools (description, last paragraph).
