# Review of AutomorphicBundles (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `18b4017`: the folder is unchanged, so this round re-resolved its two citations of PadicPeriodRings against the suppliers as they are at this head (both changed since) and read the pull request's title and description against the folder's change. The citations still point to the sections that state what is cited, the description's migration table gives exactly the numbers the folder uses, and no sentence of the title or description is contradicted for this folder. Accepted: no finding, no small correction, one format note (not blocking); the human reviewers' decision on the new PadicPeriodRings numbering was applied.

## N01 — The Layer 2 range cited through PadicHodgeTheory §0.1 is now wider than what §0.1 names

In the `*Needs:*` line of 8.3 (line 2606) and the PadicHodgeTheory row of the supplier table (line 5487) the input is "from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3". PadicHodgeTheory §0.1 at this head names, from Layer 2, only §2.1 (the specified `ℂ_p` comparison), §2.5 (completed unramified descent) and §2.8 (the character criterion). The range is not wrong: §2.8 is proved from §§2.1–2.7, and every cited id exists with the Tate–Sen subject. The two lines would match the intermediary exactly as "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3"; either form is acceptable.

## Previous findings

The previous report, of `18b4017`, raised no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Citation in 8.3 `*Needs:*` (line 2606) and supplier-table row (line 5487): PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3 | each id against the PadicPeriodRings headings at this head | 1.1–1.9: Layer 1, completed field to Tate cohomology; 2.1–2.8: Layer 2, comparisons, descent, character criterion; 3.1–3.3: Layer 3, de Rham rings; 20 of 20 ids exist | resolves, subjects match the label |
| Same citation against the description's migration table | README on main cites "§§1.1–1.5 and 2" | table: 1.1→1.1; 1.2→1.2; 1.3→1.6 with 1.3–1.5; 1.4→1.9 with 1.7–1.8; 1.5→3.1–3.3; 2→2.1–2.8; union = the cited range | agrees; no subject lost |
| Same citation against its intermediary, PadicHodgeTheory §0.1 at this head | the import sentences of §0.1 | §0.1 names §§1.1, 3.1–3.3; §§1.1–1.9; §§2.1, 2.5, 2.8; cited range contains all of them, plus 2.2–2.4, 2.6–2.7 | resolves; superset (N01) |
| Tate–Sen statement behind the label (PadicPeriodRings §2.8, PadicHodgeTheory §0.1) | `η = 1`; `η = χ^r`, `r ≠ 0`; `p = 2` | `η = 1`: finite inertia image, `H⁰ = K`, `H¹ = K·log χ`, dimension 1 each; `χ^r`: infinite inertia image, both 0; torsion of `Gal(K_∞/K)` kept at `p = 2` | the two texts agree |
| "De Rham-ring" part against PadicPeriodRings §3.1 | §3.1's scope sentence | §3.1 builds `B_dR⁺` on Mathlib's carrier as a complete DVR with residue field `C_K`, and says the ring construction does not need Tate–Sen; §0.1 imports §§3.1–3.3 | label true |
| PadicHodgeTheory §§0.1, 2.1–2.4, 2.7, 7.1–7.3 (supplier-table row) | headings at this head | 0.1, 2.1, 2.2, 2.3, 2.4, 2.7, 7.1, 7.2, 7.3 present with the subjects the row names | resolves |

The rows for untouched statements stand as in the previous review, of `18b4017`.

- Source locators checked against a text: 0. The folder did not change, and the passages re-resolved cite two roadmaps, no source.
- Cross-roadmap citations resolved: 29 ids (PadicPeriodRings 1.1–1.9, 2.1–2.8, 3.1–3.3; PadicHodgeTheory 0.1, 2.1–2.4, 2.7, 7.1–7.3), each against its roadmap's README at this head; both suppliers changed since `18b4017` (PadicHodgeTheory by 26 lines, PadicPeriodRings by 270), which is why they were resolved again.
- Other mentions of PadicPeriodRings in the folder: none beyond the two lines; `Suggested.lean` has none.
- The README at the merge base (`e13c39f`) against the head: 4 lines changed (the two citation lines), 13 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Library declarations opened: none; nothing changed names one. `Suggested.lean` is unchanged: `import Mathlib` and two `TauCeti.*` modules, no `set_option`.
- Dependency check: `depcheck: 45 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79.
- The pull request's text against this head: the title names the PadicPeriodRings reorganisation; the description says it "updates the affected roadmap and Suggested.lean citations" and repairs consumers on main, which is this folder's whole change. Checked by count or by reading: eight layers and 42 numbered sections in PadicPeriodRings; the eight layer titles; merge base `e13c39f`; the migration rows for old §§1.1–1.5 and §2. No section, headline, declaration or supplier of this roadmap is removed, renumbered, added or dropped, so nothing is left unstated. Files changed outside the pull request's own roadmap folders: none (48 files, all in the folders listed as its own).

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups (all on main, none changed by this pull request); nothing shared. Each cites AutomorphicBundles by section as a consumer or is cited by it as supplier, and the unchanged folder moves no object. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap; the open pull requests that conflict with this one do so in other folders, and the description states the order for them.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage since `18b4017`, and its change against main is two labels on section ids of other roadmaps, with no source wording); largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap constructs automorphic vector bundles and their canonical extensions on Shimura varieties (Milne 1988, 1990; Harris) and classical forms as their sections, used in Caraiani–Scholze (2017), Harris–Lan–Taylor–Thorne and Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's summary and reference list; the lines this pull request changes belong to its p-adic period comparison (Layer 8).

## Not verifiable

- The fifteen targets of the seeded sample (0.9, 1.2, 1.7, 2.3, 3.5, 4.2, 8.2, 10.1, 10.8, 11.2, 12.3, 12.5, 12.10, 12.18, 12.19): none lies in a changed passage or cites the migrated citation, so they are outside an incremental re-review and were not read against their sources.
- The description's audit of other open pull requests (its count of 406, the heads it lists) and its validation counts for other folders: not checked here; they concern folders with reviews of their own.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: the folder's two citations (README lines 2606, 5487) use the new numbers and point to the sections that state the cited Tate–Sen and de Rham-ring material; nothing beyond the renumbering changed.
