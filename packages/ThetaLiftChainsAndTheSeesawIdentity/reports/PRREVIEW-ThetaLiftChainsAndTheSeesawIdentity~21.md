# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** Accepted, with no finding. The folder has not changed since `619b15a`, so this round read the title and the description against the folder's change from `main` and resolved the cited supplier sections again where the suppliers changed. The description now has a paragraph for this roadmap, and each of its seven statements agrees with the head, which settles the earlier small correction. Three format notes remain from the previous review, none blocking; the human reviewers decide on the title's "seesaw identity" and on the scope of the main source.

## N01 — The introduction to Layer 4 does not list what Layer 4 now rests on

The introduction (lines 1817–1824) names AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.4, 10.7, 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. 4.1 (b) also uses WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1, 5.6. The list could add these three.

## N02 — README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 and is also cited in 4.1 (c) (line 1948). Li (1990) is listed for 2.3 and 2.17 and is also cited in the Conventions (line 219), 2.4 (line 690) and 2.15 (line 1064).

## N03 — In the *In standard terms* paragraph of 2.19 (lines 1225–1228), two identifications are left to the reader

GanGrossPrasadUnitaryGroups §1.2 embeds `H = N ⋊ U(W)` in `U(V) × U(W)` by `(u, g) ↦ (u·i(g), g)`, so `R_0` is the image of `H` under the first projection, and "`r = ϱ`" is that section's `r` (the number of hyperbolic planes), not this roadmap's rank `r` of the Conventions. "`R_0` is the image in `U(Y_0)` of the Bessel subgroup `H`" and "with `r = ϱ` there" would say both.

## Previous findings

The previous review (at `619b15a`) had no finding, one small correction and three format notes.

- C01 — repaired: the description has a paragraph "ThetaLiftChainsAndTheSeesawIdentity 4.1 (b) is retitled under its letter, from 'The degenerate seesaw' to 'Adjointness' …" covering 2.19, 3.18, 3.20 and 4.1 (b), (c), and lists 4.1 (b), (c) among the comparison-layer derivations.
- N01 — not repaired: the introduction to Layer 4 is unchanged; written again above as N01.
- N02 — not repaired: the References are unchanged; written again above as N02.
- N03 — not repaired: the paragraph of 2.19 is unchanged; written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "4.1 (b) is retitled under its letter, from 'The degenerate seesaw' to 'Adjointness'" | diff of the folder against `main` | removed line "(b) *The degenerate seesaw.*", added line "(b) *Adjointness.*"; 0 headings removed or added | agrees | none |
| Description: the route of 4.1 (b) "adds MetaplecticAutomorphicForms §5.1 (Theta kernel) and §5.6 (Global theta lift) to the supplier contracts" | README on `main` and at head | `main`: 0 citations of §5.x of that roadmap; head: §5.1, §5.6 in the *Needs* of 4.1 and in the contract; headings "5.1 Theta kernel", "5.6 Global theta lift" on `main` | agrees | none |
| Description: "4.1 (c) adds the last pair of the chain, at which there is no unfolding" | `m = 2ϱ + 2`; `m = 2` | `2i + 2 = m` gives `i = ϱ`; string of `Y_k` has `m − 1 − k` vectors: `1, 0, 0` for `k = m−2, m−1, m`; `m = 2`: `i = 0`, the only pair | agrees | none |
| Description: the origin of 3.18 reads (a) as §7.3 (c) of WeilRepresentationsOnBanachSpacesOfData, "which its *Needs* now names" | diff; supplier at head | *Needs* of 3.18 gains "§7.3"; heading "7.3 Arrows: lifts of forms, transposition and adjointness" at head; `main` *Needs* was "2.15, 2.19, 3.1, 3.14, 3.15, 3.16" | agrees | none |
| Description: the remark under 3.20 on SeesawForThetaChains §§6.2a–6.2d | supplier on `main` | headings 6.2a, 6.2b, 6.2c, 6.2d and 6.3 present in `RiemannHypothesisForDirichletLFunctions/SeesawForThetaChains`; the remark is the added text after "does not derive 3.20 from that identity" | agrees | none |
| Description: 2.19 *In standard terms* "creates no dependency", GanGrossPrasadUnitaryGroups §4.1 and §1.2 | diff; supplier on `main` | no *Needs* line or contract gains GanGrossPrasadUnitaryGroups; headings "1.2 Bessel subgroups and their characters", "4.1 Global periods and their character law" on `main` | agrees | none |
| Description: "now covers the 25 roadmaps of the family" | folders the pull request changes | this folder and 24 others | agrees | none |
| Description, table of newly cited general roadmaps: no row for this roadmap | proof layers 1–3 of the diff | the only new *Needs* citation in Layers 1–3 is WeilRepresentationsOnBanachSpacesOfData §7.3 (a family roadmap already cited); the new MetaplecticAutomorphicForms sections stand in Layer 4 | no row needed | none |

The rows for the roadmap's statements stand as in the previous review, of `619b15a`: the folder is unchanged.

- Folder: 0 lines changed since `619b15a`; 102 lines against `main` (73 insertions, 29 deletions), README only; no heading, layer or Lean declaration removed, retitled or added.
- Description statements about this folder checked against the diff: 7 in its own paragraph, 1 list entry, the count of roadmaps and the table; all agree. The description is cut in the quote after the section on CrystallineRepresentationsAndKisinModules; what follows was not read.
- Suppliers changed since `619b15a` that this README cites (WeilRepresentationsOnBanachSpacesOfData, AdelicUnitaryGroupsAndAlgebraicModularForms, HolomorphicDiscreteSeriesOfUnitaryGroups, IntegralRepresentationsOfGeneralLinearGroups, OneSidedPrimeSumBoundsAndAdmissibleData): diffs read; no heading changed, and no changed passage lies in a section this README cites (the changes are in §3.4, §3.3 (a), §4.1 and §9.5 (b), §§4.4, 5.3, 5.4 and the contracts, and a method remark before 6.2 respectively; this README cites §§7.2, 7.3, 6.x, 8.x, 10.x; §§1.1, 4.4, 8.5; §§8.2, 8.6, 9.9).
- Cross-roadmap citations resolved again: 12 headings (MetaplecticAutomorphicForms §§5.1, 5.6, 6.15; GanGrossPrasadUnitaryGroups §§1.2, 4.1; SeesawForThetaChains §§6.2a–6.2d, 6.3 on `main`; WeilRepresentationsOnBanachSpacesOfData §§7.3, 8.7, 10.6 at this head).
- Library declarations opened: none; `Suggested.lean` declares nothing (27 non-empty lines, docstring and namespace), so no one-tactic probe and no `#check` comparison applied.
- Files changed outside the family: none; the family index is unchanged since `619b15a`.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no message.

Overlap check: read SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms (the cited sections and what changed since `619b15a`); nothing shared is newly owned. Bessel subgroups and periods: GanGrossPrasadUnitaryGroups. Theta kernel, global theta lift, seesaw identity: MetaplecticAutomorphicForms. Transfer of Bessel and Fourier–Jacobi periods: SeesawForThetaChains. No open pull request changes this roadmap or drops an id it cites; ownership against the open revisions of SeesawForThetaChains and SiegelWeilAndRallisFormulasOnUnitaryGroups was not checked at their heads.

Source independence: changed passages only; the folder has no changed passage since `619b15a`, so 0 passages compared this round (the previous review compared 2 passages with 1 source, [ShortProof], none shared). Largest share of the README's locators: [ShortProof]. No layer added, removed or reordered, so the arrangement was not compared.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 relates it to the seesaw identity (MetaplecticAutomorphicForms §6.15), Gan–Gross–Prasad Bessel periods, Wang (2025) Theorem 4.5, Li (1990) and Godement (1958). Rests on the README's summary and References and [ShortProof]'s README.

## Not verifiable

- The seeded targets (1.1, 1.7, 2.1, 2.3, 2.5, 2.8, 2.10, 2.19, 3.1, 3.3, 3.6, 3.8, 3.12, 3.18, 3.20) lie in text unchanged since `619b15a`; none falls in a changed passage, so they were not read against their source files this round.
- The part of the description after the cut of the quoted text was not read.
- The pointer file of 2.19, `New/UpperBound/Objects/PoincareMap.lean` of [ShortProof], and Wang (2025), Theorem 4.5, were not reread (as in the previous review; the citations are untouched).

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 1795–1798).
- Scope: the main source [ShortProof] is an unpublished Lean repository (Apache 2.0) that credits the proof to Levent Alpöge; no refereed source states 3.20.
- Not tested: the wording of the 2.19 pointer file `PoincareMap.lean` of [ShortProof] could not be compared (the file is not in the sources cache).
