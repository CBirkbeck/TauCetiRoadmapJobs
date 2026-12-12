# Review of TannakianCategories (pull request #3922 at a2ef999)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder is unchanged since the previous review; this round read the pull request's title and description against the head, and they describe it correctly: the sentence on RelativeFarguesFontaine and VectorBundlesAndIsocrystals that the previous review asked to change now says that their comparisons are instances of the torsor dictionary. Nothing is left for a human to decide.

## Previous findings

The previous review (of `a6cd9c2`) had no finding; its one small correction:

- C01 — repaired: the description now reads "Its torsor dictionary over a Noetherian base has as instances the scheme-theoretic comparisons that RelativeFarguesFontaine and VectorBundlesAndIsocrystals state over O_E and ℤ_p", which agrees with "Scope and ownership". No new problem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.3, torsor dictionary over Noetherian `R₀` with the resolution property; the description calls the `O_E` and `ℤ_p` comparisons instances | `R₀ = O_E`, flat linear `G` (RelativeFarguesFontaine §7.0); `R₀ = ℤ_p`, smooth `G` (VectorBundlesAndIsocrystals Layer 6); `G = μ₂` over `ℤ[1/2]` | DVR: Noetherian, finite projective = finite free, so `Rep^proj = ` finite-free representations; `G` of finite type, so fpqc torsors are fppf; Kummer torsor of `u` has an `R`-point iff `u = x²` | Both are instances of §1.3; the description's sentence is true | none |

The rows for the untouched statements stand as in the previous review, of `a6cd9c2`.

- Title and description read against the head, sentence by sentence: the pull request adds the roadmap (not on main; 1085 lines added, 43 headings, 5 Lean declarations); the seven supplier roadmaps and the sections the description names (MotivesAndAlgebraicCycles Layer 6 and §§3.5–3.6, AlgebraicModuliForArithmeticGeometry §3.1 and Layer 4, SchemeAndStackFoundations Layer 1 and §2.3, PivotalSpherical, HopfologicalAlgebra §7.3, NonsymmetricTannakaReconstruction, QuantumGroupsAtRootsOfUnity) are those of "Exact supplier contracts"; the summary block's claims (faithful flatness over arbitrary fields in §2.2, the dimension criterion as a corollary in §4.4, descent through `comonadicExtendScalars` in §4.2, the resolution property in §1.3, pointed torsors and inner twists in §§5.2–5.3) are each what the named section states.
- Source locators checked against the text: 0; the folder has no changed passage and the description cites no locator.
- Library declarations opened: none; no Lean statement changed. The five elaborated signatures were compared with the previous review's reading: identical.
- Cross-roadmap citations resolved again after the merge of main, 24 headings: MotivesAndAlgebraicCycles §§3.5, 3.6, 6.1, 6.2, 6.3, 6.8; AlgebraicModuliForArithmeticGeometry §§3.1, 4.1, 4.2, 4.6, 4.9, 4.12, 4.20; SchemeAndStackFoundations §§1.1, 1.14, 1.15, 1.16, 1.24, 1.25, 2.3; HopfologicalAlgebra §7.3; QuantumGroupsAtRootsOfUnity §9.2 (now on main); RelativeFarguesFontaine §7.0; and NonsymmetricTannakaReconstruction §§1.0, 2.0 at its open head, which still names this roadmap as owner of the symmetric theory over a base.
- Automatic checks: all passed on this head. Against main the pull request changes nothing outside the folder.
- Elaboration of `TauCetiRoadmap/TannakianCategories/Suggested.lean`: four `sorry` warnings and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories, TensorFibreFunctorsAndReconstruction and HopfBraidingAndDoubles by scope, as in the previous review; no passage of the folder changed, no open pull request changes this roadmap or drops an id it cites; nothing shared beyond the cited owners (gerbes and bands: AlgebraicModuliForArithmeticGeometry Layer 4; reconstruction over a base algebra: NonsymmetricTannakaReconstruction §§1.0 and 2.0).

Source independence: changed passages only: 0 passages compared (the folder has no changed passage; the description copies no source); largest share Deligne 1990, 23 of 69 source mentions, as in the previous review; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: §4.4 states the theorems of Coulembier–Etingof–Ostrik (2023) and Deligne (2002) on symmetric tensor categories of moderate growth; Layers 2–3 are Deligne's (1990) reconstruction theorem and the gerbe of fiber functors, used for non-neutral categories such as motives. Rests on the README's summary and §4.4 and on the Introduction of Coulembier–Etingof–Ostrik.

## Not verifiable

- Nothing new: no source locator falls in a changed passage. As in the previous review, Saavedra Rivano 1972, III 3.2.5 was not read (cited only through Deligne–Milne 3.14), and Deligne 1990 is an image-only scan whose displays (3.2.1) and (3.5.1) are illegible.

## Source issues

- none

## For the human reviewers

- none
