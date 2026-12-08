# Review of AutomorphicBundles (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `dbc05b1`: the folder is unchanged, so this round read the pull request's title and description against the folder's change and against this head, and re-resolved the folder's two citations of PadicPeriodRings against the two suppliers, both of which changed since (PadicPeriodRings §3.1 now also carries the algebraic-closure lift and Colmez's density theorem). No sentence of the title or description is contradicted for this folder, and the citations still point to the sections that state what is cited. Accepted: no finding, no small correction, one format note carried from the previous report (not blocking); two decisions of the human reviewers were applied.

## N01 — The Layer 2 range cited through PadicHodgeTheory §0.1 is wider than what §0.1 names

In the `*Needs:*` line of 8.3 (line 2606) and the PadicHodgeTheory row of the supplier table (line 5487) the input is "from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3". PadicHodgeTheory §0.1 at this head names, from Layer 2, only §2.1 (the specified `ℂ_p` comparison), §2.5 (completed unramified descent) and §2.8 (the character criterion). The range is not wrong: §2.8 says it is proved with the comparisons and descent of §§2.1–2.7, and every cited id exists with the Tate–Sen subject. The two lines would match the intermediary exactly as "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3"; either form is acceptable.

## Previous findings

The previous report, of `dbc05b1`, raised no finding and no small correction. Its one format note:

- N01 — not repaired: "§0.1 (the Tate–Sen and de Rham-ring input from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3)" stands unchanged at lines 2606 and 5487; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Citation in 8.3 `*Needs:*` (line 2606) and supplier-table row (line 5487): PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3 | each id against the PadicPeriodRings headings at this head | 1.1–1.9 under Layer 1 (9 headings); 2.1–2.8 under Layer 2 (8); 3.1–3.3 under Layer 3 (3); 20 of 20 exist; 42 numbered sections, 8 layers | resolves, subjects match the label |
| Same citation against the description's correspondence table | README at the merge base cites "§§1.1–1.5 and 2" | table: 1.1→1.1 (+2.1); 1.2→1.2; 1.3→1.6 with 1.3–1.5; 1.4→1.9 with 1.7–1.8; 1.5→3.1–3.3; 2→2.1–2.8; union = cited range | agrees; no subject lost |
| Same citation against its intermediary, PadicHodgeTheory §0.1 at this head | the import sentences of §0.1 (lines 29, 37, 39) | §0.1 names §§1.1, 3.1–3.3; §2.5; §§1.1–1.9, 2.8, 2.1; cited range contains all, plus 2.2–2.4, 2.6–2.7 | resolves; superset (N01) |
| Tate–Sen statement behind the label (PadicPeriodRings §2.8, PadicHodgeTheory §0.1) | `η = 1`; `η = χ^r`, `r ≠ 0`; `p = 2` | `η = 1`: finite inertia image, `H⁰`, `H¹` each of dimension 1 over `K`; `χ^r`: infinite inertia image, both 0; torsion of `Gal(K_∞/K)` and `n₀ ≥ 2` kept at `p = 2` | the two texts agree |
| "De Rham-ring" part against PadicPeriodRings §3.1 after its change since `dbc05b1` | §3.1's scope sentence; the added lift and density paragraphs | §3.1 still builds `B_dR⁺` as a complete DVR with residue field `C_K`, "does not require the Tate–Sen cohomology calculation"; added material extends §3.1, removes nothing cited | label true |
| Lift and density moved to PadicPeriodRings §3.1 | every mention in this folder | this README cites neither the lift nor the density theorem, nor VectorBundlesAndIsocrystalsPartII; 0 citations to repoint | nothing to change here |
| PadicHodgeTheory §§0.1, 2.1–2.4, 2.7, 7.1–7.3 (supplier-table row) | headings at this head | 0.1, 2.1, 2.2, 2.3, 2.4, 2.7, 7.1, 7.2, 7.3: 9 of 9 present with the subjects the row names | resolves |

The rows for untouched statements stand as in the previous review, of `dbc05b1`.

- Source locators checked against a text: 0. The folder has no changed passage, and the passages re-resolved cite two roadmaps, no source.
- Cross-roadmap citations resolved: 29 ids (PadicPeriodRings 1.1–1.9, 2.1–2.8, 3.1–3.3; PadicHodgeTheory 0.1, 2.1–2.4, 2.7, 7.1–7.3), each against its roadmap's README at this head. Since `dbc05b1` PadicPeriodRings changed by 30 lines (23 added, 7 removed, in §§3.1, 5.1, 5.5, 7.2 and the references) and PadicHodgeTheory by 4 lines (§0.3 and its supplier contract now cite §3.1 for the lift); neither touches a cited heading.
- Other mentions of PadicPeriodRings in the folder: none beyond the two lines; `Suggested.lean` has none.
- The README at the merge base (`0898baf`) against the head: 4 lines changed (the two citation lines), 13 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Library declarations opened: none; nothing changed names one. `Suggested.lean` is unchanged: `import Mathlib` and two `TauCeti.*` modules, no `set_option`.
- Dependency check: `depcheck: 50 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79.
- The pull request's text against this head. Title: names the PadicPeriodRings reorganisation, of which this folder's change is a consumer migration. Description, checked by count or by reading: "eight layers and 42 numbered sections" (8 and 42); the eight layer titles (identical to the headings); "five numbered top-level sections (§§0–4), with §§2 and 3 left as undivided blocks" (the README at the merge base: sections 0–4, no subsection under 2 or 3); main included at `0898baf` (the merge base); §5.6 has Colmez's example; §7.2 uses Brinon–Conrad 9.1.6 with §5.4; §7.3 holds the predicates and implications; §3.1 has the lift and density and VectorBundlesAndIsocrystalsPartII §0.8 cites it; five Lean files changed (5); the correspondence rows for old §§1.1–1.5 and §2. "Migrates consumer citations by mathematical subject" is this folder's whole change (two citation lines). No section, headline, declaration or supplier of this roadmap is removed, renumbered, added or dropped, so nothing is left unstated. Files changed outside the pull request's own roadmap folders: none (51 files, all in the folders listed as its own).

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups (all on main, none changed by this pull request); nothing shared. The unchanged folder moves no object. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap; the open pull requests whose heads conflict with this one conflict in other folders only, not in this roadmap's files.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage since `dbc05b1`, and its change against main is two labels on section ids of other roadmaps, with no source wording); largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap constructs automorphic vector bundles and their canonical extensions on Shimura varieties (Milne 1988, 1990; Harris) and classical forms as their sections, used in Caraiani–Scholze (2017), Harris–Lan–Taylor–Thorne and Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's summary and reference list; the lines this pull request changes belong to its p-adic period comparison (Layer 8).

## Not verifiable

- The fifteen targets of the seeded sample (0.2, 0.4, 1.2, 1.3, 1.8, 2.6, 3.2, 5.3, 7.4, 7.6, 11.14, 11.17, 12.8, 12.12, 12.20): none lies in a changed passage or cites the migrated citation, so they are outside an incremental re-review and were not read against their sources.
- The description's validation counts (1,001 roadmaps, 2,359 parsed citations), its statement that the five changed Lean files differ from main only in comments and whitespace, and its sentences on ShortGRH, CstConjectureForDaggerVarieties and the other consumers: not checked here; they concern folders with reviews of their own.
- The description names one other open pull request that changes PadicPeriodRings and gives the order for it; whether further open pull requests conflict with this one in other folders is for those folders' reviews.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: the folder's two citations (README lines 2606, 5487) use the new numbers and point to the sections that state the cited Tate–Sen and de Rham-ring material; nothing beyond the renumbering changed.
- The decision of 2026-12-08 moving the algebraic-closure lift and Colmez's density theorem to PadicPeriodRings §3.1 was applied: this folder cites neither item, so it has no citation to repoint; its citation of §§3.1–3.3 is unaffected by the addition.
