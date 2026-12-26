# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 3bb30fc)
**Verdict:** accepted

**Summary.** Accepted: no finding remains in this folder. The roadmap now takes the p-rank step of 5.4 from clause (f) of *p-bases of rings*, as the filed text does, and that clause, at the head of ResolutionInPositiveCharacteristicPartII's pull request, states what step 1 of 5.4 uses. The one earlier finding concerns the section this pull request adds to DerivedDeRhamCohomology and is deferred to a change outside this folder. There are one small correction and one format note, neither blocking, and one licence question for the human reviewers.

## C01 — Three supplier ids this pull request adds are added by other open pull requests too

AdicSpacesPartII §R0.23 is also added by #4629; DerivedDeRhamCohomology §0.27 by #7897, #9143, #9170 and #9181; SchemeAndStackFoundations §0.32 by #4629, #7685, #7690, #7710 and #8268. The second to merge renumbers its addition and its citations. The description already says so.

## N01 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line follows the route with no blank line, so it renders inside the route's paragraph.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (colliding supplier ids) — still a fact, stated in the description: C01 above.
- N01 (the *Needs:* line of ProfiniteCohomologyPartII §1.7) — not repaired: N01 above.
- N02 (`IsAdicComplete` in the Mathlib contract) — repaired: the *Completions* bullet is gone; `MvPowerSeries` stands under *Series and polynomials*. `rank_mul_rank` stays, and the DerivedDeRhamCohomology addition's *Needs:* line still cites it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 5.4 route, step 1 (cites clause (f)) | `H = 𝔽_p(t)`, `x = (t)`; `H′ = H(t^(1/p))`; `H′ = H(s)`, `s² = t`, `p` odd | `[H′ : H′^p]·[H′ : H] = [H′ : H]·[H : H^p]`, so `p`; first: `t ∈ H′^p`, not p-independent; second: `1, s², …, s^(2(p−1))` independent over `𝔽_p(s^p)`, span | step uses only the hypothesis that `x` is p-independent in `M`; true | none |
| Contract for clause (f) of *p-bases of rings* | `K = 𝔽_p(t)`: `L = K(t^(1/p))`; `L = K(s)`; `L = K(t^(1/p^∞))` | inseparable and `t ∈ L^p`; separable and `(t)` a p-basis of `L`; `[L : L^p] = 1 ≤ p` | contract's wording = clause (f) at the supplier's head (finite equality; separable iff p-basis stays p-independent; separable algebraic carries p-bases) | none |

The rows for the statements the change does not touch stand as in the previous review, of `0051fba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | ResolutionInPositiveCharacteristicPartIV §§1.2, 3.1, 5.1, 5.2 and 5.6 | its open head (34cbf87), unchanged since the previous review | yes | frame norm, distortion, frame actions, wound reduction, additive roots |
| 5.4 | DefectOfValuedFields §4.1 | main | yes | complete of height one is henselian |
| 5.4 | DefectOfValuedFields §4.2 | this pull request | yes | closure of a separably closed subfield is separably closed |
| 5.4 | DerivedDeRhamCohomology Layer 0, *p-bases of rings* | ResolutionInPositiveCharacteristicPartII's open head (8031c14), §0.27 there, clause (f) | yes | `[L : L^p] = [K : K^p]` for finite `L/K`; separable exactly when a p-basis stays p-independent; separable algebraic extensions carry p-bases to p-bases |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | completion of an algebraically closed field is algebraically closed |

- Changed passages: all five read at this head (step 1 of 5.4, its *Needs:* line, the Dependencies paragraph of Layer 5, the Scope bullet on p-bases, the DerivedDeRhamCohomology contract, the Mathlib contract); no section of the roadmap cites DerivedDeRhamCohomology §0.27 any more, and the citation of clause (f) has the form already used for clause (d) in 4.2, 4.3 and 9.2.
- Library: `TauCeti.IsPBasis.finrank_fieldRange_frobenius` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), Mathlib `rank_mul_rank` (`Mathlib/LinearAlgebra/Dimension/Free.lean`) and `Module.finrank_mul_finrank` opened at the pins.
- Lean: `Suggested.lean` is unchanged since `0051fba`; it elaborates with `sorry` the only warning (four theorems).
- Automatic checks: every check passed. Dependency check: `depcheck: 152 roadmaps, 788 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with the citations of ResolutionInPositiveCharacteristicPartIV (#9179 at 34cbf87) and MetricUltraproductsOfNormedRings (#7675 at bab5dad) read at their open heads. No supplier gap. Nothing changed outside the folder since `0051fba`; against the base, the diff outside the roadmap folder and the six supplier folders is empty.
- Filed text: one section compared (§7 of board issue 40830, its route (ii) and Needs line, which take the p-rank from Part II's addition to DerivedDeRhamCohomology); departures: none. The citation follows that addition to its title, *p-bases of rings*, clause (f).
- Overlap check: read ResolutionInPositiveCharacteristicPartII (its addition to DerivedDeRhamCohomology) and ResolutionInPositiveCharacteristicPartVII (which cites clause (f) of the same section for the p-rank); shared: the p-rank in finite and algebraic extensions, owner ResolutionInPositiveCharacteristicPartII's section, which this roadmap now cites; the duplicate addition is D01. The other closest roadmaps stand as read in the previous review.
- Pull request text: the description states the citation of clauses (d) and (f), that no section cites §0.27, the three colliding ids and the three open suppliers; nothing at this head contradicts it. `metadata.toml`: `math.AG`, `core = true`.

Source independence: changed passages only; 3 passages compared with 1 text (step 1 of 5.4, the Scope bullet and the contract, beside clause (f) of *p-bases of rings*), none shared beyond the formula `[L : L^p] = [K : K^p]`; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- The section that pull request #4629 adds as AdicSpacesPartII §R0.23: its head was not among those I could read, so the collision is taken from the description and its subject was not compared.
- The seeded sample: none of the fifteen sampled targets lies in a changed passage, so no source locator was opened again this round.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and in Tau Ceti's carriers the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`). The README records that repository as Apache-2.0.
