# Review of AutomorphicBundles (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `a7a9df2`. The change rewords one label in two places: the input that 8.3 and the supplier table take through PadicHodgeTheory §0.1 is now called "the Tate–Sen and de Rham-ring input" (table: "Tate–Sen descent and de Rham rings"), which is what the cited range PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3 contains. The new wording is correct against both suppliers at this head, the dependency check and the elaboration are clean, and the previous report's one format note is adopted. Accepted: no finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

The previous report raised no finding (no R-numbered remark). Its one format note is accounted for here:

- N01 — repaired: "§0.1 (the Tate–Sen and de Rham-ring input from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3)" in the `*Needs:*` line of 8.3, and "Tate–Sen descent and de Rham rings from PadicPeriodRings …" in the supplier table. No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Reworded label, 8.3 `*Needs:*` (line 2606) and supplier-table row (line 5487) | the cited range split by layer, against PadicPeriodRings headings at this head | §§1.1–1.9: Layer 1, completed field to Tate cohomology; §§2.1–2.8: Layer 2, Tate–Sen over perfect residue fields; §§3.1–3.3: Layer 3, de Rham period rings | label matches the range; all 20 ids exist |
| "de Rham-ring" part against PadicPeriodRings §3.1 | §3.1's own scope sentence | §3.1 builds `B_dR⁺`, its DVR structure and Galois action, and says the ring construction does not need the Tate–Sen calculation; so "Tate–Sen" alone did not cover it | the added words are needed and true |
| Same citation against its intermediary, PadicHodgeTheory §0.1 at this head | the import sentences of §0.1 | §0.1 imports the field and action from "§§1.1, 3.1–3.3", Tate–Sen from "§§1.1–1.9, 3.1–3.3" and "§§2.1–2.8"; union = the cited range; §0.1 does import the de Rham rings | agrees |
| Tate–Sen statement behind the label (PadicHodgeTheory §0.1, PadicPeriodRings §§1.9, 2.8) | `η = 1`; `η = χ^r`, `r ≠ 0`; `p = 2` | `η = 1`: finite inertia image, `H⁰ = K`, `H¹ = K·log χ`, dimension 1 each; `χ^r`: infinite inertia image, both 0; torsion of `Gal(K_∞/K)` kept at `p = 2` | texts agree |
| PadicHodgeTheory §§0.1, 2.1–2.4, 2.7, 7.1–7.3 (supplier-table row) | headings at this head | 0.1, 2.1, 2.2, 2.3, 2.4, 2.7, 7.1, 7.2, 7.3 present with the subjects the row names | resolves |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against a text: 0. The changed passages cite no source; they cite two roadmaps.
- Cross-roadmap citations resolved: 29 ids (PadicPeriodRings 1.1–1.9, 2.1–2.8, 3.1–3.3; PadicHodgeTheory 0.1, 2.1–2.4, 2.7, 7.1–7.3), each against the README of its roadmap at this head.
- Other mentions of PadicPeriodRings in the folder: none beyond the two changed lines; `Suggested.lean` has none.
- The README at the merge base against the head: 13 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Library declarations opened: none; the change names none. `Suggested.lean` is unchanged: `import Mathlib` and two `TauCeti.*` modules, no `set_option`.
- Dependency check: `depcheck: 53 roadmaps, 258 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings and PadicHodgeTheory are on `main` and earlier in the merge order. All automatic checks passed.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79.
- The pull request's text against this head: "updates the affected citations across the roadmaps" covers this folder's change; "eight layers with 42 numbered sections" checked by count (8 layers, 42 numbered sections in PadicPeriodRings). No sentence contradicted for this folder; no section, headline or supplier of this roadmap added or dropped. Files changed outside the pull request's own roadmap folders: none.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups (all on main); nothing shared by the change. The change moves no object: Tate–Sen theory and the de Rham rings stay with PadicPeriodRings, their relative use with PadicHodgeTheory §0.1, and this roadmap only cites them. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap; the open pull requests that conflict with this one do so in other folders.

Source independence: changed passages only; 2 passages compared with 0 sources (they are labels on section ids of two roadmaps and contain no source wording); largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap constructs automorphic vector bundles and their canonical extensions on Shimura varieties (Milne 1988, 1990; Harris) and classical forms as their sections, used in Caraiani–Scholze (2017), Harris–Lan–Taylor–Thorne and Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's summary and reference list; the changed lines belong to its p-adic period comparison (Layer 8).

## Not verifiable

- The fifteen targets of the seeded sample (0.9, 3.5, 5.4, 6.3, 7.2, 8.4, 10.4, 10.6, 11.3, 11.6, 11.17, 12.4, 12.10, 12.12, 12.22): none lies in a changed passage or cites the reworded citation (8.4 needs 8.1–8.3 and PadicHodgeTheory §2.7, and its statement is untouched), so they are outside an incremental re-review and were not read against their sources.

## Source issues

- none

## For the human reviewers

- none
