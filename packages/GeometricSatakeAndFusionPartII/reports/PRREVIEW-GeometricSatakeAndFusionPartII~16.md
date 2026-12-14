# Review of GeometricSatakeAndFusionPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `a3c0f35`. One line of the README changed: the Layer 7 dependencies now cite "DiamondsAndVStacksPartII Layers D11a–D11c", which repairs the one stale layer name of the previous report; the other 40 lines are the generated status and progress files, identical to those on `main`. No finding; one small correction (the supplier gaps inherited from `main`) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The README still declares 30 supplier gaps inherited from `main`

Carried unchanged: the README has 31 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions; `main` has 43, and this pull request removes 12 and adds none. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## N01 — From Layer 6 to the supplier contracts, 48 lines of the README still give locators by line number in a text extraction (the first is in the opening of Layer 6, line 797; the last in the DiamondsAndVStacksPartII contract, line 1252), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Layers 0–5 have none.

## Previous findings

- The previous report, of `a3c0f35`, has no finding.

Of its other remarks: C01 is carried as C01. C02 is repaired: the Layer 7 dependencies (line 1016) now read "DiamondsAndVStacksPartII Layers D11a–D11c", as the *Needs:* lines of §§7.1 and 7.5 do, and no line of the README cites a layer "D11" of that roadmap as a supplier any more. N01 is carried as N01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1 (cited by the changed dependencies line): `#π₀(M^v_/x) = dim H^(−d)(RΨ IC_μ)_x` | μ = 0; GL₂ line model at a smooth point and at the Iwahori node `xy = π` (d = 1, IC = F_ℓ[1]); control: degree −d+1 | μ = 0: point, 1 = 1. Smooth point: open disc, 1; R⁰Ψ stalk F_ℓ, 1. Node: annulus, 1; R⁰Ψ stalk F_ℓ, 1. Control at smooth point: R¹Ψ stalk 0 ≠ 1 | true; the wrong degree is excluded | none |
| Layer 7 dependencies against the *Needs:* lines they summarise | the DiamondsAndVStacksPartII items of §§7.1–7.9 | *Needs:* lines: §D11.4 (7.9), §D11.5 (7.1), Layers D11a–D11c (7.1, 7.5), §D11.21 (7.5), §D11.20, §D10.12 (7.6), §D10.15; dependencies paragraph: the same seven | agree | none |
| `flat_standardChainScheme_hom` (§2.5), untouched, after the merge of `main` | elaborated at this head; pins unchanged since `a3c0f35` | type: `Irreducible π → StrictMono a → Flat (standardChainScheme O π q a).hom`, binders `IsDiscreteValuationRing`, `IsAdicComplete`, `PerfectField` present | as in the previous review | none |
| Gap count | `gap:` labels at merge base and head | 43 at base, 31 at head (30 and `gap:name`); the 12 removed are the 3 + 6 + 2 + 1 the description names | 12 removed, none added | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7 Dependencies | DiamondsAndVStacksPartII Layers D11a–D11c | yes, on `main`: "Layer D11a: Kimberlites and tubular neighbourhoods", "Layer D11b: Richness and connected components", "Layer D11c: π-adic kimberlites and specialization triples" | yes: kimberlites, tubes, specialization triples; the tube-stalk comparison stays the declared contract general-tube-cohomology | changed |
| Layer 7 Dependencies | DiamondsAndVStacksPartII §D11.5 | yes ("Tubular neighbourhoods and the spectral specialization map of smelted kimberlites") | yes | untouched item |
| Layer 7 Dependencies | DiamondsAndVStacksPartII §D11.20 | yes ("Normality of weakly normal formal schemes through connected tubes") | yes | untouched item |
| Layer 7 Dependencies | DiamondsAndVStacksPartII §D11.21 | yes ("Connected tubes descend along surjections with connected reduction fibres") | yes | untouched item |

- Changed passages read in full: the Layer 7 dependencies paragraph (the one README line the diff changes) and the *Needs:* lines of §§7.1 and 7.5 it summarises. `STATUS.md` and `PROGRESS.md` are generated and byte-identical to `main`; `Suggested.lean` did not change.
- Commits since `a3c0f35` touching the folder: the repair of the dependencies line, a generated progress report, and the merge of `main`. The pins (`lake-manifest.json`, `lean-toolchain`) did not change.
- Cross-roadmap citations resolved: 4 rows above, all on `main`.
- Source locators checked against the text: none this round; the seeded sample falls in no changed passage, and the changed line cites no source.
- Dependency check: `depcheck: 24 roadmaps, 109 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed on this head; run again here, every check of this folder is clean, and the only thing reported is that the pull request changes other roadmap folders, which are its own (the changes against the merge base lie in 51 folders under `TauCetiRoadmap/`: this one and the 50 named for this review, nothing else).
- Elaboration of `Suggested.lean`: `declaration uses sorry` at the one theorem (line 87) is the only warning.
- The pull request's text, read whole this round (the live description, 66,000 characters): its sentences on this folder agree with the head. Three contracts on RootSystemsPartII removed in favour of §§4.4, 4.7 and 4.9 (no such label remains); six stated in the new §§8.5 and 8.6, with EndoscopicTransferAndUnitaryTraceComparison §1.6 a new supplier (the contract section is there); two citations and the pinned declarations of §7.6; the new §7.9; the module docstring, the one theorem and its import; contracts naming files without commit or line numbers. The four headings and one declaration the folder gains against the merge base are all stated.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII; nothing shared. No open pull request drops an id this README cites; #5417 merges cleanly with this head. The ids two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are in other folders of this pull request.
- Source independence: changed passages only; 1 passage compared (the dependencies line, a list of citations), with 0 sources, since it cites none; largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The count in the title (149 across all folders) was not recounted; this folder's share of 12 was.
- The pull request's branch has moved past the head reviewed here (to `1296292`); the description was read as it stands now and compared with `bdfdddf` for this folder only.

## Source issues

- none

## For the human reviewers

- none
