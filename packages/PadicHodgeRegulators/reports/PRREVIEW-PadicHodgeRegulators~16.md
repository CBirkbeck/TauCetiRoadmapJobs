# Review of PadicHodgeRegulators (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `18b4017`: seven *Needs* and dependency lines of Layers 0 and 1 now cite PadicPeriodRings §§5.1, 5.5–5.6 instead of §§5.1–5.6, and the *Needs* line of §1.4 cites §2.8 instead of §§2.1–2.8. Every narrowed citation resolves at this head and still covers what the sections use (the maximal period rings of §§5.2–5.4 are used by no statement of this README, and reach it only through the supplier's own §§7.1–7.4), so the folder is accepted with no finding and no small correction. There is one format note; the standing point for a human is that Kato1993 and BK1990 could not be read.

## N01 — The conventions and the supplier contract still list PadicPeriodRings §§5.1–5.6 after the *Needs* lines were narrowed

The Conventions (line 25), the ownership paragraph (line 2449) and the supplier contract (line 2469) still read "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4", while every *Needs* line of the README now cites "5.1, 5.5–5.6" and no section mentions the maximal period rings of §§5.2–5.4. The wider range is not wrong (the supplier's §§7.1, 7.2 and 7.4 need §§5.1–5.6 themselves); the contract would match the layers if it listed the same sections, and it could also name §2.8 and §§4.1–4.3, which the *Needs* lines of §§1.0 and 1.4 cite and the contract omits.

## Previous findings

The previous report (of `18b4017`) had no finding (no R-numbered remark). Its other remarks:

- C01 (description on the DerivedModuleAlgebra §1.T.1 citations) — repaired: the description now reads "The obsolete DerivedModuleAlgebra §1.T.1 citations in PadicPeriodRings itself were replaced … other roadmaps may retain its explicit prose redirect", which is what this README does (lines 99, 220).
- N01 (wide *Needs* ranges into PadicPeriodRings) — repaired in the *Needs* lines: line 220 now reads "PadicPeriodRings §§2.8, 3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3", and lines 51, 65, 77, 99, 133, 156 read "5.1, 5.5–5.6"; the contract lines are N01 above.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §0.1 Tate vector `dᵣ=t⁻ʳ⊗vᵣ`, `φ(dᵣ)=p⁻ʳdᵣ` (*Needs* narrowed) | r=2; rescaling ε↦εᵃ, a∈ℤₚˣ | `φ(t)=pt` (supplier §5.1) gives φ(d₂)=p⁻²d₂; t↦at, v₂↦a²v₂ gives d₂↦d₂ | True; uses §§3.x, 5.1, 6.1 only, no maximal ring |
| §1.2 crystalline exact sequence `0→H⁰→D_cris→D_cris⊕D_dR/Fil⁰→H¹_f→0` (*Needs* narrowed) | K=ℚₚ; V=ℚₚ, ℚₚ(1), ℚₚ(2) | Alternating dimensions: ℚₚ: 1−1+1−1=0, 1−φ=0 so kernel=H⁰; ℚₚ(1): 0−1+2−1=0; ℚₚ(2): 0−1+2−1=0, 1−p⁻²≠0 | True in all three; inputs are B_cris with φ (§5.1), the filtration (§3), D-functors (§6.1), fundamental sequence (§7.4) |
| §1.4 `c⁺_{K,V}` via the graded pieces (*Needs* now §2.8) | V=ℚₚ, ℚₚ(1) | ℚₚ: twists i≥0, supplier §2.8 gives H⁰=H¹=K at i=0, 0 otherwise: K and K. ℚₚ(1): twists i≥1 only: 0 and 0 | True; §2.8 parts 1–2 give every graded input, and §2.8 itself needs §§2.1–2.7 |

The rows for the untouched statements stand as in the previous review, of `18b4017`.

- Cross-roadmap citations resolved: the 8 changed lines, against the PadicPeriodRings README at this head: headings 2.8, 3.1–3.3, 4.1–4.3, 5.1, 5.5, 5.6, 6.1–6.3, 7.1–7.4 all present with the cited subjects. The supplier's own *Needs* lines (§7.1: §§2.8, 3.1–3.3, 5.1–5.6; §7.2: §§5.1–5.6; §7.4: §§5.1–5.6) carry §§5.2–5.4 transitively; §6.1 needs §§3.1–3.3, 5.1, 5.5 only.
- Source locators checked against the text: 0 new. No seeded target (§§2.2, 2.3, 3.5, 5.3, 5.8, 6.4, 7.1, 7.10, 8.3, 8.16, 8.20, 9.4, 9.12, 9.19, 9.36) falls in or cites a changed passage (the change is in §§0.1, 1.0, 1.1, 1.2, 1.4 and touches section numbers of another roadmap only); the README flags no locator as unverified.
- Record: 10 layers at the merge base, none removed, retitled or added; no heading changed; `Suggested.lean` unchanged (no declaration removed, added or restated).
- Library declarations opened: none new (no Lean change).
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only.
- Dependency check: `depcheck: 45 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes 48 files in 43 roadmap folders, all of them the folders it lists as its own; nothing outside them.
- Title and description against the head: the folder's change against `main` (12 citation lines) is covered by "Consumer repairs cover the reviewed Needs lists … References are narrowed where the consumed input is clear"; the four open pull requests whose heads conflict in this README (#4355, #4396, #4628, #4629) are named with the order. No sentence contradicted by this folder.
- Downstream use: not repeated (incremental re-review; no statement altered).

Overlap check: read ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology; nothing shared. The change adds no object; the period rings, functors, Tate–Sen calculation and fundamental sequence stay owned by PadicPeriodRings and cited. No id dropped, no second copy.

Source independence: changed passages only; 8 changed citation lines compared with 0 sources (section numbers of another roadmap, no source wording); largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 1993, 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, cited in §§1.0 and 1.4: paywalled, not in the sources cache; its locators are untouched by this change.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the Kato1993 locators in §§1.0 and 1.4 (untouched by this change) rest on a text that is paywalled and was not read in this review.
