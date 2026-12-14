# Review of VectorBundlesAndIsocrystalsPartII (pull request #5289 at a5f76ee)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `95512ee`, and of the pull request's title and description against this head. The Summary's third-direction paragraph now says that the direction rests on the parent's bounded-target statement, which is what §6.1, §6.4 and the supplier contracts cite, so the earlier small correction is repaired; the title and description agree with the folder's change. There is no finding and no small correction; one format note (the locator wording in §2.15) is carried over and does not block. Nothing is left for a human to decide.

## N01 — The locator in §2.15 is still written "Theorem 9.8 proof, p.57"

In the second paragraph of §2.15 (line 502) the locator reads "(the presentation used in CN25, Theorem 9.8 proof, p.57)". The rest of the README writes "Corollary 3.18 and proof, p. 18" and "proof of Lemma 3.26, pp. 19–20"; "(the presentation used in the proof of CN25, Theorem 9.8, p. 57)" would match.

## Previous findings

- none: the review of `95512ee` had no finding (no R-numbered point).
- Its small correction C01 — repaired: line 11 now reads "This direction rests on the parent's statement that every VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for a single `N`."
- Its format note N01 — not repaired: line 502 still reads "Theorem 9.8 proof, p.57"; written again as N01.

## Verified sound

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Summary, line 11 (changed): the third direction rests on the parent's statement that a VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for one `N` | `W = ℚ_p`, `f(1) = t^(−3)`; the parent at this head; the three places of this README that use it | `f_Λ(ℚ_p) = ℚ_p·t^(−3)`: inside `t^(−3)B_dR⁺(Λ)` for every `Λ`, not inside `t^(−2)B_dR⁺`; so one `N = 3`, depending on `f` only | Parent, Layer 5, *Bounded period targets of BC maps* (heading present at this head): one `N ≥ 0` for every sympathetic `Λ`, any BC `W`; cited by §6.1 `*Needs:*` (line 1048), §6.4 `*Needs:*` (line 1093), supplier contracts (line 1217) | Agree; no gap wording remains in the README | none |
| §6.1 (cited by the changed sentence; in the sample): `h(W) = Hom_VS(W, B_dR)` and `Hom_VS(W, B_dR⁺) ⊗ B_dR → h(W)` is an isomorphism | `W = ℚ_p`; `W = B_m` | `ℚ_p`: `B_dR⁺ ⊗_(B_dR⁺) B_dR = B_dR`, and `h(ℚ_p) = B_dR` (`f ↦ f_C(1)`); `B_m`: `0 ⊗ B_dR = 0` and `h(B_m) = 0` by torsion vanishing | Surjectivity is exactly the one-`N` statement: `f = t^(−N)g`, `g` valued in `B_dR⁺` | Agree | none |

The rows of the previous review for the untouched statements (§2.15, §6.4, §6.6 and the others) stand as in the previous review, of `95512ee`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary (line 11) | VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps* ("the parent's statement") | yes, at this head (added by this pull request) | yes: one `N` for every `Λ`, every BC `W`, maps not assumed continuous or period-linear | the unit's text gained a proof outline since `95512ee`; its statement is unchanged |

- Source locators read: CN25, Corollary 3.18 and proof (printed p. 18), which the changed sentence's statement rests on, as checked in the previous review; nothing new is cited. The README flags no locator as unverified.
- Seeded sample: §6.1 is the only sampled target the changed sentence bears on and was recomputed (table); the other fourteen lie in untouched text.
- Library at the pins: the change names no Lean declaration; `Suggested.lean` is unchanged (a structure and two theorems), and its three elaborated signatures agree with the README statements as before.
- Cross-roadmap citations resolved: 1 (table above), plus the consumer's citation CstConjectureForDaggerVarieties §5.4 → §2.15, present at this head.
- Record: 7 layers at the merge base, 7 at this head with the same ids and titles; one heading added (§2.15), none removed.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 62 and 83), nothing else.
- Pull request text against this head: title count 55 = 35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 as the bullets give them; 35 new units in 12 suppliers as the table lists them; the rows for this roadmap (§2.15, for CstConjectureForDaggerVarieties) and for the parent (*Bounded period targets of BC maps*, for this roadmap) agree with the head; the change against the base (41 lines, one heading added, no declaration changed, no layer removed) is a gap declaration turned into a citation plus §2.15, both stated. The description is quoted cut; what follows the cut was not read. The pull request changes nothing outside the folders named as its own.

Overlap check: read CstConjectureForDaggerVarieties, PadicPeriodRings, PadicHodgeTheory and VectorBundlesAndIsocrystals. Two objects are shared, each with one owner: the dense finite-length presentations of period Pairs are this roadmap's §2.15, cited by CstConjectureForDaggerVarieties §5.4; the bounded period targets are VectorBundlesAndIsocrystals, Layer 5, cited here. One other open pull request changes this roadmap (the marking of core roadmaps) and the two heads merge cleanly. No open pull request drops an id this roadmap cites. The one listed multiple addition (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 1 passage (the changed Summary sentence) compared with 1 source, CN25 (Corollary 3.18 and proof), none shared beyond the formula `t^(−N)B_dR⁺` that the mathematics forces; largest share CN25, as in the previous review (64 of 99 locators); no layer added, removed or reordered, so contents not compared again.

Research link: Layers 0–1 are Fontaine's almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), built for their `C_st`-conjecture; §2.15 is the presentation step in their proof of Theorem 9.8. Rests on the README Summary and CN25, p. 57.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
