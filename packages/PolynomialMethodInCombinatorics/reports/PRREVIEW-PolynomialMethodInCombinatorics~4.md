# Review of PolynomialMethodInCombinatorics (pull request #7221 at 6876234)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f50dae0`. I checked the new ownership bullet and the shortened "Not treated here" list against the three new roadmaps of this pull request and against the pinned Tau Ceti, and the ownership they assign holds. Accepted, with no finding and three small corrections, none blocking: the new sentence says all three roadmaps consume 3.1, but only DistinctDistances does (C01); and, for a separate pull request, the pinned Tau Ceti proves 3.1–3.3 and 4.1 without the README recording it (C02), and an earlier remark on a Check of 5.1 is still open (C03). Nothing is left for a human to decide.

## C01 — The new scope sentence says the three new roadmaps consume 3.1 and 3.3, but only DistinctDistances uses 3.1

Anyone reading the consumers of 3.1 is told that PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace depend on it, and neither does. The sentence is in the new bullet of the scope section, lines 559–560: "They consume 3.1 and 3.3 through Tau Ceti; this roadmap uses none of them."

- DistinctDistances cites 3.1 and 3.3: its §3.2 has `PolynomialMethodInCombinatorics §3.1, §3.3` on its *Needs:* line, and both appear under its supplier contracts.
- PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace name only 3.3 in their scope sections, through `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`. LinesOnSurfacesInThreeSpace calls 3.3 "the line lemma used throughout".
- Where those two need a count of polynomials (PolynomialPartitioningAndIncidences §1.3; LinesOnSurfacesInThreeSpace §§1.2–1.3), they use the dimension `TauCeti.finrank_restrictTotalDegree` directly. That is the input of 3.1, not 3.1.
- None of the three cites `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`, the Tau Ceti declaration that is 3.1.

This would be true: "All three use 3.3, through Tau Ceti's line restriction lemmas, and DistinctDistances also uses 3.1, in its §3.2; this roadmap uses none of them."

## C02 — Untouched text: README 3.1, 3.2, 3.3 and 4.1, and their statements in `Suggested.lean`. The pinned Tau Ceti proves all four, but the README names no declaration and `Suggested.lean` restates them with `sorry`

Both the README record and the acceptance test present as open work what the library has already done. The new sentence of C01 sends a reader to Tau Ceti for 3.1 and 3.3, but the items themselves do not say where. Each item ends "(Proved here.)" and has no `*In Tau Ceti:*` line. At the pinned Tau Ceti:

- 3.1 is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`), with the same statement.
- 3.2 is `TauCeti.exists_isHomogeneous_ne_zero_eval_eq_zero` (the same file), with the same statement.
- 3.3 is `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`). It holds over any domain, with the hypothesis `totalDegree < #T`.
- 4.1 is `Finset.choose_le_card_of_isKakeya` and `Finset.pow_le_factorial_mul_card_of_isKakeya` (`TauCeti/Combinatorics/Kakeya.lean`), for any finite coordinate type.

I elaborated a copy of the four `Suggested.lean` statements with those modules imported, and each closes in one step with no error: `exact` with the library theorem for 3.1, 3.2 and 3.3 (with `by omega` for the degree in 3.3), and `simpa` for 4.1.

The repair, in a separate pull request: an `*In Tau Ceti:*` line under each item naming its declarations, keeping the statements. In `Suggested.lean`, the four restatements would either go, with the module docstring naming the Tau Ceti declarations instead, or stay marked as already proved at the pin.

## C03 — Untouched text: README 5.1, the last Check (lines 489–497). It claims the least-degree step "for every set `S`", but the step fails for the empty set

This remark comes from the earlier review of this roadmap and is still unrepaired. Take `S = ∅`, the empty family of lines and `m = 1`. The hypotheses then hold vacuously, and the constant `1`, of degree `0 < 1`, vanishes on `S`. The route itself is right, since it uses "the nonempty set of remaining points". The repair, in a separate pull request: "for every nonempty set `S`", with `m ≥ 1`.

## Previous findings

- The earlier review of this folder raised no finding. Its two other remarks on 5.1 also still stand in untouched text: "the source" names two different papers in consecutive sentences (lines 472–473), and the rank criterion would read better as "some nonzero polynomial … vanishes" (line 467).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| New bullet: consumers of 3.1, 3.3 | the *Needs:* lines and scope sections of the three new roadmaps | DistinctDistances §3.2 uses §3.1 and §3.3; the other two use only 3.3 and the dimension count | 3.3 holds for all; 3.1 for one only (C01) |
| New bullet: ownership | PolynomialPartitioningAndIncidences Layer 1, §§2.2–2.3, §3.2; LinesOnSurfacesInThreeSpace Layers 1–5; DistinctDistances §§3.1–3.4, 4.2 | each object named in the bullet is stated there; §3.2 with `k = 2`: exponents `2/3, 2/3` | holds |
| 3.1 (cited; C02) | `n = 0`; `n = 1, b = 1`; `n = 2, b = 1`; KSS Proposition 2 | `(b choose 0) = 1`, so `S = ∅` and `P = 1`; one point gives `x − a`, two force `0`; `(3 choose 2) = 3` | holds; Tau Ceti statement identical |
| 3.2 (C02) | `n = 1, b = 0`; `n = 0, b = 1` | bound `1`, `S = ∅`, `P = 1`; truncated `(0 choose 0) = 1` admits `∅`, but the only degree-1 form is `0`, so `n ≥ 1` is needed | holds; Tau Ceti statement identical |
| 3.3 (cited; C02) | `b = 0`; `y = 0`; `P = x₁x₂`, `z = (0,1)`, `y = (1,−1)`; `𝔽_q`, `b ≥ q` | a constant with a root is `0`; all points are `z`; `T = {0,1}`: `2 < 2` fails, and `P(1/2, 1/2) = 1/4`; `#T ≤ q ≤ b`: vacuous | holds |
| 4.1 (C02) | `q = 2, n = 2`; `n = 0`; `n = 1` | `(3 choose 2) = 3`, attained by `{(0,0),(1,0),(0,1)}`; `(q−1 choose 0) = 1`; `(q choose 1) = q`, so `K = F` | holds; Tau Ceti allows any finite `σ` |
| 5.1, last Check (C03) | `S = ∅`, no lines, `m = 1` | `P = 1`, of degree `0 < 1`, vanishes on `∅` | the Check's "every set `S`" fails; true for nonempty `S` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, new bullet | PolynomialPartitioningAndIncidences Layer 1, §§2.2–2.3, §3.2 | yes, at this head | yes: polynomial ham sandwich theorem, partitioning of `ℝⁿ`, incidences of lines and circles | an ownership statement, not a supplier |
| Scope and ownership, new bullet | LinesOnSurfacesInThreeSpace Layers 1–5 | yes, at this head | yes: lines in `Z(P)`, `P` in three variables | an ownership statement |
| Scope and ownership, new bullet | DistinctDistances §§3.1–3.4, §4.2 | yes, at this head | yes: degree reduction (§3.2), lines in `ℝ³`, the Guth–Katz theorem | an ownership statement; its use of 3.1 and 3.3 is C01 |

- Source locators checked against the text: 3 (KSS10, Proposition 2, p. 2, line 64, and the vanishing step, p. 3, lines 95–108; Dvir09, Theorem 3, p. 3, line 83, and Claim 2.2, p. 4, line 131). All agree.
- Library declarations opened at the pins: 6, in `TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`, `LineRestriction.lean` and `TauCeti/Combinatorics/Kakeya.lean`. A probe file closing 3.1–3.3 and 4.1 with them elaborated with no error.
- Cross-roadmap citations resolved: 3 roadmaps named by the new bullet, at this head; every reference on main to this roadmap (PolynomialsOverFiniteFields, ProjectionsSlicesAndKakeya) is unaffected.
- Dependency check output: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PolynomialMethodInCombinatorics/Suggested.lean`: 12 `sorry` warnings, nothing else. No Lean declaration is changed.
- Comparison with the merge base: no layer, heading or item is removed or renumbered. The pull request changes no file outside its five roadmap folders.
- Pull request's text: the sentence on this roadmap ("a scope sentence naming the new roadmaps as the owners…; no statement in either changes") agrees with the head.
- Downstream use: the first statement of DistinctDistances §3.2, 3 clauses: a vanishing polynomial on `(D + 1) L` points → 3.1 (`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`); vanishing on each line → 3.3 (`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`); `D + 1` distinct points per line → DistinctDistances' infinite field.

Overlap check: read FourierAnalyticAdditiveCombinatorics, LinearAlgebraMethodInCombinatorics, SidonSetsAndLinearEquations (main), IncidenceGeometryAndTheCrossingLemma (open), PolynomialPartitioningAndIncidences, LinesOnSurfacesInThreeSpace, DistinctDistances (this pull request). Shared objects: 3.1 and 3.3, owned here and consumed by the last three; Kakeya sets over finite fields, owned here (ProjectionsSlicesAndKakeya defers to Layer 4). The Szemerédi–Trotter theorem stays outside this roadmap, as the head says. The other open pull request changing this folder (#5417) merges cleanly with this head.

Source independence: changed passages only; the change cites no source. Its one new passage (the scope bullet) was compared with the scope paragraphs of the three roadmaps it names, and they share only the names of results. Largest share of locators: Alon99, 8 of about 20 at this head. No layer is added, removed or reordered, so the contents comparison stands: independent.

Research link: the targets are published theorems that current work builds on: Alon–Nathanson–Ruzsa (1996), Dias da Silva–Hamidoune (1994), Alon–Füredi (1993), Alon–Friedland–Kalai (1984), Dvir (2009), Kaplan–Sharir–Shustin (2010), Carbery–Iliopoulou (2014). Layer 3 feeds the Guth–Katz route through DistinctDistances §3.2. This rests on the README's references and on the sources read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Alon, Combin. Probab. Comput. 8 (1999), as the README gives it; Dvir, J. Amer. Math. Soc. 22 (2009), and Kaplan–Sharir–Shustin, Discrete Comput. Geom. 44 (2010), both confirmed in Carbery–Iliopoulou's references. No author is the pull request's author.

## Not verifiable

- Alon's venue was not read from the publisher; it is as the README gives it. The text read is the author's copy on his Princeton page, which carries no venue.

## Source issues

- none

## For the human reviewers

- none
