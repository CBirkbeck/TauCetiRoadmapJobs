# Review of AutomorphicBundles (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `ffd6ddd`. The change renumbers one citation, twice: the Tate–Sen input that 8.3 and the supplier table take through PadicHodgeTheory §0.1 is now cited as PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3 in place of §§1.1–1.5 and 2. I resolved the new ids against PadicPeriodRings and PadicHodgeTheory as this pull request leaves them, checked that they carry the content the old ids carried, and reran the dependency check and the elaboration. Accepted: no finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — The label "Tate–Sen input" now covers §§3.1–3.3, which are the de Rham period rings

In the `*Needs:*` line of 8.3 (line 2606) and the PadicHodgeTheory row of the supplier table (line 5487), the range ends with PadicPeriodRings §§3.1–3.3. Those sections construct `B_dR⁺` and its Galois action, and §3.1 says of itself that it does not need the Tate–Sen calculation. The range is the faithful image of the old one (old §1.5 was the de Rham rings) and agrees with what PadicHodgeTheory §0.1 imports, so nothing is wrong; "the Tate–Sen and de Rham-ring input" would describe it more exactly, if the author wishes.

## Previous findings

The previous review read this folder in another pull request (#3027) and raised no finding. Its two remarks (a small correction on the hypothesis of 5.3a and a format note on its wording) concern §§5.3a–5.3b, which that pull request adds; this head, like `main`, has no such sections (Layer 5 runs 5.1–5.10 with 5.3 followed by 5.4), so there is nothing here to repair or to carry over.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Changed citation, 8.3 `*Needs:*` (line 2606) and supplier table (line 5487) | old ids at the merge base against headings at this head | old 1.1, 1.2 → 1.1, 1.2; old 1.3 (traces) → 1.3–1.8; old 1.4 (Tate cohomology) → 1.9; old 1.5 (de Rham rings) → 3.1–3.3; old 2 → 2.1–2.8 | faithful; all 20 ids exist |
| Same citation against its intermediary, PadicHodgeTheory §0.1 at this head | the import sentences of §0.1 | §0.1 imports "§§1.1–1.9, 3.1–3.3" and "its §§2.1–2.8 for the general-perfect-residue and character extensions": union equals the cited range | agrees |
| Tate–Sen statement cited (PadicPeriodRings §1.9, §2.8; PadicHodgeTheory §0.1) | `η = 1`; `η = χ^r`, `r ≠ 0`; `p = 2` | `η = 1`: finite inertia image, `H⁰ = K`, `H¹ = K·log χ`, dimension 1 on both sides; `χ^r`: infinite inertia image, both `0`; §0.1 keeps the torsion of `Gal(K_∞/K)` at `p = 2` | the three texts agree |
| Normalised trace convention (PadicHodgeTheory §0.1 Check, relied on by the cited input) | `R_n(1)`; quadratic stabilised step; `ζ_(p^(n+1))` | `R_n(1) = [K_m:K_n]⁻¹·[K_m:K_n] = 1`; `(1/2)·2 = 1`; `R_n(ζ_(p^(n+1))) = 0`, since the trace of a primitive root over a degree-`p` step is `0` | holds |
| PadicHodgeTheory §§0.1, 2.1–2.4, 2.7, 7.1–7.3 (supplier-table row) | headings at this head | 0.1, 2.1, 2.2, 2.3, 2.4, 2.7, 7.1, 7.2, 7.3 all present with the subjects the row names | resolves |
| 1.1 `finiteTensorStabilizer` (headline; unchanged) | elaborated type against README 1.1; `GSp` with and without the similitude line | type: connected reductive `H`, faithful `V`, `CharZero k`, finitely many mixed tensors, iff for every `A`; `ψ` alone has stabiliser `Sp ≠ GSp`, as the README says | unchanged; elaborates |

- Source locators checked against a text: 0. The changed passages cite no source; they cite two roadmaps.
- Cross-roadmap citations resolved: 29 ids (PadicPeriodRings 1.1–1.9, 2.1–2.8, 3.1–3.3; PadicHodgeTheory 0.1, 2.1–2.4, 2.7, 7.1–7.3), each against the README of its roadmap at this head; the old ids against the READMEs at the merge base.
- Other citations of PadicPeriodRings in the folder: none (the two changed lines are the only ones; `Suggested.lean` has none), so no stale old-numbering citation remains.
- The README at the merge base against the head: 13 layers, none removed, retitled or added; no heading and no Lean declaration removed or added; the two replaced lines keep their items.
- Library declarations: none opened; the change names none. `Suggested.lean` is byte-identical to `main`'s: `import Mathlib` and two `TauCeti.*` modules, no `set_option`. The one-tactic probe was not rerun for the unchanged headline.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings and PadicHodgeTheory are on `main` and earlier in the merge order. All automatic checks passed.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79. The three elaborated types were compared with README 1.1; no binder lost.
- Files changed outside the pull request's own roadmap folders: none (46 files changed, all under roadmap folders the pull request owns).
- The pull request's text against this head: "updates the affected citations across the roadmaps" covers this folder's change; "eight layers with 42 numbered sections" checked by count (6 + 9 + 8 + 3 + 3 + 6 + 3 + 4 = 42). No sentence contradicted for this folder; no section, headline or supplier of this roadmap added or dropped.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups (all on main); nothing shared by the change. The change moves no object: Tate–Sen theory stays with PadicPeriodRings, its relative use with PadicHodgeTheory §0.1, and this roadmap only cites them. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap; the open pull requests that conflict with this one do so in other folders.

Source independence: changed passages only; 2 passages compared with 0 sources (they are section ids of two roadmaps and contain no source wording); largest share of locators in the changed text: none; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap constructs automorphic vector bundles and their canonical extensions on Shimura varieties (Milne 1988, 1990; Harris) and classical forms as their sections, used in Caraiani–Scholze (2017), Harris–Lan–Taylor–Thorne and Boxer–Calegari–Gee–Pilloni (2025). Rests on the README's summary and reference list; the changed lines belong to its p-adic period comparison (Layer 8).

## Not verifiable

- The fifteen targets of the seeded sample (0.9, 1.6, 1.7, 1.10, 2.5, 7.3, 7.4, 8.5, 9.2, 10.2, 11.1, 11.17, 12.20, 12.21, 12.22): none lies in a changed passage or cites the altered citation (8.5 needs PadicHodgeTheory §2.7 only), so they are outside a review of the change and were not read against their sources.

## Source issues

- none

## For the human reviewers

- none
