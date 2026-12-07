# Review of PadicHodgeRegulators (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `a7a9df2`: the proof route of §1.4 now cites PadicPeriodRings §2.8 for the general-base Tate–Sen calculation instead of the range §§2.1–2.8. The new citation was resolved against the PadicPeriodRings README at this head, and §2.8 states exactly the `H⁰` and `H¹` of `C_K(i)` that the route uses, so the folder is accepted with no finding. There is one small correction (a sentence of the description about DerivedModuleAlgebra §1.T.1 does not describe this folder) and one format note; the standing point for a human is that Kato1993 and BK1990 could not be read.

## C01 — The description says the DerivedModuleAlgebra §1.T.1 citations were replaced, but this README still carries them

The description states "Replaced the former DerivedModuleAlgebra §1.T.1 citations with the implemented Tau Ceti module-tower APIs". In this folder the *Needs* line of §1.4 (line 220) and the supplier contract (line 2469) cite "DerivedModuleAlgebra §1.T.1" exactly as on `main`, so a reader of the description expects a change here that the head does not make. The citations themselves are sound: DerivedModuleAlgebra's ownership section on `main` says that citations of §1.T.1 resolve to the Tau Ceti tower declarations in its supplier contracts. Either say in the description which roadmaps had the citation replaced (and that the others keep §1.T.1, which resolves through DerivedModuleAlgebra's own redirect), or replace the two citations here as well.

## N01 — Some *Needs* ranges into PadicPeriodRings are still wider than what Layer 1 uses

The prose of §1.4 now names §2.8, but its *Needs* line (line 220) still lists "§§2.1–2.8"; since §2.8 itself needs §§2.1–2.7 this is not wrong, only redundant. Likewise the ranges "§§5.1–5.6" in the *Needs* lines of §§0.1, 1.0–1.2 and 1.4 take in the maximal period rings of §§5.2–5.4, which Layer 1 does not use; "§§5.1, 5.5–5.6" would let an implementer start earlier.

## Previous findings

The previous report (of `a7a9df2`) had no finding (no R-numbered remark). Its other remarks:

- C01 (merge order against the overlapping open pull requests not stated) — repaired: the description now reads "Prefer landing this renumbering first, then rebasing the overlapping PRs onto main and retaining these section numbers", and names the four pull requests that change this README.
- N01 (§1.4 route cited §§2.1–2.8 where §2.8 is meant; wide §§5.1–5.6 ranges) — partly repaired: line 198 now reads "PadicPeriodRings §2.8's general-base Tate–Sen calculation"; the *Needs* ranges are unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.4 cup-product isomorphism `Fil⁰D_dR(V) ≃ H¹(K,B_dR⁺⊗V)`, route now via PadicPeriodRings §2.8 | V=ℚₚ; V=ℚₚ(1); V=ℚₚ(−1) | ℚₚ: graded pieces C(i), i≥0; §2.8 gives H⁰=K, H¹=K·[log χ] at i=0, else 0: K and K. ℚₚ(1): twists i≥1 only: 0 and 0. ℚₚ(−1): twist 0 occurs at i=1: K and K | True in all three; §2.8 parts 1–2 supply every graded input on the general base |
| §1.4 `ker(dualExp)=H¹_g` (cites the changed sentence) | V=ℚₚ | H¹(K,ℚₚ)→H¹(K,B_dR⁺)=K·[log χ]: an unramified class maps to 0 (C^{G_K}=K, H¹ of unramified characters trivialised by §2.8 part 3); log χ maps to the generator | Consistent with H¹_g(K,ℚₚ)=unramified classes |

The rows for the untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved: 1 changed (PadicPeriodRings §2.8, heading "2.8 Tate–Sen cohomology and the character criterion" at this head, arbitrary perfect residue field, parts 1–3) and the 11 other PadicPeriodRings citations of this README re-resolved against the supplier's headings (§§2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 all present after the supplier's own changes since `a7a9df2`, which touch §§4.1–5.2 and rename no heading). DerivedModuleAlgebra §1.T.1 resolves through that roadmap's redirect on `main`.
- Source locators checked against the text: 0 new. No seeded target (§§2.3, 4.7, 6.1, 7.7, 8.1, 8.6, 8.10, 8.21, 9.1, 9.10, 9.16, 9.17, 9.21, 9.23, 9.28) falls in or cites the changed passage; the README flags no locator as unverified.
- Record: 10 layers at the merge base, none removed, retitled or added; no heading changed; `Suggested.lean` unchanged (no declaration removed, added or restated).
- Library declarations opened: none new (no Lean change).
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only.
- Dependency check: `depcheck: 50 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the pull request's listed roadmap folders: none.
- Title and description against the head: the folder's change (12 citation lines against `main`) is covered by "updates the affected citations across the roadmaps"; one sentence does not fit this folder (C01).
- Downstream use: not repeated (incremental re-review; no statement altered).

Overlap check: read ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology; nothing shared. The change adds no object; the period rings, functors, Tate–Sen calculation and fundamental sequence stay owned by PadicPeriodRings and cited. No id dropped, no second copy; the four open pull requests whose heads conflict in this README are named in the description with the order.

Source independence: changed passages only; 1 changed citation line compared with 0 sources (a section number of another roadmap, no source wording); largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 1993, 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, cited in §§1.0 and 1.4: paywalled, not in the sources cache; its locators are untouched by this change.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the Kato1993 locators in §§1.0 and 1.4 (untouched by this change) rest on a text that is paywalled and was not read in this review.
