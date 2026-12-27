# Review of LanglandsParametersAndPacketsDictionary (pull request #9352 at 8e921e3)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review at a head where the folder is unchanged since `19f309c`; no finding. The supplier sections that Layer 8 cites were read again where the pull request changed them (DeligneLusztigTheory §3.1, the standing hypotheses of SmoothRepresentationsOfLocalGroups SR.6a) and still state what §§8.3 and 8.6 use. The title and description were read sentence by sentence against this head and agree with it. Two format notes carried from the previous review, none blocking; two facts for the human reviewers (sections resting on a preprint and on a doctoral thesis).

## N01 — The reference entry for Eteve's thesis links to a copy on another person's page

The entry in `## References` (line 1774) still links to a file on the thesis supervisor's web page. The thesis is deposited on HAL as tel-04323431, which the pull request's description and the reference list of SmoothRepresentationsOfLocalGroups at this head already link; use that address here too.

## N02 — §8.4 cites a work by another paper's bibliography key

The opening paragraph of §8.4 (line 1465) says that Fu "invokes [DL25] there". The key is Fu's own and resolves nowhere in this README; it stands for J.-F. Dat and T. Lanard, *Depth zero representations over ℤ[1/p]*, arXiv 2202.03982. Name the work, or say "the tameness result of Dat–Lanard that Fu cites".

## Previous findings

- The previous review, of `19f309c`, had no finding. Its two format notes are not taken up (the folder did not change) and are written again as N01 and N02.

## Supplier citations of Layer 8 into text the pull request changed since `19f309c`

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.3 | DeligneLusztigTheory §§1.8, 3.1 | yes, §1.8 on main and §3.1 at this head | yes | §3.1: `X/(F_w−1)X ≅ H_w` by the chosen roots, the dual torus with character lattice X, labels as dual-Frobenius-fixed W-orbits; the change since `19f309c` rewords the needs line only |
| 8.6 | SmoothRepresentationsOfLocalGroups §§SR.6a.5–SR.6a.6 | yes, at this head | yes | `u_λ`, `χ_λ`, `π_λ`; `[u_λ,π_λ] = [u_μ,π_μ]` iff `λ − μ ∈ (1−d)X`; text of these sections unchanged since `19f309c` |
| 8.6 | SmoothRepresentationsOfLocalGroups §SR.6a.7 | yes, at this head | yes | reduction of the finite type away from p and the order of the finite quotient; unchanged |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.1 label set S against DeligneLusztigTheory §3.1 (the supplier text changed) | `G_m`, q = 7, k = `𝔽̄_3`, σ = 1 | §8.1: `s⁷ = s` gives `μ₆(𝔽̄_3) = {±1}`, 2 labels. §3.1: `X/(F−1)X = ℤ/6`, `k[z]/(z⁶−1) = k[z]/((z²−1)³)`, 2 geometric characters, each local of dimension 3 | agree | none |
| 8.1 standing hypotheses against SR.6a's reworded opening | both texts read | both: E nonarchimedean local with residue field `𝔽_q`, G split over an unramified extension, first `𝔽_q((t))`, then finite extensions of `ℚ_p`; §§8.2–8.6 and SR.6a.5–SR.6a.7 both p-adic, quasi-split with pure inner forms | agree | none |
| SR.6a.2 dual Frobenius formula against 8.1 | s in `T̂` | SR.6a.2: fixed by `s ↦ σ⁻¹(s^q)` up to W; §8.1: `σ(s)` W-conjugate to `s^q`; apply σ to the first | same set | none |

The rows for untouched statements stand as in the previous review, of `19f309c`.

- Pull request text: 31 sentences of the description and the title read against the head. Checked by computation or by opening the file: the needs lines of Layer 8 give exactly DeligneLusztigTheory §§1.8, 3.1, ReductiveGroupsPartIII §§0.3, 0.5, ClassFieldTheory §7.1 and EndoscopicTransferAndUnitaryTraceComparison §§1.1–1.2, 1.11; the union of the DeligneLusztigTheory sections on the SR.6a needs lines is §§1.2–1.5, 1.7–1.9, 3.1, 3.7–3.9; SR.6a.4 needs §§RG2.2.1–RG2.2.2; the three `Suggested.lean` diffs against the base add docstring lines only (4, 5 and 4 lines); 41 + 59 + 26 = 126 recorded units; DeligneLusztigTheory §3.9 is titled for every ℓ ≠ p and §3.10 exists. No sentence contradicted; no removal, renumbering or new supplier left unstated.
- Layers at the merge base against the head: 8 layers kept with ids and titles, Layer 8 added; the diff against the base removes 7 lines, all in the opening overview and the guide to the build.
- Cross-roadmap citations resolved: 3 rows above; the other rows stand as in the previous review.
- Library declarations: none; `Suggested.lean` declares nothing and its only change against the base is the docstring paragraph on §§8.5–8.6.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 962 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/Suggested.lean`: no error, no warning. Supplier-gap check: passed. Outside the folder the pull request changes only DeligneLusztigTheory, SmoothRepresentationsOfLocalGroups and its two record files.
- Fingerprints: 41 units of this folder change, each through the opening material only; the check reads all 126 transitions of the pull request as `editorial` with no problem in the record files, and the diff against the merge base touches Layers 0–7 nowhere, so `editorial` stands. `metadata.toml` has `core = true`.
- Overlap check: read KottwitzGerbsAndGlobalIsocrystals, LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, GaloisParametersForLAlgebraicRepresentations; nothing shared. Pull request #6810 also changes this roadmap and the two heads merge cleanly.
- Filed text: none found.

Source independence: 0 passages compared (changed passages only: the folder has none since `19f309c`); largest share among the locators of Layer 8 debacker-reeder, 5 of 13, as in the previous review; no layer added, removed or reordered since, so the contents were not compared again.

Research link: Layer 8 states the parameter side of DeBacker–Reeder (2009), whose Theorem 4.5.3 is §8.6; §8.1 defines the evaluation on tame inertia of Eteve (2023, thesis), Theorem 4.1.6, and §§8.4–8.5 the uniqueness lemma Fu (2026, preprint) uses to compare Fargues–Scholze and DeBacker–Reeder parameters; rests on the three sources as read.

Scope: mainstream mathematics — Layer 8 is DeBacker–Reeder, Annals of Mathematics 169 (2009), 795–901, venue read on the journal's page in the previous review; the statements added to §8.1 follow from Jordan decomposition and Chevalley restriction, cited from supplier sections; Eteve's thesis and Fu's preprint carry no headline; no author matches.

## Filed text

Filed text: none found.

## Not verifiable

- DeBacker–Reeder §§2.7–2.8 and ReductiveGroupsPartII §RG2.3.2 beyond its opening paragraph, as in the previous review; neither is touched by this change.
- The description's numerical tests ("91 pairs of q and ℓ", "all 32 finite support comparisons", "14 of them") and its statement about the identifiers of another pull request: no artefact of the tests is in the pull request, and that pull request's files were not among those given to this review.

## Source issues

- none

## For the human reviewers

- Licence: §8.5 (and the route of §8.4) rests on C. Fu, arXiv 2610.16445v1, an unpublished preprint of October 2026 whose main theorems are conditional on its Assumptions 2.4.1 and 4.3.1; Lemma 5.2.1 itself uses neither. README References, first list.
- Licence: the opening of §8.1 cites A. Eteve's doctoral thesis (Sorbonne Université 2023, HAL tel-04323431), not a refereed publication; the README links a copy on the supervisor's page. No target rests on it alone.
