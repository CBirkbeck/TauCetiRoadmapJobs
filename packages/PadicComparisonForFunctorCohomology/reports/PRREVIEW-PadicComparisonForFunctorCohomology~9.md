# Review of PadicComparisonForFunctorCohomology (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `c985849`, together with the pull request's title and description read against this head. The folder is accepted: the one change, the locator for the period isomorphism in the Origin line of 5.5, is correct against Scholze (2013), and the title and the description's account of this roadmap agree with the head. No finding and no small correction; one format note (reused symbols) is carried from the previous review and does not block. One question of scope is left for the human reviewers.

## N01 — Symbols reused in Layer 8 and 6.5

`ι` names three maps: `ι_S` of 6.1; `ι_Y` of 8.1, whose proof route says "carried along `ι`" (line 1259); and `B_cris → B_max` in the proof route of 8.3 (lines 1348–1356), where `ι ⊗ 1` can be misread as `1 ⊗ ι_Y`. Line 954 writes the Hodge–Tate decomposition with `Vⁱ` where étale cohomology is meant. One option: `ι_Y` in 8.1's route, another letter for `B_cris → B_max`, and `Hⁱ_ét` at line 954.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for here.

- C01 (previous) — repaired: the Origin line of 5.5 now reads "(Scholze (2013), Theorems 1.3 and 5.1 for the primitive comparison, Theorem 8.4 for the period isomorphism)"; each locator states what it is cited for.
- N01 (previous) — not repaired: the three uses of `ι` and `Vⁱ` are unchanged (now lines 1259, 1348–1356 and 954); written again as N01 above.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the source or supplier side | Result |
|---|---|---|---|---|
| 5.5 Origin line, changed locators | Scholze (2013) Theorems 1.3, 5.1, 8.4 (arXiv 1205.3463v2) | "Theorems 1.3 and 5.1 for the primitive comparison, Theorem 8.4 for the period isomorphism" | 1.3 (line 83, p. 3) and 5.1 (line 1279, p. 28): almost isomorphism, `O⁺/p` coefficients; 8.4 (line 2217, p. 48): Galois-equivariant isomorphism with `B_dR⁺` | true |
| 5.5 (c) against its Origin and *In standard terms* | `Y` proper and charted; `K` flat over `Λ`, a `ℚ_p`-algebra | `J_Y : K ⊗ Vⁿ(Y) → Hⁿ(S ↦ Y(S), Ψ)` bijective; "adapted from", and "not stated as a period isomorphism of the literature" | Theorem 8.4: `Hⁱ(X_k̄, L) ⊗ B_dR⁺ ≅ Hⁱ(X_k̄, 𝕄)`, proper smooth over discretely valued `k`; same shape, different target | consistent; no claim of identity |
| Description, this roadmap's bullets and supplier paragraph | each named section against the head and the merge base | *Needs:* of 8.2, 8.3: EtaleCohomologyFoundations §F.2.2, PadicHodgeTheory §§0.1, 0.4, 0.5, 8.1; of 8.4: DerivedDeRhamCohomology §§PD.5, PD.6; §§F.3, F.4.2, F.4.4–F.4.6 at lines 123, 644, 681, 1277 | headings 8.1–8.4 match the four bullets; CohomologyOfFunctorsOnTestRings §§8.2, 8.3 at lines 642, 1270–1293; CrystallineRepresentationsAndKisinModules §§7.1, 7.2 at lines 1346–1382 | true |
| Title | 22 roadmaps; a last layer | Layer 8 "Comparison with the standard theory" is this README's last layer | 0 headings removed, 5 added against the merge base; no Lean declaration changed | true |

The rows of the previous review, of `c985849`, for the untouched statements stand as there.

- Previous points re-checked: 2 (1 repaired, 1 carried without change).
- Published locators read (3): Scholze (2013), Theorems 1.3, 5.1, 8.4. The seeded sample does not fall in the changed passage (5.5 is not in it).
- Cross-roadmap citations: the change adds none; the description's section lists for this roadmap were matched against the README's citation lines (EtaleCohomologyFoundations, PadicHodgeTheory, DerivedDeRhamCohomology, CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules).
- Merge base against head: seven layers keep id and title, Layer 8 added, no item removed; this change adds, removes or reorders no layer.
- Supplier order: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no upward line and no cycle. The change adds no supplier.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged; 41 lines, a docstring and `import Mathlib`, no declaration) exits 0 with no warning; nothing to compare by `#check` and nothing to probe for padding.
- Changes outside the folder: none outside the ShortGRH family, whose folders and index are the pull request's own; the index's change since `c985849` concerns ThetaFunctionsAndUnitsOfCMLattices only.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; shared: `Vⁿ` as `p`-adic étale cohomology (owner CohomologyOfFunctorsOnTestRings §8.3, cited by 8.1); `B_max`- against Fontaine-crystallinity (owner CrystallineRepresentationsAndKisinModules §7.2, cited by 8.3); PerfectoidQuotientsPartII shares nothing with the changed text. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage (the Origin line of 5.5) compared with 1 source (Scholze (2013), at Theorems 1.3, 5.1 and 8.4), none shared; largest share Scholze (2013), 6 of about 31 published-source citations; the arrangement was not compared again, since the change adds, removes or reorders no layer (previous result: independent).

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013) and the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Faltings (1989), towards a Frobenius congruence relation in the line of Scholl (1990); rests on the README's Summary and Origin lines and on Scholze (2013), Theorem 1.3 and Corollary 1.8, read in the previous review.

## Not verifiable

- The sample targets (1.2, 1.3, 2.1, 4.2, 5.1, 6.1–6.5, 7.2, 7.4, 7.5, 8.1, 8.4) were not read again against their sources: this is an incremental re-review and none lies in the changed passage.
- The description is longer than the part read: what follows the start of its sentence on the paragraph *In standard terms* of 7.5 of CohomologyOfFunctorsOnTestRings was not checked.

## Source issues

- none

## For the human reviewers

- Scope: this roadmap's subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Faltings). The family it serves (README Summary, lines 3–9; References) follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication.
