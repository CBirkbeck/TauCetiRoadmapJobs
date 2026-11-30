# Review of PolynomialOrbitsAndCubeGroups (pull request #3271 at edbd873)

**Verdict:** accepted

**Summary.** Accepted: no finding. The nine changed lines, all in step 3 of the route of 5.2, repair the two small corrections of the previous round: the constant `c` of the van der Corput step is now said to depend on `δ` and `K`, and the translates `F(g(1)^h ·)` are said only to "need not" form a compact family. Both sentences were recomputed and are true. One format note is carried over (Bergelson 1987 has no locator), not blocking; the provenance in Apache-2.0 code remains for the human reviewers.

## N01 — Bergelson (1987) is still cited in 7.2 without a locator

The description says so; a theorem or section number at the citation (line 681) would complete it.

## Previous findings

- C01 — repaired: "at least `cδ²N` lags `h ∈ [1, N)` (`c > 0` depending on `δ` and `K`) for which `|N⁻¹ ∑_{0 ≤ n < N − h} F(g(n + h)Γ) conj F(g(n)Γ)| ≥ cδ²`"; steps 3–4 reuse the same `c`.
- C02 — repaired: "the translates `F(g(1)^h ·)` themselves need not, left translation on `G ⧸ Γ` not being equicontinuous in general".
- N01 — not repaired: "(Bergelson, *Weakly mixing PET*; for nilpotent groups, Leibman, …" still has no theorem or section number (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 route, step 3, constant | component `F` with `sup|F| ≤ M`, `m` components, average `≥ δ' = δ/(4m)`; GT-PO Corollary 4.2 applied to `F/M` | `(δ'/M)²N/8` lags, correlation `≥ δ'²/8`; so `c = 1/(128 m² M²)`, with `m`, `M` fixed by `δ`, `K`; `h = N` gives the empty sum, so `h ∈ [1, N)` | true as now written | none |
| 5.2 route, step 3, `N − h ≥ cδ²N` | correlation of a function bounded by `M` over `N − h` terms, normalised by `N` | `(N − h)M² ≥ cδ²N`, so `N − h ≥ (c/M²)δ²N`: again a constant depending on `δ`, `K` | true with `c` read as such a constant | none |
| 5.2 route, step 3, translates | `G = ℝ`, `G_2 = ℝ`, `G_3 = ⊥`, `Γ = ℤ`; Heisenberg nilmanifold | abelian: translations are isometries of `ℝ/ℤ`, translates of `F` form a compact family; Heisenberg: left translations by `g(1)^h` not equicontinuous | "need not … in general" true in both | none |
| 5.2 statement `exists_finset_horizontalCharacter_of_discrepancy` (cited by the changed text) | `s = 1`, `G = ℝ`, `g(n) = αn`, `F = e(x)`, `δ = 1/2` | `|N⁻¹∑e(αn)| ≥ 1/2` forces `‖α‖ ≤ 1/N` (geometric sum `≤ 1/(2N‖α‖)`); `η = id`, `A = 1` | consistent | none |

The rows for the statements the change does not touch stand as in the previous review, of `efbccde`.

- Source locators checked against the text: 2 (GT-PO Corollary 4.2, lines 906–913: `δ²N/8` lags for `|a_n| ≤ 1`; (7.3), line 1683), both cited by the changed sentence.
- Library declarations opened: none; the changed passage names none.
- Cross-roadmap citations resolved: none new; the changed passage keeps "the finite lag inequality with `H = N`" (ProbabilisticAndMetricNumberTheory §2.5, on main) unchanged.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`. No change outside the folder. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` (unchanged since `efbccde`) elaborates with 15 `sorry` warnings and nothing else; no statement changed, so no `#check` comparison or one-tactic probe was repeated.
- Seeded sample: none of the sampled sections falls in the changed passage (5.2).
- Description and title read against this head: nothing contradicted, nothing unstated (the change alters no section, statement or supplier).
- Overlap check: read NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, Equidistribution, ProbabilisticAndMetricNumberTheory, ClassicalErgodicTheory (as in the previous review; the change adds no object); abstract cube groups, horizontal and vertical characters: NilmanifoldsAndNilsequences (cited here); the Leibman square with its normalised form, cube nilmanifolds, level characters, PET induction: this roadmap; nothing else shared.
- Source independence: changed passages only: 2 passages compared with 1 source (GT-PO), none shared; largest share GT-AR, 9 of 28 locators; the change adds, removes or reorders no layer, so the contents were not compared again (independent of GT-AR at `ce3fe71`).
- Research link: Layers 5–6 are the qualitative forms of Green–Tao's quantitative Leibman theorem (2012, Theorem 2.9) and counting lemma (2010, Theorem 1.11), used in the inverse theorem for Gowers norms; Layer 7 is Leibman's nilpotent polynomial recurrence theorem (1994). Rests on GT-PO, GT-AR, Leibman's text and the README's downstream section.

## Not verifiable

- Bergelson 1987 (7.2) and Bergelson–Leibman 1996 (7.3, attribution of the commutative case): not opened; the first resolves to a publisher page only.
- Leibman 2005, both papers: read in the previous round in the author's preprints; the printed theorem letters were not compared, as the description says.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's Provenance section and the description say most of Layers 0–7 were formalised in code partly derived from openai/math at `adc7f124` (Apache-2.0); `Suggested.lean` was not compared with that repository.
- **Licence.** Leibman's 1994 and 2005 papers were read from the author's own page at Ohio State; the 2005 texts there are preprints.
- **Not tested.** Bergelson 1987 was not readable; the wording of 7.2 was compared with Leibman 1994 only.
