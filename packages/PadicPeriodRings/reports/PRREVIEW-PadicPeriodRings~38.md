# Review of PadicPeriodRings (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `4c02328`: the previous review had no finding, and its one small correction is repaired. The *Sources* line of §3.1 now carries the second locator that `main` has for the density of `ι(K̄)` in `B_dR⁺` (Colmez–Nizioł, Proposition 2.13(ii), p. 11), with a reference entry, and the three locators the change adds (that one, and pp. 119 and 117 for Proposition 3.6 and Theorem 3.1(iii) of Colmez's Padova paper) were each read in the source and are correct. No finding, no small correction and no format note. Nothing new is left for a human to decide.

## Previous findings

- C01 — repaired: the *Sources* line of §3.1 ends "See also Colmez–Nizioł, Proposition 2.13(ii), p. 11 of the author manuscript, for the statement over general `K`", and the References have the entry.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 density of `ι(K̄)` in `B_dR⁺` (cited by the changed *Sources* line) | `m=1`; the `J`-adic topology as wrong variant; `K` not finite over `ℚ_p` | `m=1`: quotient is `C_K`, `K̄` dense by construction. `J`-adic: closure of `ι(K̄)` mod `J` is `K̄≠C_K`, not dense, so the inverse-limit Banach topology is needed and is what is stated. General `K`: source row below | true as stated | none |
| New locator: Colmez–Nizioł, Proposition 2.13(ii), p. 11 | hypotheses on `K` in the source | §2.3 opens "`K` is arbitrary" under §1.3.3 (complete DVR, characteristic 0, perfect residue field); the finiteness `[K:ℚ_p]<∞` of §2.2 is lifted; item (ii) is the density; proof cites Colmez 2012 | supports "over general `K`" | none |
| New page: Proposition 3.6, p. 119 | running head of the page carrying the statement | statement under the running head "Une construction de `B_dR⁺` 119" | correct | none |
| New page: Theorem 3.1(iii), p. 117 | running head of the page carrying the density item | density item under running head 117, between the item on the quotient isomorphism and item (iv) | correct | none |

The rows for the statements not listed here stand as in the previous review, of `4c02328`.

- Source locators checked against the text: 3, all that the diff adds (none of the seeded sample falls in the changed passages). Colmez–Nizioł, Proposition 2.13(ii): `CN25 line 489–495`, printed p. 11, manuscript dated November 24, 2024 (`CN25 line 45`); conventions at `CN25 line 331–332`. Colmez 2012, Proposition 3.6: `Colmez12 line 379`, printed p. 119 (`Colmez12 line 358`); Theorem 3.1 density item: `Colmez12 line 294`, printed p. 117 (`Colmez12 line 291`).
- Journal data of the new reference entry (Duke Mathematical Journal 174 (2025), 2203–2301): agrees with the arXiv record of the paper (final version, to appear in Duke) and a 2025 citation of it; the publisher's page was not opened.
- Move of VectorBundlesAndIsocrystalsPartII §0.8: with this change every locator §0.8 has on `main` is in §3.1; the rest stands as compared in the previous review.
- Files changed outside the folder since `4c02328`: two READMEs, both in roadmap folders of this pull request. CstConjectureForDaggerVarieties: one sentence of its supplier contract reworded ("This roadmap's §5.1"), still citing PadicPeriodRings §3.1. VectorBundlesAndIsocrystalsPartII §3.5: the *Needs:* line of the bounded-denominator statement for additive analytic cocycles drops PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4; the statement and its route are coefficient estimates on power series over `O_C` and use no period ring, so no needed citation of this roadmap is lost. The pull request changes nothing outside `TauCetiRoadmap/`.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`. The file is unchanged since `4c02328`; the diff changes no Lean statement, so the one-tactic probe and the signature comparison were not rerun.
- Pull request text against the head: the change adds locators only; no sentence of the title or description is contradicted and no change is left unstated.
- Automatic checks: all pass except one process-word hit (set aside below).

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the period rings, invariant functors and predicates are owned here and imported there. The algebraic-closure lift and the density of its image are owned by PadicPeriodRings §3.1 and imported by PadicHodgeTheory §0.3, VectorBundlesAndIsocrystalsPartII §0.8 and, through it, CstConjectureForDaggerVarieties §5.1. Eight other open pull requests change this README and conflict with this head; by the decision of the human reviewers, citations are brought to the new numbers by whichever merges second, and the description says so for the closest of them.

Source independence: changed passages only; 2 passages compared with 2 sources (the changed *Sources* sentence and the new reference entry against Colmez–Nizioł §2.3 and Colmez 2012 §3), none shared: the change is locators and bibliographic data; largest share Brinon–Conrad, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Colmez, Une construction de `B_dR⁺`, the label "(iii)" of the density item of Theorem 3.1: the recognised text of the open copy garbles the item labels; the item is there, on printed p. 117, directly before item (iv) (as in the previous review).
- The printed pages 2203–2301 of the Duke Mathematical Journal version of Colmez–Nizioł: the published version was not opened; the README's locator is into the author manuscript, which was read.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers was applied: the reuse of ids of `main` is not raised; the change since `4c02328` removes or renumbers nothing.
- The decision of 2026-12-08 moving VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1 was applied: §0.8 keeps its number and title and cites §3.1; the lift, the density theorem, all five checks and now every source locator of `main` are in §3.1.
