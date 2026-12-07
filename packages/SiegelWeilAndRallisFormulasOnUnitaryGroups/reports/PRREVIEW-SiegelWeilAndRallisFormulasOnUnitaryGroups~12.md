# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `619b15a`, with the pull request's title and description read against this head. Accepted: both small corrections of the previous round are repaired, and the repaired estimate in the remark on 1.4 (a) recomputes to the stated `q_v^{−3}` and `q_v^{−3/2}`. Two small corrections concern the description (its row for this roadmap says the four sections "did not cite before" roadmaps that they already named on main, and it does not mention the remark of 1.4 or the changed *Needs* lines), and three format notes are carried; none blocks. One fact about scope is recorded for the human reviewers.

## C01 — The description's table says 2.7, 3.3, 3.5 and 6.9 cite roadmaps "they did not cite before", but on main each already names that roadmap

The row "SiegelWeilAndRallisFormulasOnUnitaryGroups | 2.7, 3.3, 3.5: HermitianFormsAndLattices; 6.9: AnalyticNumberTheoryPartI" stands under "Sections that cite a general roadmap they did not cite before". A reader comparing with main finds the citations already there and cannot tell what changed. At the merge base, 2.7 closes with "Strong approximation for `SU` (`HermitianFormsAndLattices §2.5 (d)`) also gives (a)", 3.3 with "`HermitianFormsAndLattices §6.5 (b)` … also implies (a)", 3.5 with "`HermitianFormsAndLattices §6.4 (b)` … also implies (d)", and 6.9 with "`AnalyticNumberTheoryPartI §2.3a` … also implies (a) and (b)"; none of the four *Needs* lines carried the roadmap. What this head changes is that the statements are derived from those sections in a *Proof route* and the *Needs* lines carry them.

A sentence that would be right: "In SiegelWeilAndRallisFormulasOnUnitaryGroups, 2.7 (a), 3.3 (a), 3.5 (c), (d) and 6.9 are now derived, in proof routes, from HermitianFormsAndLattices §2.5 (d), §6.5 (a) with §§6.1, 6.1b, §6.4 (b) with §§5.1, 5.5, and AnalyticNumberTheoryPartI §2.3a, which these sections named before only in a closing sentence; their *Needs* lines now list them."

## C02 — The description does not say that 1.4 names a roadmap this one did not name before, nor that four *Needs* lines lose items

In the part of the description available to this review (it is cut inside the section on CrystallineRepresentationsAndKisinModules), nothing says the following, which a reader of the change would look for, as the description does say for the sibling roadmaps:

- the remark after 1.4 (d) derives the summability 1.4 (a) from `ThetaKernelsForUnitaryDualPairs §6.11` and `LocalFactorsOfTwistsAndTypes §3.4`; the second roadmap is named nowhere in the README on main. The remark creates no dependency (the *Needs* line of 1.4 is unchanged);
- the *Needs* line of 2.7 exchanges `AdelicUnitaryGroupsAndAlgebraicModularForms §§2.3, 3.6, 3.8` for `§§3.1, 3.2, 4.3` and gains `IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (a)`; that of 3.3 drops 3.2; that of 3.5 drops 3.4; that of 6.9 drops 6.7, 6.8 and `WeilRepresentationsOnBanachSpacesOfData §§5.6, 6.1, 6.10` and gains `IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1, 7.6, 8.1, 8.5`.

Two sentences to that effect, beside the sentence of C01, would do. If the remainder of the description already says this, nothing is needed.

## N01 — The *Origin* lines of 3.3 and 7.5 name Weil (1965), Braun (1941), Siegel (1935) and Gan, Hanke and Yu (2001) with no theorem, section or page

Lines 730–732 and 2058–2060. One locator each would let a reader find the theorem.

## N02 — The module docstring of `Suggested.lean` says nothing about Layer 7 (7.1–7.5)

One bullet saying what 7.1–7.5 lack at the pins would keep the file in step with the README.

## N03 — The *Origin* lines of 7.1 and 7.2 cite Weil (1965), Rallis (1987) and Li (1992) without a theorem, section or page

Lines 1804 and 1873; the point of N01.

## Previous findings

The previous review (at `619b15a`) had no findings (no R01); its small corrections and format notes are accounted for here:

- C01 — repaired: "the masses as those of `HermitianFormsAndLattices §5.5`, through `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`" (line 2127). §5.5 there is "Mass"; §4.4 of the sibling identifies `mass(n)` with it.
- C02 — repaired: "(`LocalFactorsOfTwistsAndTypes §3.4`, with `Q = q_w = q_v` at a split place)" (line 333); the estimate now recomputes (table below).
- N01, N02, N03 — not repaired: the text is unchanged; carried under the same numbers.

The repairs introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.4, remark on (a), split place | `m = 2n + 1`, `Q = q_v`, `X_1 = X_2 = q_v^{−m/2}`, bound `|α_i|^{±1} ≤ Q^{(n−1)/2}` | denominator term of supplier §6.11 (c): `q_v^{(n−1)/2}·q_v^{(n−1)/2}·q_v^{−m/2} = q_v^{n−1−m/2} = q_v^{−3/2}`; numerator `Q^{n−1}X_1X_2 = q_v^{−n−2}` | `S_v − 1 = O(q_v^{−3/2})`, holds |
| 1.4, remark on (a), inert place | `Q = q_v²`, `s₀ = (m − n)/2`, `m = 2n + 1` | supplier §6.11 (b): `Q^{−(s₀+½)}·Q^{(n−1)/2} = Q^{n−1−m/2} = q_v^{2n−2−m} = q_v^{−3}` | holds |
| 1.4, remark: `Q` at a split place | case (i) of supplier §3.4, `K = E⁺_v = E_w` | residue cardinality `q_w = q_v`; bound `q_v^{(n−1)/2}`, the factor §6.11 (c) pairs with `Q^{(n−1)/2}` | consistent |
| 1.4, remark: convergence | sums over places | `Σ_v q_v^{−3/2}` and `Σ_v q_v^{−3}` converge (exponent `> 1`) | product converges |
| Pointer for the masses (Results taken from other roadmaps) | supplier §5.5; sibling §4.4 | §5.5: `mass(L) = Σ_{[M]} 1/|U(M)|`; sibling §4.4: `mass(n) = S_{Γ,K₀}(1)`, equal to it by supplier §§5.1, 5.5 | pointer right |
| 3.5 *Needs* against the repaired sentence | `HermitianFormsAndLattices §§5.1, 5.5, 6.4 (b)`; sibling §4.4 | same sections as the sentence now names | agree |

The rows for the untouched statements stand as in the previous review, of `619b15a`.

- Cross-roadmap citations resolved for the changed passages (5): `LocalFactorsOfTwistsAndTypes §3.4`, `ThetaKernelsForUnitaryDualPairs §6.11 (b), (c)`, `HermitianFormsAndLattices §5.5` (and §4.4, "Maximal lattices", which the old pointer reached), `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`.
- Siblings changed since `619b15a` that this roadmap cites (AdelicUnitaryGroupsAndAlgebraicModularForms, IdelicReciprocityCountsAndCyclotomicClassGroups, DeterminantsOfThetaLiftChains, NormsOfThetaLiftsAndExchangeIdentities, WeilRepresentationsOnBanachSpacesOfData, HolomorphicDiscreteSeriesOfUnitaryGroups): each hunk read; none falls in a section this roadmap cites or changes what it uses. The new supplier contract of DeterminantsOfThetaLiftChains names §2.7, §§4.4, 4.5, §§5.1, 5.3, §§6.8, 6.9 of this roadmap, all present with those subjects; RemainingAndMainTermsOfSecondMoments cites §3.3 (a), §3.4 (c), (d), §3.7 (a) and NormsOfThetaLiftsAndExchangeIdentities §4.6, all present.
- Record: no heading, layer or lettered statement removed, renumbered or retitled against the merge base; the change since `619b15a` touches two sentences of prose.
- Pull request's text: the title describes the family; the row for this roadmap is C01; the uses of §3.3 (a), §3.4 (c), (d), §3.7 (a) and §4.6 by siblings that the description reports exist at the head; the family index's entry for this roadmap is unchanged. No change outside the family's folders.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file declares nothing, so there is nothing to probe with one tactic or to compare with `#check`.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains; nothing shared. The mass is owned by HermitianFormsAndLattices §5.5, the unramified doubling integral by ThetaKernelsForUnitaryDualPairs §6.11, the Satake bound by LocalFactorsOfTwistsAndTypes §3.4, each cited here. Two other open pull requests change one line of this README (the *Needs* line of 7.2, a section prefix), with no conflict in this folder.
- Source independence: changed passages only; 2 passages compared, neither carries a source locator and both are the roadmap's own wording about sibling sections, none shared; largest share [ShortProof], 52 of about 110 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: 2.7 (a), 3.3 (a), 3.5 (c), (d) and 6.9 are stated as consequences of strong approximation (Kneser, Platonov), Siegel's main theorem (Siegel 1935; Weil 1965), the exact mass formula (Gan–Hanke–Yu 2001) and Hecke's functional equation (Tate 1950); Layers 2 and 4 are the Siegel–Weil and Rallis inner product formulas (Weil 1965; Rallis 1984, 1987; Li 1992). Rests on the README's Origins and References.

## Not verifiable

- The part of the pull request's description after the point where the copy given to this review is cut: not read, so C02 is conditional on it.
- The sources of the Origins listed as not verifiable in the previous review (Platonov–Rapinchuk, Tate, Weil, Braun, Siegel, Gan–Hanke–Yu, Kirschmer and others): untouched lines, texts not in the cache, not read again.

Automatic checks set aside as false positives: the listing of elaborated signatures took the docstring line of `Suggested.lean` that begins with the word "theorem" followed by "2.7" for a declaration named `2.7`; the file declares nothing.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication (52 of about 110 locators); the change derives four of its statements from refereed theorems held by general roadmaps.
