# Review of CyclotomicClassGroupsAndStickelberger (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `18b4017`, with the pull request's title and description read against this head. Accepted: the folder is unchanged, its six citations of PadicPeriodRings still point to the sections (§1.9, §2.8) that state what is cited, and nothing in the title or description contradicts the folder's change. There are no findings; one small correction (the supplier's §1.9 was widened since `18b4017`, so the contract paragraph's split between a finite-base §1.9 and a general-base §2.8 describes an earlier state of the supplier) and no format notes. Nothing is left for a human to decide beyond the usual approval.

## C01 — The contract paragraph still says that PadicPeriodRings §1.9 is the finite-base case and §2.8 the general-base one, a division the supplier no longer has

A reader who follows the contract to find the general-base `H⁰`/`H¹` statements is sent past the section that now proves them. In "From PadicPeriodRings" (line 1291) the README says "PadicPeriodRings §1.9 supplies `tateSen_H0` and `tateSen_H1` for finite extensions of ℚ_p … Its §2.8 supplies their general-base versions", and in §4.4 (line 834) "for finite L/ℚ_p its names are `tateSen_H0` and `tateSen_H1`". At this head PadicPeriodRings §1.9 opens "For `K` of the Conventions" (any complete discretely valued field of mixed characteristic with perfect residue field) and proves both statements at that generality; §2.8 says that "the new assertion here is the character criterion". At `18b4017` §1.9 read "For `K/ℚ_p` finite". Both sentences remain true (a finite extension of ℚ_p is such a K, and §2.8 still lists parts 1 and 2 and both names in its API), so no citation is broken and nothing §4.4 uses changes.

The smallest change: in line 1291, "PadicPeriodRings §1.9 supplies `tateSen_H0` and `tateSen_H1` for complete mixed-characteristic discretely valued fields with perfect residue field, in particular finite extensions of ℚ_p: … Its §2.8 supplies `tateSen_character` …"; in line 834, drop "for finite L/ℚ_p" before "its names are".

## Previous findings

The previous report (of `18b4017`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 Check (line 836): L=ℚ₃, L-dimensions of (H⁰,H¹) of C(i), "as in PadicPeriodRings §§1.9, 2.8" | i=0, i=1 | Supplier §1.9 at this head: H⁰=K, H¹=K·[log χ] at i=0 → (1,1); both 0 at i≠0 → (0,0). README: (1,1), (0,0) | agree | none |
| Contract (line 1291): §1.9 gives `tateSen_H0`, `tateSen_H1` "for finite extensions of ℚ_p"; §2.8 the general base and `tateSen_character` | K=ℚ₃ (finite); K=Frac W(𝔽_p(s)^perf) (not finite over ℚ_p) | Supplier §1.9: both K covered; §2.8 items 1–2: both K covered, item 3 the character criterion. README: §1.9 finite only, §2.8 general | true, narrower than the supplier | C01 |
| §4.4 line 844 and Needs line 800: `tateSen_character` from §2.8, infinite-inertia branch has H⁰=H¹=0 | η(I) infinite; η unramified with η(Frob)=1+p | Supplier §2.8 item 3 and its Lean statement: vanishing when η(I_K) infinite; one-dimensional when finite (the unramified example). README: vanishing only in the infinite-inertia branch | agree | none |
| Line 834: splitting uses vanishing of H⁰ and H¹ of C(1), "from PadicPeriodRings §2.8"; no untwisted vanishing | i=1; i=0 | §2.8 items 1–2: i=1 gives 0, 0; i=0 gives H¹ of dimension 1, so untwisted vanishing would be false. README uses i=1 only | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `18b4017`.

- Folder diff since `18b4017`: empty (0 insertions, 0 deletions); against the merge base `e13c39f`: 6 lines of `README.md` replaced, all citations of PadicPeriodRings (old §1.4 → §1.9, old §2 → §2.8); 0 headings, 0 layers, 0 Lean declarations changed.
- Cross-roadmap citations resolved: the 6 citations of PadicPeriodRings (lines 798, 800, 834, 836, 844, 1291) read against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, whose §1.9 and §2.8 both changed since `18b4017` (§1.9 from finite K to the general K; §2.8 no longer delegates the finite case); headings "1.9 Tate cohomology and the cyclotomic Banach calculation" and "2.8 Tate–Sen cohomology and the character criterion" are in place.
- Supplier declarations opened: `tateSen_H0`, `tateSen_H1`, `tateSen_character` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head; its change since `18b4017` is in the module docstring only.
- Source locators: 0 re-read; no section of the seeded sample lies in changed text (there is none).
- Changes of the pull request outside this folder: 47 files, all inside the roadmap folders the pull request owns; none elsewhere.
- Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings precedes this roadmap in the merge order and is on main.
- Elaboration of `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean`: exit 0, 21 `sorry` warnings, nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated. The automatic checks all passed.
- Pull request text, read against the folder's change: the title names PadicPeriodRings' re-division; the description's "updates the affected roadmap and Suggested.lean citations", its migration table (old §1.4 → §1.9; old §2, character criterion → §2.8) and its audit row for the other open revision of this roadmap (old §1.4 → §1.9; character criterion → §2.8) agree with the six replaced lines; "Based on upstream main e13c39f" is the merge base. No sentence is contradicted by this folder at this head, and the folder has no removed section, declaration or supplier that the text would have to state.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared (no ownership moves; the one other open pull request that changes this roadmap merges cleanly with this one and is named in the description with the citation mapping to keep).

Source independence: changed passages only; the folder has no changed passage since `18b4017`, so 0 passages were compared with 0 sources; largest share sharifi, about 37 of roughly 100 locators by a text count; contents not compared (no layer added, removed or reordered); Tate 1967 could not be read.

Research link: the README's purpose is Stickelberger's theorem, the Herbrand–Ribet theorem (Ribet 1976, Theorems 1.1 and 1.3) and the vanishing of the ω⁻¹ component of the class group of ℚ(ζ_(p^r)); §4.4's local input is Tate's Hodge–Tate decomposition (Tate 1967) and Conrad's Appendix B. Rests on the README's summary and references.

## Not verifiable

- Tate, "p-Divisible Groups" (1967), §3 Theorems 1–2, pp.176–177, and §4.1 Theorem 3 and Corollary 2, pp.179–180, cited in §4.4 beside the PadicPeriodRings citations: paywalled and recorded as uncertified.
- The description's counts for the whole pull request (977 roadmaps validated, 2,326 external citations resolved, 309 head files read): not recomputed; they are not statements about this folder.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on PadicPeriodRings' new layer and section numbers was applied: this folder's six citations were checked by subject against the new §1.9 and §2.8, and the head changes nothing in this folder beyond them.
