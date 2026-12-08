# FIX-DESIGN-ToroidalSemistableReduction~3

Repair of the findings of `REV-DESIGN-ToroidalSemistableReduction~2`: two findings (F01, F02), two small
corrections (C01, C02) and two format notes (N01, N02). Files edited: `packages/ToroidalSemistableReduction/design/README.md`,
`packages/ToroidalSemistableReduction/design/plan.json`, `packages/ToroidalSemistableReduction/sources.toml`.
The review's adversarial table calls the findings R01 and R02.

## F01 (P2) — applied differently

Change: 7.3 route, "one cyclic cover per component, along one general H" → for each E, `n = dim B` general members
`H_{E,j}` of `|m_E M − m_E E|` with no common point on E; B′ the normalization of the fibre product (as in 7.1;
Abramovich–Karu, proof of Proposition 5.9). New Check `P(1, 1, 2) × P²`; plan updated.

Why differently: the repair is the reviewer's; the witness and threshold are not. The old route covers every
component: on `P(1, 1, 2) × P¹` the cover of E′ (its H misses the point) adjoins `e′/2 = (0, −½)`, giving `ℤ × 2ℤ × 2ℤ`,
index 4, determinant −4: regular. A nonzero class of `N_σ/⊕ℤv_ρ` is never supported on one primitive ray, so with at
most one H through a point of a singular stratum (dimension 3) the old route is regular. On `P(1, 1, 2) × P²` at
`H_E ∩ H_{E′} ∩ Y`: index 4, determinant −8, multiplicity 2; the package gives index 8, multiplicity 1. The README says
"dim B ≥ 4"; the 7.3 statement and its `P(1, 1, 2)` Check are unchanged.

## F02 (P2) — applied

Change: 8.1, first form, "B integral and `f : X → B` projective …" → "X and B integral of finite type over k, `f : X → B`
projective …"; locator "Theorem 2.1; X integral, as its proof assumes, §2.3". New Check: the reviewer's
`P¹ ⊔ {x₀} → P¹`. Plan 8.1 updated; the `abramovich-karu2000` `version_note` records the slip.

Evidence: abramovich-karu2000 lines 352–353 (Theorem 2.1, no integrality of X) and line 368 (§2.3 normalizes X).
Pattern: 8.4 and 8.5 already say "projective varieties", the second form of 8.1 says "varieties", 6.2–6.4 assume X
integral or a variety, 6.1's log smooth X has every component dominant, and 8.3 assumes maximally dominating. No other
occurrence.

## C01 (small correction) — applied

Change: Layer 7 opening, "k a field of characteristic 0 and B a connected regular projective k-scheme" → "k is a field of
characteristic 0; in 7.1 and 7.2, B is a connected regular projective k-scheme". 7.3 keeps its own hypotheses (B
projective, Σ_B simplicial). The plan states hypotheses per target, so it needed no change.

## C02 (small correction) — applied

Change: 0.1, "(Abramovich–Karu, Lemma 4.1 and Remark 4.2, for toric morphisms)" → "the cone conditions (ii) and (iii)
are those of … for equidimensionality of toroidal morphisms; the equivalence with integrality is the roadmap's own
route". Same pattern in 4.2 ("Lemma 4.1 for equidimensionality …; the integrality form is the roadmap's own route
through 0.1"). Plan locators updated.

## N01 (format note) — applied

Change: 2.3 *Needs* gains ConeComplexesAndSubdivisions §§1.1, 8.1 (plan: §1.1; §8.1 was there). A script comparing each
route's § references with its *Needs* line found the same omission in 1.3 (route uses §§9.1, 10.1, listed only under
Dependencies); both added to README and plan. Its other hits were source sections or Checks.

## N02 (format note) — applied

Change: the ICM 2018 survey is now cited at 4.4 ("Abramovich, ICM 2018, §5.3, for the boundary coordinates alone") and
in the Scope paragraph on the semistable reduction conjecture ("surveyed … after Theorem 5.3.2"). Its reference line gains
"numbering of arXiv:1711.09976v1". In the manifest, `cited_for` becomes `["4.4", "Scope …"]`, with the locator §5.3 added.

## Checks run

Dependency check on the edited README:

    candidate: ToroidalSemistableReduction is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 178 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The unedited README gives the same line. The difference from the review's
"46 roadmaps, 168 edges" comes from the content checkout, which has moved since the review, and not from these edits.

`roadmaps resolve` reports only `ToroidalEmbeddings §2.2`. ToroidalEmbeddings is a board package with an accepted design,
which the review lists for the human reviewers. No Lean name is unresolved. The new ConeComplexesAndSubdivisions
citations (§§1.1, 8.1, 9.1, 10.1) exist at its open head.

This is the design stage, so there is no `Suggested.lean`. Nothing was elaborated and there was no `#check` step.
`plan.json` is hand-compact. It was edited by exact replacement, each replacement asserted unique, and parsed afterwards.
`sources.toml` parses.

## Adversarial pass on changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.3 old route, `P(1,1,2) × P¹`, E-cover only | `z² = χ^{(2,−1)}h` | N′ = {b ≡ c (2)}, index 2; gens (1,0,0), (−1,−2,0), (0,0,2), det −4 | multiplicity 2 | reviewer's value confirmed |
| 7.3 old route, same B, all components | add E′-cover `χ^{(0,−1)}` (H′ misses b) | N′ = ℤ × 2ℤ × 2ℤ, index 4, det −4 | multiplicity 1, regular | witness rejected |
| 7.3 old route, `P(1,1,2) × P²` | b ∈ H_E ∩ H_E′ ∩ Y | N′ = {b ≡ c ≡ d (2)}, index 4; det −8 | multiplicity 2, singular | new Check |
| 7.3 new route, `P(1,1,2) × P²` | one H per component misses b | characters (1,−½,0,0), (0,−½,0,0), (0,0,½,0), (0,0,0,½); index 8, det −8 | multiplicity 1 | holds |
| 7.3 new route, dimension 3 | same with P¹ | index 4, det −4 | multiplicity 1 | holds |
| 7.3 general lattice | simplicial σ, `e_E/m_E` = 1 on ray of E, 0 on others | dual of `M_σ + Σ ℤe_E/m_E` = `⊕ ℤ v_ρ` | regular | route sentence |
| 7.3 statement, degenerate | B regular (all m_E = 1); dim B = 0, 1 | covers `z = φ` trivial, B′ = B; no non-Cartier E | holds | C01 makes it non-vacuous |
| 7.3 Check `P(1,1,2)` | cone ⟨(1,0),(−1,−2)⟩ | det −2; after covers index 2 | multiplicity 1 | unchanged |
| 8.1 first form | `P¹ ⊔ {x₀} → P¹`; X = B, f = id; X integral | isolated point not smooth over a curve; with X integral, f is maximally dominating as AdicCoefficientsAndComparisonsPartII §6.1 needs | false without X integral; holds with it | F02 |
| 0.1, 4.2 attribution | AK Lemma 4.1 text (lines 449–451) | equidimensional ⇔ cones onto cones; no integrality | attribution corrected | C02 |
| 2.3, 1.3 *Needs* | route references | §§1.1, 8.1 (2.3), §§9.1, 10.1 (1.3) used, not listed | listed | N01 |
| 4.4 ICM citation | survey §5.3 (lines 708–718) | `x_1⋯x_{l_1} = y_1, …` on boundary monomials, no smooth directions | "boundary coordinates alone" | N02 |

## Sources

No source was fetched. All the locators used are in texts the manifest records: abramovich-karu2000 lines 352–368, 449–461,
600–639, 879–918; abramovich2018icm lines 690–735. `needs-references.toml` was not written.

## For the maintainer

- No name or section that another roadmap cites has changed. 7.3's statement is unchanged; only its route and Checks
  changed, and no target in this roadmap consumes 7.3.
- Ownership against open pull requests: the edits add no new owned object. The covering package is part of 7.3's
  construction, which this roadmap already owns.
- The review's F01 used a 3-dimensional witness that does not refute the old iterated route. If the reviewer re-raises
  the dimension, the answer is the second and third rows of the table above.
