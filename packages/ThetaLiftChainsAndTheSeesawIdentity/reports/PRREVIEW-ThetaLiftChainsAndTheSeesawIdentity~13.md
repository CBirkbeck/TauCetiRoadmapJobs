# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder itself has not changed since `f49cfb2`, so what was read is the pull request's title and description against this head, and the sections of other roadmaps of the family that this roadmap cites and that changed since. The description now states the supplier this roadmap gains (the small correction of the previous review is repaired), its counts and its account of Layer 4 agree with the head, and the changed supplier sections still say what this roadmap takes from them. No finding and no small correction; two format notes from the previous review stand, neither blocking. One scope question is left for the human reviewers.

## N01 — The Layer 4 introduction says the layer rests on comparisons that no section of the layer needs

The introduction (lines 1799–1806) says the layer "rests on" AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2 and 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. The *Needs:* lines of 4.1–4.3 name none of these (of Layer 10 they name only §10.4 and §10.7); the sections are used by the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and by the Conventions. Would read: "The paragraphs *In standard terms* of Layers 1–3 rest on comparisons that other roadmaps state …".

## N02 — Two entries of the References do not list the new places that cite them

Wang's Theorem 4.5 is listed for 3.13 only and is now cited in 4.1 (c) as well (line 1908); Li (1990) is listed for 2.3 and 2.17 and is now cited in the Conventions, 2.4 and 2.15.

## Previous findings

The previous review, of `f49cfb2`, had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: the description now has the bullet "ThetaLiftChainsAndTheSeesawIdentity gains one supplier, on main: MetaplecticAutomorphicForms (§§3.3, 3.8, 6.15), in its 4.1", with the sections of the family it newly cites.
- N01 — not repaired (the folder is unchanged): written again above as N01.
- N02 — not repaired (the folder is unchanged): written again above as N02.

## Verified sound

The folder's diff since `f49cfb2` is empty, so no statement changed. The rows below are the statements of this roadmap that cite sections of other roadmaps of the family which did change since `f49cfb2`, and the description's claims about this roadmap.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions (line 222) and 2.15: the real Weil action for weights `γ`, `γ′` is an oscillator pair of the Fock datum of HolomorphicDiscreteSeries §8.2 (a) | §9.9 as reworded: exponents `γ`, `γ″ − |R|` for datum `(1, γ, γ″)`; WeilRep §6.2 (b): `det(y)^γ det(x)^{−γ′}` | `−γ′ = γ″ − |R|` gives `γ″ = n′ − γ′`, the column shift of §8.2 (a), `|R| = n′` | holds | none |
| Conventions (line 150): transposed lifts give an arrow from conjugate of `e′` to conjugate of `e` | WeilRep §7.2 *In standard terms* and §10.9 (a) as reworded | both now say the transposed lifts carry type `conj e′` to `conj e`; descents (§6.4 (c)) carry `e′` to `e` | agrees | none |
| 2.15 (line 1064): `ι_{j+1}^ϑ(f)` is a nonzero multiple of a global theta lift of `conj f` | WeilRep §10.9 (a) at this head | `L_{Φ⊗f}y = 𝔠_𝒳·`(lift by `φ` of `conj y`), unchanged clause; constant `[K° : J_ϑ(Y_j)]·𝔠_𝒳 ≠ 0` | holds | none |
| 2.15 (line 1074): forms of type `l_Y(j)` are cusp forms from the lowest `K_∞`-type | AdelicUnitary §8.5 at this head: (a), (b) unchanged, (c), (d) proofs extended | hypothesis still gap `500n³`; `500(n + n′)³ ≥ 500n³` | holds | none |
| 2.7: sizes from OneSided §3.3 (b); 4.3 (b): scale nonzero from Divisibility §4.2 (a) | diffs of those sections since `f49cfb2` | §3.3: only the class-number bound in a proof changed; §4.2: only its *Needs:* line | citations stand | none |
| Description: "in 22 roadmaps", "122 sections in all", "243 in all" | counted at this head over the family | 22 READMEs with the layer; 122 numbered sections inside those layers; 243 paragraphs opening *In standard terms* | agree | none |
| Description: suppliers and sections named for this roadmap | roadmap names in the README at the merge base and at the head | MetaplecticAutomorphicForms 0 → 6 mentions (4.1 and the contracts); WeilRep §§10.2, 10.3, 10.4, 10.6, 10.7, 10.9; AdelicUnitary §§8.5, 8.6; HolomorphicDiscreteSeries §8.2, §9.9; SecondMoments §§5.3 (b), 6.4 in the scope text only | agree | none |
| Description: Layer 4 as 4.1–4.3; no heading removed; no Lean declaration changed | headings and `Suggested.lean` against the merge base | 4 headings added, 0 removed; `Suggested.lean` identical, `import Mathlib` and a docstring | agree | none |

The rows for the untouched statements stand as in the previous review, of `f49cfb2`.

- Source locators checked against the text: none this round; no passage of the folder changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved again at this head, where the cited section changed since `f49cfb2`: WeilRepresentationsOnBanachSpacesOfData §§2.4 (b), 6.2 (b), 7.2, 10.9 (a), (c); HolomorphicDiscreteSeriesOfUnitaryGroups §§8.1, 8.2 (a), 9.9; AdelicUnitaryGroupsAndAlgebraicModularForms §8.5; OneSidedPrimeSumBoundsAndAdmissibleData §3.3; DivisibilityOfThetaDerivatives §4.2. SecondMomentsOfPoincareSeries did not change.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Record: Layers 1–3 of the README at the merge base keep their ids and titles; Layer 4 is new. The pull request changes no file outside the family's folders, and none of the family's index files.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message; no theorem to probe with one tactic; the docstring names 3.20 as not statable.
- Overlap check: read SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms, ThetaKernelsForUnitaryDualPairs; shared objects and owners as in the previous review: the global seesaw identity, MetaplecticAutomorphicForms §6.15 (cited by 4.1); the Weil representation and lifts in standard form, WeilRepresentationsOnBanachSpacesOfData Layer 10 (cited); the Poincaré map as a series with no projection, SecondMomentsOfPoincareSeries §5.3 (b) (deferred under *Not owned here*). No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; largest share [ShortProof], 46 of about 66 locators; no layer added, removed or reordered since `f49cfb2`, so the arrangement stands as compared there: independent.
- Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 sets it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. Rests on the README's summary and References and on [ShortProof] lines 9–14.

## Not verifiable

- The Lean files of [ShortProof] named on the pointer lines: the sources service holds only the repository's README; the pointer lines are untouched text.
- Gross (1999), Li (1990) and Petersson (1930), cited on *Origin* lines and in the Conventions: not read; the README claims no statement of them.
- The end of the description as the worker quoted it is cut; the part of it that names this roadmap was read in the full description of the pull request.

## Source issues

- none

## For the human reviewers

- Scope: the main source [ShortProof] is an unpublished Lean repository marked "Research artifact", crediting the proof to Levent Alpöge "with Claude" and saying its Lean text was written by an AI ([ShortProof] lines 7–14). No refereed source states 3.20.
- Not tested: the Lean files of [ShortProof], the source with the largest share of locators, were not read; the wording was compared with its README only, in the previous review.
