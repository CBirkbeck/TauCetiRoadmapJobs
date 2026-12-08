# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `803f4cc`, with the pull request's title and description read against this head. Accepted: there is no finding. The change repoints two citations of the Petersson product from `AdelicUnitaryGroupsAndAlgebraicModularForms §8.1 (b)` to its `§5.1`, which is where that roadmap now states the identification with the inner product of `L²`; both small corrections of the previous round are repaired in the description. Three format notes are carried, none blocking, and one fact about scope is recorded for the human reviewers.

## N01 — The *Origin* lines of 3.3 and 7.5 name Weil (1965), Braun (1941), Siegel (1935) and Gan, Hanke and Yu (2001) with no theorem, section or page

Lines 730–732 and 2058–2060. One locator each would let a reader find the theorem.

## N02 — The module docstring of `Suggested.lean` says nothing about Layer 7 (7.1–7.5)

One bullet saying what 7.1–7.5 lack at the pins would keep the file in step with the README.

## N03 — The *Origin* lines of 7.1 and 7.2 cite Weil (1965), Rallis (1987) and Li (1992) without a theorem, section or page

Lines 1804 and 1873–1875; the point of N01.

## Previous findings

The previous review (at `803f4cc`) had no findings (no R01); its small corrections and format notes are accounted for here:

- C01 — repaired: the description's table no longer has a row for this roadmap; its paragraph now says "On main these sections named the two roadmaps only in prose, as general sections that also imply them".
- C02 — repaired: the description now states the changed *Needs* lines of 2.7, 3.3, 3.5, 6.9, 7.3, 7.4, 7.5 and "A closing paragraph of 1.4 derives 1.4 (a) from ThetaKernelsForUnitaryDualPairs §6.11 and LocalFactorsOfTwistsAndTypes §3.4". Each was compared with the merge base and holds.
- N01, N02, N03 — not repaired: the text is unchanged; carried under the same numbers.

The change introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Opening of Layer 7, line 1775: the Petersson product is the inner product of `L²` of the quotient, cited to supplier §5.1 | supplier §5.1 at this head; §8.1 at this head | §5.1: "On square-integrable functions it is the inner product of `L²(Γ_V\G(s))`", translation unitary; §8.1 is an index whose (b) points to 5.1 | citation right |
| Same, degenerate instance | `n = 1`, `s = (1)`, `F = F′ = 1`, `K = K₀` | supplier §4.4 (d): `⟨1, 1⟩ = [K₀ : K₀]⁻¹·S_{Γ,K₀}(1) = mass(1) = #classes/#μ(E)`, finite and positive; `‖1‖²` in `L²` is `vol(Γ\G)`, the same number | agree |
| Same, convention | `⟨iF, F′⟩` | supplier §5.1 integrand `conj F·F′` gives `−i⟨F, F′⟩`; this README: conjugate-linear in the first variable | agree |
| Same, unitarity of right translation | needs right invariance of the quotient measure | supplier §1.1 (d): finite volume forces `G` unimodular, quotient measure right invariant; §4.3 (c) gives finite volume | holds |
| Results taken from other roadmaps, line 2139: `§§5.1, 8.2 (a), (b), 8.5` "for the groups and the forms" | each section at this head | §5.1 forms and Petersson product; §8.2 (a) `θ_V`, (b) split places; §8.5 forms of parameter `l` as cusp forms: all present with these subjects | citation right |
| *Needs* of 7.2 against the changed line | line 2000 | `§§3.6, 5.1, 8.2 (b)` (Iwasawa decomposition, Petersson product, split places): already §5.1, same section as the repointed lines | consistent |

The rows for the untouched statements stand as in the previous review, of `803f4cc`.

- Cross-roadmap citations resolved for the changed passages (4): `AdelicUnitaryGroupsAndAlgebraicModularForms §5.1`, `§8.2 (a)`, `§8.2 (b)`, `§8.5`, read at this head. No citation of `§8.1` of that roadmap remains in this README.
- Siblings changed since `803f4cc` that this roadmap cites (AdelicUnitaryGroupsAndAlgebraicModularForms, IdelicReciprocityCountsAndCyclotomicClassGroups, WeilRepresentationsOnBanachSpacesOfData, HolomorphicDiscreteSeriesOfUnitaryGroups, NormsOfThetaLiftsAndExchangeIdentities): the changes were mapped to sections. Of the sections cited here only those of the first changed (1.1, 1.4, 3.1, 4.3, 4.4, 5.1, 8.2, 8.5); each hunk was read. What this roadmap uses is kept: the quotient measure of `Γ_V\G(s)` (now the definition in 3.1), class sums, 4.3 (c), 4.4 (d), the Petersson product, `θ_V`. Sections 7.1, 7.6, 8.1, 8.2, 8.4, 8.5 of IdelicReciprocityCountsAndCyclotomicClassGroups are untouched. This README uses neither the group-algebra representatives nor integration by cutoffs, so the sibling's reformulation of those changes nothing here.
- Citations of this roadmap by siblings at this head (§1.5 (c), §2.7, §3.3 (a), §3.6, §§4.1, 4.4, 4.5, 4.6, §§5.1, 5.3, §6.1 (a), §§6.8, 6.9, §7.2 (d), (e)): all sections present; no heading, layer or lettered statement removed or renumbered against the merge base (0 headings removed or added).
- Pull request's text: the paragraph on this roadmap was compared with the *Needs* lines of 1.4, 2.7, 3.3, 3.5, 6.9, 7.3, 7.4, 7.5 at the merge base and at this head; every clause holds. No file changes outside the family's folders.
- Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file declares nothing, so there is nothing to probe with one tactic or to compare with `#check`.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains; nothing shared. The change adds no object; the Petersson product and the quotient measure are owned by AdelicUnitaryGroupsAndAlgebraicModularForms §§3.1, 5.1 and cited here. Two other open pull requests conflict with this one in sibling READMEs only, not in this folder.
- Source independence: changed passages only; 2 passages compared, neither carries a source locator and both are the roadmap's own wording about a sibling section, none shared; largest share [ShortProof], 52 of about 110 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: 2.7 (a), 3.3 (a), 3.5 (c), (d) and 6.9 are stated as consequences of strong approximation (Kneser, Platonov), Siegel's main theorem (Siegel 1935; Weil 1965), the exact mass formula (Gan–Hanke–Yu 2001) and Hecke's functional equation (Tate 1950); Layers 2 and 4 are the Siegel–Weil and Rallis inner product formulas (Weil 1965; Rallis 1984, 1987; Li 1992). Rests on the README's Origins and References.

## Not verifiable

- The end of the pull request's description, after the point where the copy given to this review is cut: not read. The part read covers this roadmap.
- The sources of the Origins listed as not verifiable in the earlier reviews (Platonov–Rapinchuk, Tate, Weil, Braun, Siegel, Gan–Hanke–Yu, Kirschmer and others): untouched lines, texts not in the cache, not read again. The seeded sample falls in no changed passage.

Automatic checks set aside as false positives: the listing of elaborated signatures took the docstring line of `Suggested.lean` that begins with the word "theorem" followed by "2.7" for a declaration named `2.7`; the file declares nothing. A rerun of the checks without the list of the family's folders reports the sibling roadmaps' files as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication (52 of about 110 locators); four of its statements are derived from refereed theorems held by general roadmaps.
- Decision applied (quotient integration against the canonical quotient measure from the outset): this roadmap now cites the Petersson product at `AdelicUnitaryGroupsAndAlgebraicModularForms §5.1`, not at the comparison section 8.1; nothing beyond the two citations changed.
