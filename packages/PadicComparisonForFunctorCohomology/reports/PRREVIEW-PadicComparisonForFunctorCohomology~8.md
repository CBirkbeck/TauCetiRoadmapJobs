# Review of PadicComparisonForFunctorCohomology (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `2e0177e`, together with the pull request's title and description read against this head. The folder is accepted: the two repairs (the chartedness clause of 8.1 (a) and of the Summary, and the remark on the name *v-descent* in 2.1) are correct and their citations resolve, and the description now states this roadmap's three new suppliers accurately. One small correction (the locator for the period isomorphism in 5.5) and one format note (reused symbols) are carried from the previous review, neither blocking. One question of scope is left for the human reviewers.

## C01 — Untouched text: the Origin line of 5.5 (lines 724–725) gives, for the period isomorphism, a locator that states only the primitive comparison

A reader who opens Scholze (2013) at "Theorems 1.3 and 5.1" for the period isomorphism finds only almost isomorphisms with `O⁺/p` coefficients (Scholze2013 line 83, p. 3; line 1279, p. 28, arXiv 1205.3463v2). The isomorphism with `B_dR⁺` coefficients is Theorem 1.6 (Scholze2013 line 123, p. 4), proved as Theorem 8.4 (line 2217, p. 48). A repair: "(Scholze (2013), Theorems 1.3 and 5.1 for the primitive comparison, Theorem 8.4 for the period isomorphism)".

## N01 — Symbols reused in Layer 8 and 6.5

`ι` names three maps: `ι_S` of 6.1; `ι_Y` of 8.1, whose proof route says "carried along `ι`" (line 1258); and `B_cris → B_max` in the proof route of 8.3 (lines 1347–1355), where `ι ⊗ 1` can be misread as `1 ⊗ ι_Y`. Line 953 writes the Hodge–Tate decomposition with `Vⁱ` where étale cohomology is meant. One option: `ι_Y` in 8.1's route, another letter for `B_cris → B_max`, and `Hⁱ_ét` at line 953.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 (previous) — repaired: 8.1 (a) now ends "For étale cohomology both hold for every proper `Y`, charted or not (…); (a) records what 5.3 gives through `ι_Y`"; the Summary drops "when `Y` is charted over `Ω`".
- C02 (previous) — repaired: 2.1 now reads "on perfectoid spaces (DiamondsAndVStacks §§D2.7, D2.8) and on perfect schemes (Bhatt and Scholze (2017), Theorem 4.1)".
- C03 (previous) — not repaired: the Origin line of 5.5 still reads "period isomorphism (Scholze (2013), Theorems 1.3 and 5.1)"; written again as C01 above.
- C04 (previous) — repaired: the description now has "PadicComparisonForFunctorCohomology gains three suppliers, all on main, which only the *Needs:* lines of its Layer 8 name".
- N01 (previous) — not repaired: lines 1258, 1349 and 953 are unchanged; written again as N01 above.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the source or supplier side | Result |
|---|---|---|---|---|
| 8.1 (a), added sentence | `Y` proper, not charted; `ℓ = p`, `Ω′ = Ω`; `ℙ¹`, `n = 2` | `Y_Ω` separated of finite type over `Ω`, `p` invertible; `ℚ_p(−1)`, dimension 1, action `χ⁻¹`, continuous | CohomologyOfFunctorsOnTestRings §8.3 (b) at this head: finite-dimensional for such `X`, no chart hypothesis; EtaleCohomologyFoundations §F.4.4 (finite generation over `ℤ_ℓ`), §F.4.6 (continuous `G_k` action) on main | true |
| 8.1 (a) against 5.3 | first sentence keeps "proper and charted" | 5.3 (a), (b) assume charted; transport along `ι_Y` gives exactly the charted case | 5.3 *In standard terms* names 8.1 (a); its "not used" remark on §§F.4.4, F.4.6 still holds for 5.3's proof | consistent |
| Summary (2), changed clause | `Y` proper | "finite-dimensional with a continuous Galois action", no chart hypothesis | holds for every proper `Y` by the row above; bijectivity of the period map stays under "charted" in 8.1 (b) | true |
| 2.1 remark, changed sentence | Bhatt–Scholze (2017) Theorem 4.1 | v-descent "on perfectoid spaces … and on perfect schemes" | agrees with the Origin line of 2.1 ("for perfect rings, Bhatt and Scholze (2017), Theorem 4.1"); DiamondsAndVStacks §§D2.7, D2.8 as before | true |
| Supplier contract line for EtaleCohomologyFoundations | sections listed against uses | "Conventions; … 5.2 and 5.3; 8.1 (a), 8.2, 8.3" | §F.4.2, F.4.5, F.4.4 at lines 123–124; §F.3 line 644; §F.4.4, F.4.6 lines 681, 1276; §F.2.2 lines 1303, 1336, 1361, 1385 | true |
| 5.5 Origin locator (carried) | Scholze (2013) Thms 1.3, 1.6, 5.1, 8.4 | "period isomorphism" at Thms 1.3, 5.1 | 1.3 (p. 3), 5.1 (p. 28): almost isomorphism, `O⁺/p`; 1.6 (p. 4), 8.4 (p. 48): `B_dR⁺` | C01 |
| Description, this roadmap's paragraph | each named section against the head and the merge base | *Needs:* of 8.2, 8.3: §F.2.2, PadicHodgeTheory §§0.1, 0.4, 0.5, 8.1; of 8.4: §§PD.5, PD.6; §§8.2, 8.3 and §§7.1, 7.2 cited at lines 642, 1269–1292, 1381 | merge base: the three roadmaps occur only in "not used" remarks, on no *Needs:* line | true |
| Description, counts and layer bullets | 22 roadmaps; 122 sections; 243 paragraphs; 8.1–8.4 | 22 READMEs of the family have a last layer of that title; their sections number 122; the change adds 243 paragraphs *In standard terms* | headings 8.1–8.4 of this README match the four bullets | true |

The rows of the previous review, of `2e0177e`, for the untouched statements stand as there.

- Previous points re-checked: 5 (3 repaired, 2 carried without change).
- Cross-roadmap citations resolved for the changed passages (5): CohomologyOfFunctorsOnTestRings §8.3 (b) at this head; EtaleCohomologyFoundations §§F.4.4, F.4.6 and DiamondsAndVStacks §§D2.7, D2.8 on main.
- Published locators read (4): Scholze (2013), Theorems 1.3, 1.6, 5.1, 8.4 (arXiv 1205.3463v2). The seeded sample falls in the changed passages only at 2.1 and 8.1; Bhatt–Scholze (2017), Theorem 4.1 was read in the previous review and not again.
- Merge base against head: unchanged since the previous review (seven layers keep id and title, Layer 8 added, no item removed); this change adds, removes or reorders no layer.
- Supplier order: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no upward line and no cycle. The change adds no supplier: EtaleCohomologyFoundations and CohomologyOfFunctorsOnTestRings were already cited.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged; 41 lines, a docstring and `import Mathlib`, no declaration) exits 0 with no warning; nothing to compare by `#check` and nothing to probe for padding.
- Changes outside the folder: none outside the ShortGRH family, whose folders are the pull request's own.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; shared: `Vⁿ` as `p`-adic étale cohomology (owner CohomologyOfFunctorsOnTestRings §8.3, cited by 8.1); `B_max`- against Fontaine-crystallinity (owner CrystallineRepresentationsAndKisinModules §7.2, cited by 8.3); PerfectoidQuotientsPartII shares nothing with the changed text. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages compared with 2 sources (the 2.1 sentence with Bhatt–Scholze (2017) as read in the previous review; the 8.1 (a) sentence and the Summary clause with Scholze (2013)), none shared; largest share Scholze (2013), 6 of about 31 published-source citations; the arrangement was not compared again, since the change adds, removes or reorders no layer (previous result: independent).

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013) and the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Faltings (1989), towards a Frobenius congruence relation in the line of Scholl (1990); rests on the README's Summary and Origin lines and on Scholze (2013), Theorem 1.3 and Corollary 1.8, read here.

## Not verifiable

- The sample targets outside the changed passages (1.1, 1.3, 3.1, 4.1, 5.1, 5.2, 5.4, 6.2, 6.4, 7.1, 7.4, 7.5, 8.4) were not read again against their sources: this is an incremental re-review and they are untouched.
- The description is longer than the part read: what follows its paragraph on OneSidedPrimeSumBoundsAndAdmissibleData was not checked.

## Source issues

- none

## For the human reviewers

- Scope: this roadmap's subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Faltings). The family it serves (README Summary, lines 3–9; References) follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication.
