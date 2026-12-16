# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6303 at e476185)

**Verdict:** accepted

**Summary.** An incremental re-review of the 142 lines changed since `e8f9cfb`, together with the pull request's title and description. The change replaces, on 71 lines of the README, the line numbers of a text extraction by the sources' own sections, theorem and equation numbers and printed pages, and changes no statement; every locator it newly writes was checked against the source text and is right, and the title and description now describe this roadmap's change correctly. There is no finding and no small correction; one format note is carried over (§8.16 names no source), not blocking. Nothing is left for the human reviewers.

## N01 — §8.16 gives neither a source locator nor the sentence that it follows no source

Carried from the previous review. §§8.10, 8.14 and 8.15 each say that the item follows no source and is derived here; §8.16 states the inclination lemma and the transitivity of the homoclinic relation with a route but with neither. One sentence would do: that it is derived here from the Tau Ceti lemma by the route given, or a locator for the inclination lemma in a text already in the References.

## Previous findings

The previous report (of `e8f9cfb`) had no finding; its two small corrections and its format note stand as follows.

- C01 — repaired: title and first sentence say "62 sections … 61 of definitions and one, HyperbolicDynamicsAndThermodynamicFormalism §8.16, of a theorem"; the table row ends with 8.16; the open points and the roadmap's paragraph name §8.16 and the Tau Ceti theorems.
- C02 — repaired: no "line N" locator remains in the README (73 on the base, 0 at this head); for example §6.5 now reads "(BowenRuelle1975, Terminology, p. 183)" and §1.1 "(ClimenhagaThompson2016, §5.5, (5.7), …)".
- N01 — not repaired: §8.16 still has neither a source locator nor the sentence that it follows no source. Restated as N01 above, not blocking.

## Verified sound

The diff changes no statement; the rows are for statements the changed locators are attached to.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| Conventions, F_1 and §4.1 (BowenRuelle1975, Section 3, p. 185) | F = c constant; g the trivial flow on a point | P_g(F) = P_(g^1)(F_1), F_1(x) = ∫₀¹ F(g^s x) ds | F_1 = c, both sides h_top(g) + c; on a point both sides F(pt). Source line 191–192 has the same identity on printed p. 185 | holds |
| §1.1, separated sets "in the closed sense" (ClimenhagaThompson2016, §2.1) | two points with d_t(x, y) = δ exactly | separated means d_t(x, y) > δ | source: (t, δ)-separated when y ∉ closed ball B̄_t(x, δ) (line 176–177), so d_t = δ is not separated; the old locator (line 945, in §4.2) was a use, the new one the definition | holds |
| §6.3, M(ε)-delayed specification (BowenPeriodicPoints1971, Definitions 2.9, Theorem 2.10) | k = 2, [a_1, b_1] = [0, 0], [a_2, b_2] = [M + 2, M + 2] | a_(i+1) − b_i > M(ε) means at least M(ε) integers between intervals | gap contains M + 1 ≥ M integers; a_2 − b_1 = M + 1 gives exactly M, the source's "interval of length at least n between" (line 161) | holds |
| §8.1, λ′ and μ′ (ClimenhagaPesin2016, derivation of Theorem 11.1 from Theorem 8.1) | λ = 1/2, μ = 2, γ = 1, δ = 0.1 | λ′ = λ + (1 + γ⁻¹)δ, μ′ = (μ − δ(1 + γ))/(1 + γ) | λ′ = 0.7, μ′ = 0.9, λ′ < μ′; the two displayed definitions stand under that heading (lines 1844–1855) | holds |
| References, BowenRuelle1975 page ranges | section starts against running heads | Section 3 pp. 184–185; 3.1 and 3.3 pp. 186–187; Section 4 pp. 189–191; 5.1, 5.2 pp. 191–192; Appendix pp. 196–201 | heads 184 at line 127, 185 at 168, 186 at 203, 187 at 242, 189 at 334, 191 at 408, 192 at 446, 196 at 594, 201 at 798; items at lines 160, 213, 272, 345, 409, 421, 470, 628, 740 | holds |

The rows for every other statement stand as in the previous review, of `e8f9cfb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (pressure; locator changed) | ClassicalErgodicTheory §§5.4, 5.5 | yes (its README, lines 1886, 1919) | yes | §5.5 defines `flowTopologicalPressure ϕ F` as the pressure of the time-one map for F₁(x) = ∫₀¹ F(ϕ s x) ds, the identity the changed locator is attached to |
| §1.3 (locators changed) | ClassicalErgodicTheory §8.5 | yes (its README, line 2495) | yes | `IsExpansiveFlow`, Bowen–Walters, defined there (line 2499) |
| §9.1 (unchanged since the previous review) | ClassicalErgodicTheory §§0.3, 1.4, 5.2, 6.4, 8.1; GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | as verified in the previous review; no supplier citation or `*Needs:*` line changed in this diff |

- Source locators checked against the text: every locator the change newly writes on the 71 changed lines (a section, an equation number, a printed page, a named proof), for the eleven sources in the cache; where the change only deletes a line number after a theorem number, the remaining number was spot-checked at the old line (28 of them). Printed pages were read from running heads and feet (BowenRuelle1975 183–202; BowenPeriodicPoints1971 377, 378; BowenEntropyExpansive1972 323, 324; Misiurewicz1976 147–149); section, theorem and equation numbers from the text (ClimenhagaThompson2016 §§2.1, 2.3–2.5, 5.3, 5.5, 6.5, (2.1)–(2.2), (2.10), (2.12)–(2.13), (5.6)–(5.8); ClimenhagaPesin2016 §2.2, Theorem 11.1, Remark 11.2; BCS2022 §1.1; TsujiiZhang2023 §1.1, Theorems 1.1–1.2, Definition 3.5; DKRH2024 §1.3). No mismatch.
- Seeded sample in the changed passages: 2.1, 3.1, 4.1, 6.2, 6.3, 6.6, 6.8, 7.1, 7.4, 10.3 carry changed locators, all checked as above; 7.6, 7.7, 7.8, 8.11 and 10.2 have no changed passage.
- Library declarations opened: none new; no library name changed. `Suggested.lean` is unchanged since `e8f9cfb`.
- Record: against the merge base no layer or item is removed or retitled (17 headings added, 0 removed; 0 Lean declarations removed).
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass. The pull request changes no file outside the folders it owns.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings, no error, no `set_option`.
- Pull request text: 62 sections counted in the table (6 + 10 + 15 + 10 + 2 + 7 + 1 + 11); "73 lines" of locators agrees with the 73 lines of the base README that carry a line-number locator and the 0 at this head; five References entries changed (BowenRuelle1975, Misiurewicz1976, BowenPeriodicPoints1971, BCS2022, HirschPalisPughShub1970); the two new suppliers, the §6.9 needs of §§6.3 and 10.1 and the Layer 7 sentence are at this head as described.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, HolderMapsBetweenManifolds, HartmanGrobmanTheorem; nothing shared. The one other open pull request that touches this folder merges cleanly with this one.
- Source independence: changed passages only; 12 passages compared with 6 sources (BowenRuelle1975, BowenPeriodicPoints1971, BowenEntropyExpansive1972, ClimenhagaThompson2016, ClimenhagaPesin2016, Misiurewicz1976), none shared: the change replaces locators and adds no prose; largest share as counted earlier, BowenRuelle1975, 46 of 133 mentions; arrangement not compared again: the change adds, removes or reorders no layer.
- Research link: §8.11's homoclinic relation, proved an equivalence relation in §8.16, is the one by which Buzzi, Crovisier and Sarig (2022) organise measures of maximal entropy of surface diffeomorphisms (BCS2022, §1.2); §§2.1 and 10.3 concern the flows of Tsujii and Zhang (2023). Rests on the README's Downstream consumers and on BCS2022.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them (the HirschPalisPughShub1970 entry changes only where BowenRuelle1975 cites it, which was read).
- The description was read as quoted, which is cut within its list of open points; what follows the cut was not checked. Its statements about other roadmaps belong to those folders' reviews.

## Source issues

- none

## For the human reviewers

- none
