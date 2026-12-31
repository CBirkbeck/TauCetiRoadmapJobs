# Review of PivotalSpherical (pull request #6418 at b49b31c)
**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `c41f2cf`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, brought in by the merge of `main`, and both files are now identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the previous review had no finding, small correction or format note to carry. The pull request's title and description were read against this head and say nothing about this folder that the head contradicts. No finding, no small correction, no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous review (of `c41f2cf`) had no findings, small corrections or format notes; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

The diff changes no statement of the roadmap. The row below is for the statements the changed progress text cites (the finite-group check of the global dimension, Layer 7's subject), with `k` algebraically closed and `|G|` invertible in `k`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed `PROGRESS.md`/`STATUS.md` text: `FDRep k G` has global dimension `|G|`, as many simple classes as conjugacy classes, and the squared dimensions of the simples sum to `|G|` | `C₃`, `S₃`, `Q₈` over `ℂ`; negative control `C₂` over `𝔽̄₂` | `C₃`: 3 classes, dims 1,1,1, sum 3. `S₃`: 3 classes, dims 1,1,2, sum 6. `Q₈`: 5 classes, dims 1,1,1,1,2, sum 8. `C₂` in char 2: 2 classes, 1 simple. | holds with `|G|` invertible, as the text states; fails without it | none |
| §6.8 braided paragraph (the pull request's one changed section; untouched since `c41f2cf`), as the coverage block still lists "6.8 along Radford" as remaining | spherical cover of `Vec(C₃)`, `ω³ = 1`, simples `(gᵃ, ±1)` | twists `1, ω, ω, −1, −ω, −ω`; sixth powers all `1`; cube of the twist of `(𝟙, −1)` is `−1` | exponent 6 works, 3 does not; consistent with the status text | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c41f2cf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.8 | no other roadmap (10.1 of this roadmap; Mathlib `BraidedCategory`, `Functor.Braided`; `TauCeti.balancedOfBraidedPivotal`) | — | — | no section of the README changed since `c41f2cf`; §6.8 has no cross-roadmap prerequisite |

- Change since `c41f2cf`: 49 lines, all in `TauCetiRoadmap/PivotalSpherical/PROGRESS.md` (one new report block) and `TauCetiRoadmap/PivotalSpherical/STATUS.md`; both files equal `main`'s, so they are generated text of `main`, not the pull request's. `README.md` and `Suggested.lean`: 0 lines. Against the merge base the folder's change is still the 25 README lines the previous reviews read (the §6.8 braided paragraph, its needs, the Layer 6 Dependencies sentence, the [EGNO] locators); no heading or Lean declaration removed, all ten tracked layers kept.
- The changed status text against the README at this head: Layer 12 (§§12.1–12.6) and §11.7 exist under those ids, and the coverage block's layer ids (2, 3, 5–12) are the README's. The three `FDRep` declarations the progress text links are from a Tau Ceti commit later than the pin (`9843f4f`) and are not named in the README, so nothing in the roadmap rests on them.
- Seeded sample: none of the fifteen sampled sections lies in a changed passage; no source locator was added or changed.
- Pull-request text against this head: the merge base `c6754b4`, "No other roadmap of the ten changed on main except for PROGRESS/STATUS reports" (true of this folder), "The other 28 entries, including both `strengthened` ones, are unchanged" (this folder's ten entries: §6.8 `strengthened`, Layer 6 and §§6.1–6.7, 6.9 `editorial`), and the kept statements on §6.8 and the References. Nothing about this folder is contradicted or left unstated.
- Fingerprints: the ten units of this folder keep their classification and the check reads each as the record says; the nine `editorial` units change only through the Layer 6 Dependencies sentence, §6.8 is `strengthened` by the braided paragraph. Whole record: 46 transitions, 44 editorial, 2 strengthened, 0 unclassified, 0 problems.
- Automatic checks: all passed, including the targeted build and the supplier-gap check. Rerun: `depcheck: 157 roadmaps, 1084 edges, 0 problem(s)`; `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else. No file outside the pull request's own folders and record is changed against `main`. `metadata.toml` has `core = true`.
- The three Lean names a citation search did not find in the libraries (`Conjugate.leftDim_eq`, `Conjugate.centerEquivalence`, `Conjugate.centerEquivalence_functor_linear`, README §§12.3 and 12.6) are declared in this roadmap's `Suggested.lean`; no remark.
- Filed text: none found.

Overlap check: read OcneanuRigidity, PresentationsOfMonoidalCategories, BraidedFusionAndModularData (main and this pull request); nothing shared: PivotalSpherical owns pivotalization, traces, dimensions and ribbon compatibility, BraidedFusionAndModularData owns the finite-order theorem and consumes §§6.8 and 10.1. The three other open changes to this folder (#6759, #6810, #10191) merge cleanly with this head.

Source independence: changed passages only; the passages changed since `c41f2cf` are generated status text with no source locator, so 0 new passages were compared (the earlier review compared the pull request's 3 added passages with EGNO and HPT, none shared; EGNO carries all 5 added locators). Arrangement not compared again: no layer added, removed or reordered.

Research link: The new paragraph supplies braided equivariantization for the Anderson–Moore–Vafa finite-order argument, EGNO (2015), §§8.18 and 8.23. Its underlying spherical cover also supplies the characteristic-zero nonvanishing argument of Etingof–Nikshych–Ostrik (2005), Theorem 2.3 and Remark 3.1. These uses are stated in the README and the sources read.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

## Not verifiable

- The description's statements about other pull requests and about the other folders of this pull request: outside this folder's review. The description as quoted is cut; what follows the cut was not read.
- The three `FDRep` declarations linked from the new progress block are not in the pinned Tau Ceti (`9843f4f`); their statements were checked as mathematics only (the row above), not opened in the library.

## Source issues

- none

## For the human reviewers

- none
