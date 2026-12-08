# Review of PadicHodgeRegulators (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `30a5c54`, so this round checked the pull request's title and description against the head, and the README's citations against the suppliers that did change (PadicPeriodRings, PadicHodgeTheory, SelmerIwasawaCohomology). Every cited section still exists with the cited subject and no sentence of the description is contradicted by this folder's change, so the folder is accepted with no finding and no small correction. One format note is carried over; the standing point for a human is that Kato1993 and BK1990 could not be read.

## N01 — The conventions and the supplier contract still list PadicPeriodRings §§5.1–5.6 while every *Needs* line cites §§5.1, 5.5–5.6

The Conventions (line 25), the ownership paragraph (line 2449) and the supplier contract (line 2469) read "5.1–5.6", while the *Needs* lines of Layers 0 and 1 cite "5.1, 5.5–5.6" and no section of this README uses the maximal period rings of §§5.2–5.4. The wider range is not wrong (the supplier's §5.5 now needs §§5.1–5.4 itself, and its §§7.2, 7.4 need §§5.1–5.6); the contract would match the layers if it listed the same sections, and it could also name §2.8 and §§4.1–4.3, which the *Needs* lines of §§1.0 and 1.4 cite and the contract omits.

## Previous findings

The previous report (of `30a5c54`) had no finding (no R-numbered remark). Its other remark:

- N01 (contract lines wider than the *Needs* lines) — not repaired: lines 25, 2449 and 2469 are unchanged; written again as N01 above, a format note.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| Fundamental sequence `0→ℚₚ→B_e→B_dR/B_dR⁺→0` consumed from PadicPeriodRings §7.4 (supplier contract, line 2535) | K=ℚₚ, V=ℚₚ(1) after tensoring and taking invariants | H⁰=0; `D_cris^{φ=1}`: φ=p⁻¹ on `t⁻¹⊗v`, so 0; `D_dR/Fil⁰`=K, dim 1; `H¹_f(ℚₚ(1))` has dim [K:ℚₚ]=1 | True; supplier §7.4 at this head states the same sequence (`B_dR/Fil⁰B_dR`), unchanged since `30a5c54` |
| Fontaine's twisted sequence `0→ℚₚ(r)→FilʳB_cris→B_cris→0`, arrow `p⁻ʳφ−1` (line 2535) | r=1, 2 on `tʳ` | `φ(tʳ)=pʳtʳ` (supplier §5.1), so `p⁻ʳφ(tʳ)−tʳ=0`; `tʳ∈Filʳ` | True; kernel contains `ℚₚ·tʳ` as stated |
| Supplier §5.5, now holding the semistable tensor embedding (cited by the *Needs* lines as §§5.5–5.6) | branch c, uniformizer π with `πᵉ=p·v` | `e·log π=log p+log v=c+log v`, so `ℓ_c(π)=(c+log v)/e`; `ℓ_p=ξ/p−ξ²/(2p²)+…≡ξ/p mod Fil²`; `N(u_π)=N(u)/e=−1/e` | Consistent; the addition extends §5.5 and removes nothing this README cites |

The rows for the untouched statements stand as in the previous review, of `30a5c54`.

- Cross-roadmap citations resolved: the 14 lines of this README that cite PadicPeriodRings, against its README at this head: headings 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 all present with the cited subjects after the supplier's 116 changed lines (§5.5 gains the semistable tensor embedding, §7.2 the stable-period-line classification; §§2.8, 5.1, 6.x, 7.4 keep their statements). PadicHodgeTheory is cited by layer (0, 3, 6, and §§4–6, R07): all layers present. SelmerIwasawaCohomology §§4.7, 4.9, 4.26: headings present.
- Source locators checked against the text: 0 new. The folder has no changed passage, so no seeded target falls in one; the README flags no locator as unverified.
- Record: 10 layers at the merge base, none removed, retitled or added; no heading changed; `Suggested.lean` unchanged against `main` (no declaration removed, added or restated).
- Library declarations opened: none new (no Lean change).
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only.
- Dependency check: `depcheck: 46 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes 48 files, all under the roadmap folders it lists as its own.
- Title and description against the head: the folder's change against `main` (12 citation lines, no heading, no declaration) is covered by "updates the affected roadmap and Suggested.lean citations" and "Consumer repairs cover the reviewed Needs lists … References are narrowed where the consumed input is clear"; the migration table sends old §1.5 to §§3.1–3.3, old §2 to §§2.1–2.8, old §§4.1–4.3 to Layers 5–7, old §4.3's sequence to §7.4, which is what the 12 lines do; the eight layer titles listed are the supplier's headings; "gives the semistable embedding the branch parameter c∈K directly" and "unified in PadicPeriodRings §7.2" agree with §§5.5 and 7.2 at this head; the seven open pull requests whose heads conflict in this README (#4186, #4189, #4349, #4355, #4396, #4628, #4629) are all in the audit table with the stated order (they merge after and keep the migrated references). No sentence contradicted by this folder; no change of this folder left unstated.
- Downstream use: not repeated (incremental re-review; no statement altered).

Overlap check: read ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology; nothing shared. The semistable tensor embedding and the stable-period-line classification that moved into PadicPeriodRings §§5.5, 7.2 since `30a5c54` are stated nowhere in this README. No id dropped, no second copy.

Source independence: changed passages only; 0 changed passages in the folder, compared with 0 sources; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 1993, 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, cited in §§1.0 and 1.4: paywalled, not in the sources cache; its locators are untouched by this change.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the Kato1993 locators in §§1.0 and 1.4 (untouched by this change) rest on a text that is paywalled and was not read in this review.
- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: this README's citations were checked by subject against the new sections, and the numbers of main were not asked for.
