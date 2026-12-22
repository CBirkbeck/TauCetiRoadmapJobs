# Review of ResolutionInPositiveCharacteristic (pull request #7690 at afffa68)
**Verdict:** accepted

**Summary.** Accepted: the one-chart envelope Check now assumes that the chart is smooth off its marking, which excludes the cuspidal counterexample, and the scope exclusion now names unconditional resolution in characteristic zero. Neither repair introduces a new problem. One small correction remains, a section id that other open pull requests also use; it does not block. There are no format notes. One attribution question is left for the human reviewers.

## C01 — Several open pull requests add a SchemeAndStackFoundations §0.32

A citation of SchemeAndStackFoundations §0.32 will point at the wrong statement if two of these additions merge under the same id. This pull request adds “Flat monomorphisms induce isomorphisms of local rings” there. At their heads, #4629 adds G-rings under strict henselization, #7685 adds direct images along affine and finite locally free morphisms, and #7710 adds monomial bases over R-th powers, all under 0.32.

The second to merge renumbers its addition and its citations; for this roadmap those stand in the Conventions, §§9.1 and 9.2, the Dependencies of Layer 9, the scope section and the supplier contracts. Nothing needs to change before then.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §5.3, line 406, now reads “with chart A smooth off its marking a”.
- C01 — repaired: line 850 now reads “unconditional resolution in characteristic zero, which is ResolutionOfSingularitiesCharacteristicZero's and WeightedResolutionCharacteristicZero's”.
- C02 — not repaired: “0.32 Flat monomorphisms induce isomorphisms of local rings” still shares its id; a merge-time matter, repeated as C01.

## Verified sound

Here k is perfect, B = A[a·t_∗][t₀, t₀′] and b = B·t₀′·ε(a), as in the changed Check.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3 one-chart Check, nonprincipal marking | A = k[x,y], a = (x,y) | B = k[x,y,X,Y,t₀,t₀′]/(xY−yX), dimension 5; at the origin cotangent dimension 6, and b lies in that maximal ideal | singular point is on V(b); B smooth off b | none |
| 5.3 one-chart Check, singular chart | A = k[t²,t³], a = (t²,t³) | where b is a unit, t² is inverted: B becomes k[t,t⁻¹][t_∗,t₀,t₀′]; at the cusp b is a nonunit | A and B both smooth off their markings | none |
| 5.3 one-chart Check, former counterexample | A = 𝔽₅[u,v]/(v²−u³), a = A | at (u,v): a is a unit, dimension 1, cotangent dimension 2 | A not smooth off a; now excluded | R01 repaired |
| 5.3 one-chart Check, unit and term clauses | A = k[x], a = (x) | t₀′ inverted: S·b = S·x = S·ε(a); a term c·t_∗² in B has c ∈ (x²) = a² | envelope clauses hold with n = 0 | none |
| Scope exclusion | k = ℚ | ℚ is perfect, so §7.2 gives GAR_ℚ ⇒ (R)_ℚ; the exclusion covers only the unconditional theorem | no conflict with §§7–9 | C01 of the previous review repaired |

The rows for untouched statements stand as in the previous review, of `adf8bb9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | added | yes: multi-Rees grading and polynomial form | citation unchanged; the Check adds no need beyond §3.3, already listed |

Overlap check: read the scope of NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, LocalUniformization, NashBlowups and WeightedBlowUps, the sections that SchemeAndStackFoundations gains in its two listed revisions (#2450, #6898), and AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12. LocalUniformization owns domination, centres and local blow-ups, cited here; SchemeAndStackFoundations owns the normal-crossings and flat-monomorphism statements; AdicCoefficientsAndComparisonsPartII owns the surface and threefold theorems. Nothing else shared.

- Source locators: OAI26lib at commit 25d68c0, `exists_coxEnvelope` (hypothesis `hs`, every chart smooth off its marking) and `CoxEnvelope` (ten clauses), both opened; the Check now has the theorem's hypothesis.
- Seeded sample: of the 15 targets only 5.3 falls in the changed passages.
- Dependents of the Check: §§5.4 and 5.5 use its data only for A = k[x], a = (x), where the new hypothesis holds.
- Automatic checks: all passed. Rerun: `depcheck: 71 roadmaps, 261 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45`. No UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives twelve `sorry` warnings and nothing else; the Lean file is unchanged since `adf8bb9`.
- Pull request text: title, prose and summary block match this head; the two edits change nothing they describe. The four supplier folders gain only new sections and the one LocalUniformization consumer entry.
- Filed text: 2 sections compared (§§7 and 12 of board issue 40622, on the envelope and on the characteristic); departures: none.

Source independence: changed passages only: 2 passages compared with 1 source (OAI26lib, the envelope modules), none shared; no layer added, removed or reordered, so the contents comparison of the previous review stands (largest share OAI26lib, 42 of 48 citation groups).

Research link: the conditional resolution statements supply the function-field route named in the README. The SNC compactification supplies Jannsen's (RS), used in his Hasse-principle results for higher-dimensional fields (Jannsen 2016, Definition 4.18 and Theorem 4.19; arXiv v2 pp. 39–40).

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published and personal mathematics and importance for 7.2, 8.1, 9.1–9.3, 9.4(c): openai/math lean/OAI at 25d68c0, its FunctionFieldBSD resolution input, consumed by the Tate-divisor route built on its tensor geometry. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), publisher's page.

## Not verifiable

- OAI26lib was read as text at commit 25d68c0 and not built, so its proofs are not certified here.

## Source issues

- none

## For the human reviewers

- Licence/attribution: `IsGrading`, `IsIntegrallyClosedIdeal` and `Resolves` in `Suggested.lean` closely follow definitions in OAI26lib (Resolution/Graded/Basic.lean, RingTheory/IdealClosure.lean), an Apache-2.0 repository; confirm what attribution this adaptation requires.
