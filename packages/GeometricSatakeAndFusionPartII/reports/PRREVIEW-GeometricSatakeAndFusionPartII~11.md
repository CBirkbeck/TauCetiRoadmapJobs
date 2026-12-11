# Review of GeometricSatakeAndFusionPartII (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `cd43131`. The one finding of the previous review is repaired: `Suggested.lean` now states the flatness of the standard `GL` lattice-chain incidence model of §2.5 on Tau Ceti's `standardChainScheme`, and the docstring, §2.5 and the "From Tau Ceti" contract describe the pinned library correctly. No finding remains; there are two small corrections (one carried) and two format notes (both carried), none blocking. Nothing is left for a human to decide.

## C01 — The README still declares 39 supplier gaps inherited from `main`

Unchanged from the previous review: the README has 40 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions, and this pull request is not asked to close them. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## C02 — `flat_standardChainScheme_hom` carries hypotheses that its truth does not use

An implementer may look for the place where `hq : q ≤ h`, the finite residue field or characteristic zero enter, and there is none. For `q > h` the Grassmannian of rank-`q` quotients of `O^h` is empty, so the incidence scheme is empty and flat. The source, GORGL Theorem 4.5.3 and Corollary 4.5.4 (GORGL line 1406, line 1414), takes `O` a complete discrete valuation ring with perfect residue field (GORGL line 724), with no condition on the characteristic. The Lean statement agrees with the README's standing convention (`F` finite over `ℚ_p`), so nothing stated is wrong. The author would either drop `hq` and replace `[CharZero O]` and `[Finite (IsLocalRing.ResidueField O)]` by a perfect residue field, saying in §2.5 that the flatness holds in that generality, or keep the signature and say in the docstring that the hypotheses are the roadmap's standing ones and not needed for the statement.

## N01 — §7.9's route (line 1001) writes `t_μ` and "the Weyl orbit of μ", where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`; "p.43" and "p.49" lack the space used elsewhere. Carried, untouched text.

## N02 — 117 lines of the README give locators by line number in a text extraction (for example "GORGL line 1406" in the sentence of §2.5 this change rewrote), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Carried.

## Previous findings

- R01 — repaired: "One headline is statable at the pins and is stated below: the flatness of the standard `GL` lattice-chain incidence model of §2.5, on Tau Ceti's `TauCeti.AlgebraicGeometry.standardChainScheme`"; the theorem is declared and elaborates; the contract names `transitionScheme` and `standardChainScheme`.

The previous report's C01 (inherited gaps) is not repaired and is written again as C01; N01 and N02 are untouched and written again; the docstring now says "no affine Schubert variety", as N02 suggested.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| `flat_standardChainScheme_hom` (§2.5, GL flatness) | `r=1`; `h=2, a=(0,1), q=1`; `q=h`; `q=0`; `h=0` | Grassmannian of `O^h` (library proves the projection is an isomorphism), flat; special fibre two `P¹` meeting in a point, generic fibre `P¹`, flat; `Spec O`; `Spec O`; no strictly increasing `a` with `r ≥ 1`, vacuous | true in each | none |
| same, hypothesis `hq` | `q > h` | no rank-`q` quotient of `A^h` over a nonzero `A`: empty scheme, flat | holds without `hq` | C02 |
| same, base ring | GORGL line 724 against the signature | source: complete DVR, perfect residue field; Lean: complete DVR, characteristic 0, finite residue field = `O_F`, `F/ℚ_p` finite (README Conventions) | Lean equals README, inside the source | C02 |
| same, the object is the local model | transitions of `standardChainTransition`; last index | diagonal `π` on `[a i, a(i+1))`, last step the complement of `[a 0, a(r−1))`; product around the period `π·1` (`prod_ofFn_standardChainTransition`) | periodicity map included; a chain without it is excluded | none |
| §2.5 sentence: incidence scheme is `standardChainScheme` with quotient rank `h−d` | `h=2, d=1` | rank-1 summands `F_i ⊂ Λ_i⊗R` ↔ rank-1 quotients, `q=1=h−d`; transitions carry `F_(i+1)` into `F_i` on both sides | agree | none |
| "From Tau Ceti": no flatness, no generic-fibre identification, no symplectic chain model at the pin | pinned Tau Ceti `f98bd9c` | `LocalModel/` holds `StandardChain.lean` only; its docstring leaves flatness and generic fibre untreated; no `Flat` statement on either scheme; `schemeIsotropicLocus` is on one module | true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `cd43131`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | ReductiveGroupsPartII RG2.3 | yes, at this head ("Layer RG2.3: parahoric and congruence group schemes") | yes (unchanged citation) | |
| §2.5 | ModularCurves §0G | yes, on `main`: its table of former labels gives Layer 0G as Layer 0.7 | yes (the relative Grassmannian; names `Module.Grassmannian.scheme`) | |
| §2.5 | GeometricSatakeAndFusion GS0, §0.29 | yes, on `main`, under that title | yes (unchanged) | |
| §2.5 | GeometricSatakeAndFusion GS0, §0.41 | yes, on `main`, under that title | yes (unchanged; the splitting used for the Schubert ideals) | |
| §2.5 | SchemeAndStackFoundations §§0.8 and 1.1 | yes, at this head | yes (§0.8: reduced with every component dominating a Dedekind base is flat, the last step of the route; §1.1 descent) | this pull request changes that README elsewhere; both headings stand |

- Changed passages checked: 5 README passages (the §2.5 statement and its *Needs:* line, the Layer 2 Dependencies, the Scope sentence, the "From Tau Ceti" paragraph) and `Suggested.lean` (import, docstring, one theorem). `PROGRESS.md` and `STATUS.md` differ from `cd43131` only by the merge of `main`; against `main` the folder changes `README.md` and `Suggested.lean` alone.
- Source locators checked against the text: 2 (GORGL Theorem 4.5.3 and Corollary 4.5.4, at GORGL line 1406 and line 1414; the base ring at GORGL line 724). No target of the seeded sample has a changed statement, and the README flags no locator as unverified.
- Library declarations opened at the pin (`f98bd9c`): `standardChainStep`, `standardChainTransition`, `prod_ofFn_standardChainTransition`, `standardChainScheme`, `isIso_transitionSchemeπ_standardChainTransition` (`TauCeti/AlgebraicGeometry/LocalModel/StandardChain.lean`); `transitionScheme`, `transitionSchemeHomEquiv` (`TauCeti/AlgebraicGeometry/Schubert/AffineFlag/Basic.lean`); `Module.Grassmannian.schemeIsotropicLocus` (`TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean`).
- Cross-roadmap citations resolved: 5 (table above).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed. Nothing outside `TauCetiRoadmap/` changes.
- Elaboration of `Suggested.lean`: `sorry` the only warning. The elaborated type of `flat_standardChainScheme_hom` keeps every binder (it uses no section variable) and agrees with §2.5. One-tactic probe: decided by reading; the conclusion is a flatness no library statement gives (no `Flat` statement on `transitionScheme` or `standardChainScheme` at the pin), so it is not padding. The library near-matches are general flatness criteria, none a match.
- Headlines: the one statable headline is stated; the docstring names each other headline with its missing carrier, and its bullet for §2.5 now names the `GSp` model and the generic diagonal as lacking, which the pin confirms.
- The pull request's text: the paragraph on this folder says the file states one theorem on `standardChainScheme`, imports that module, and that §2.5 and the contract name `transitionScheme` and `standardChainScheme`; this agrees with the head.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII as in the previous review; nothing shared. No open pull request drops an id this README cites; the ids two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; 2 passages compared with 1 source (the §2.5 sentence and the theorem's docstring against GORGL §4.1 and Theorem 4.5.3), none shared; largest share KPZ, 88 of 431 source mentions as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The count in the pull request's title (105 supplier gaps closed across all its folders) was not recounted; this folder's share (three contracts removed) is unchanged.

## Source issues

- none

## For the human reviewers

- none
