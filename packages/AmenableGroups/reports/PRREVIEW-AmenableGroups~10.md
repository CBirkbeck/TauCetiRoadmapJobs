# Review of AmenableGroups (pull request #3268 at 8ddfa10)

**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `3b03290`: accepted, with no finding. The action on functionals in the route of §9.6 is now a left action and agrees with §9.4 and with the push-forward step; the comparison bullet of §9.1 names the Mathlib converse for sets and keeps only the converse for maps as a target; §9.5 no longer writes the proposed instance as a library name; the attribution of §9.4 now separates Day (discrete groups) from BDHV (topological groups), and BDHV Theorem G.1.7 was read and supports the statement. One format note on untouched text, not blocking; the provenance paragraph and three unread sources are left to the human reviewers.

## N01 — Untouched text: §7.6 and §4.3, four notes of the earlier reviews still stand

§7.6: the clause "once those instances exist" neither plans nor excludes the packaged `AddEquiv` and `OrderIso`; the paragraph does not say that it holds for every measure on a measurable space; its *Needs:* line closes the Checks instead of the statement. §4.3: "a section `s` of `φ`" for a `φ` that need not be surjective. None is affected by this change; they are for a separate pull request.

## Previous findings

- R01 — repaired: the route of §9.6 (line 1417) now reads `Λ ↦ (f ↦ Λ(f ∘ (g • ·)))`, and the next sentence `g ↦ f ∘ (g • ·)`; a left action, see the table.
- C01 — repaired: §9.1 (lines 1271–1273) names `Convexity.IsConvexSet.of_convexCombPair_mem` for sets, "which gives the first equivalence", and keeps the converse for maps as the target; the Mathlib supplier list for §9.1 names it too.
- N01 — repaired: §9.5 (line 1386) reads "an instance, proposed under the name of the `Suggested.lean` statement `Amenable.of_isSolvable`"; no `TauCeti.` prefix.
- N02 — not repaired (untouched text, outside this change): carried as N01 above.
- Question on the attribution of §9.4 — answered: line 1349 reads "Day 1961 for discrete groups; BDHV, §G.1, for topological groups", and the references line of Layer 9 agrees.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.6 route, action `ρ(g)Λ = Λ ∘ D_g`, `(D_g f)(x) = f(gx)` | general `g, h`; `S₃`, `g = (1 2)`, `h = (2 3)`, `δ_1` | `D_g D_h = D_(hg)`, so `ρ(g)ρ(h)Λ = Λ ∘ D_h ∘ D_g = ρ(gh)Λ`; `ρ(g)ρ(h)δ_1 = δ_(g(h1)) = δ_2 = ρ(gh)δ_1` | left action; R01 repaired |
| §9.6 route, agreement with §9.4 and with the push-forward | `(g • m)(f) = m(x ↦ f(gx))` of §9.4; `μ` the Riesz measure of `Λ` | same shape as `ρ`; `∫ f d(g_*μ) = ∫ f(gx) dμ = Λ(D_g f) = (ρ(g)Λ)(f)`, so `ρ(g)Λ = Λ` iff `g_*μ = μ` | consistent |
| §9.6 route, joint continuity | `‖Λ'‖ ≤ 1`, `g' → g`, `Λ' → Λ` weak-* | `|Λ'(D_g' f) − Λ(D_g f)| ≤ ‖D_g' f − D_g f‖ + |Λ'(D_g f) − Λ(D_g f)|`, both terms tend to 0 | true |
| §9.1 comparison, `IsConvexSet ℝ s ↔ Convex ℝ s` | pinned Mathlib; a test proof of the direction `Convex → IsConvexSet` | `of_convexCombPair_mem` (Set.lean:190, linearly ordered field) with `convexCombPair_eq_sum` closes it in three lines; no declaration builds `IsAffineMap` from the binary law | sentence true; C01 repaired |
| §9.4 Day's theorem, attribution | BDHV Theorem G.1.7; Remark G.1.6 | (i) amenable ⇔ (ii) every continuous affine action on a nonempty compact convex subset of a locally convex space has a fixed point; action on means `gm(φ) = m(g⁻¹φ)` | supports §9.4 as stated for topological groups |
| §9.5 `Amenable.of_isSolvable` | name at the pins | declared in `Suggested.lean` line 154; no `of_isSolvable` in the pinned Tau Ceti or Mathlib | text now says "proposed"; N01 repaired |

The rows for the untouched statements stand as in the previous review, of `3b03290`.

- Source locators checked against a text: 1 (BDHV Theorem G.1.7 and Remark G.1.6, printed pp. 450–452, in the copy of the Geneva open archive held in the sources cache, lines 17128–17186); the theorem number and hypotheses agree with §9.4.
- Library declarations opened at the pin: 4 of Mathlib (`Convexity.IsConvexSet.of_convexCombPair_mem`, `Mathlib/Geometry/Convex/Set.lean` line 190; `Convexity.IsConvexSet.convexCombPair_mem`; `Convexity.IsAffineMap.map_convexCombPair`; `Convexity.convexCombPair_eq_sum`), each with `#check`.
- Elaboration of `Suggested.lean` at the pins: nine `sorry` warnings and nothing else; the file is unchanged since `3b03290`, so the signature comparison and the one-tactic probe of the previous review stand.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed on this head.
- Record: no heading, layer, item or declaration removed by the change; nothing changed outside the folder.
- Pull request text: title and description read against this head; the change since `3b03290` alters nothing they describe; nothing to correct.
- The seeded sample: of its fifteen targets only §9.6 lies in a changed passage; it is the first three rows of the table.

Overlap check: read ClassicalErgodicTheory, AmenableTracesOnCStarAlgebras, BanachSpaceTheory (main), KestenAmenabilityAndSpectralRadius, AlmostPeriodicityAndBohrSets, LocallyCompactAbelianGroups (open), as far as the changed passages bear on them; nothing shared by the changed passages. The ownership of the previous review stands: ClassicalErgodicTheory §7.4 owns the Følner-average construction for countable discrete groups on compact metrizable spaces, AmenableGroups §9.6 the general existence statement.

Source independence: changed passages only; 3 passages compared with 1 source (the statement and attribution of §9.4 and the action on means, with BDHV Theorem G.1.7 and Remark G.1.6), none shared; largest share of the Layer 9 locators BDHV (1 of 4, with one each for Markov, Kakutani and Day); the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 9 states the Markov–Kakutani theorem (Markov 1936; Kakutani 1938) and Day's fixed point characterization of amenability (Day 1961; Bekka–de la Harpe–Valette 2008, Theorem G.1.7); the open roadmap PolynomialOrbitsAndCubeGroups consumes §9.6 for invariant measures of solvable actions. Rests on the README, BDHV §G.1 and that roadmap's text.

## Not verifiable

- Day 1961, that it states the theorem for discrete groups (the new wording of §9.4): the DOI resolves to the publisher's page with no open file; BDHV Appendix G does not cite it.
- Kakutani 1938 and Markov 1936 (§9.2, untouched by this change): no open copy, as in the previous review.

## Source issues

- none

## For the human reviewers

- Licence: the `## Provenance` section of the README says §§9.2, 9.3 and the solvable case of §9.6 were formalized in openai/math (Apache-2.0, commit `adc7f124`). That repository was not opened; the Lean statements were not compared with it.
- Not tested: three of the four sources of Layer 9 (Markov 1936, Kakutani 1938, Day 1961) could not be read, so wording was not compared with them; BDHV §G.1 was read.
