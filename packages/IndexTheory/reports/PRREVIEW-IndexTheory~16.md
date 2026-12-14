# Review of IndexTheory (pull request #5314 at 28c861e)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `c153c4a`: the folder is unchanged, and this round read the pull request's title and description against this head. Every sentence of the description about IndexTheory agrees with the head: its two supplier gaps are now citations of GeometricTopology §1.7 and CompactGroupsPartII §2.1, both sections exist and state what is used, and the README declares no supplier gap. Accepted, with no small correction and two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: the From Mathlib contract omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 carries no locator

The bijection above it cites Freed, display (3.13). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (at `c153c4a`) had no finding. Its remarks:

- N01, the From Mathlib contract — not repaired, untouched. Carried as N01.
- N02, the §1.6 isomorphism without a locator — not repaired, untouched. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| GeometricTopology §1.7, `rank H₁(F; ℚ) = 2g` for closed orientable F, cited by §7.4 | S², T², genus-2 surface; once-holed torus as control | `g = (2 − χ − b)/2`: 0, 1, 2 from χ = 2, 0, −2; ranks 0, 2, 4 = 2g. Holed torus: χ = −1, b = 1, g = 1, rank `2g + b − 1 = 2` | holds; §7.4 uses only the closed case | none |
| Same, as used in §7.4 to place X and Σ on one model | X = connected sum of g tori, Σ of genus g | both closed, connected, orientable with `b₁ = 2g`; §1.7's "exactly one standard model" then gives a diffeomorphism; orientation handled by `−J′` in §7.4 | hypotheses cover the use | none |
| CompactGroupsPartII §2.1, density of G-finite vectors, cited by §§3.3–3.4 | S¹ translating C(S¹); control: S¹ on L^∞(S¹) | C(S¹): G-finite vectors are the trigonometric polynomials, dense (Fejér). L^∞: orbit maps not continuous, closure of the trigonometric polynomials is C(S¹) ≠ L^∞ | holds; the orbit-continuity hypothesis is needed and §3.3 builds it for the `C¹` norm | none |
| Same, degenerate case | trivial group; E = 0 | every vector has orbit span of dimension ≤ 1: all of E; E = 0 covered by `C_π ≥ 1` | holds | none |

The rows for the untouched statements (`normPath_iff_index_eq`, `exists_index_eq`, §3.4, §7.4, OperatorKTheory §4.1, ToeplitzOperators Layer 3) stand as in the previous review, of `c153c4a`.

No section of the folder changed since `c153c4a`, so no changed section cites another roadmap; the two citations the description's sentences rest on were resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.4 route and *Needs:*, §7.5 *Needs:*, Scope, supplier contracts | GeometricTopology §1.7 | yes, at this head: "1.7 Compact smooth surfaces" | yes: every compact connected smooth surface is diffeomorphic to exactly one standard model; `rank H₁(F; ℚ) = 2g` for closed orientable F | GeometricTopology changed since `c153c4a` (text on what lies outside Part II), but not §1.7 |
| §3.3 route and *Needs:*, §3.4 *Needs:*, supplier contracts | CompactGroupsPartII §2.1 | yes, on `main` (folder `TauCetiRoadmap/RepresentationTheory/CompactGroupsPartII`, unchanged by this pull request): "2.1 G-finite vectors in Banach representations" | yes: compact Hausdorff G, complex Banach E, continuous orbit maps, the G-finite submodule is dense | CompactGroups' Scope names CompactGroupsPartII §2.1 as the owner, as the description says |

- Pull request text against the head: the title's count (19) equals the 17 declarations turned into citations plus the 2 that ChromaticHomotopyTheory states itself; the table of new units lists 19; "README files (10)" matches the ten folders changed. The sentences on IndexTheory ("`gap:smooth-surface-classification`, on GeometricTopology §1.7", "`gap:banach-gfinite-density`, declared on CompactGroups, on CompactGroupsPartII §2.1", "IndexTheory now declares no supplier gap") agree with the head: no `gap:` token and no "must provide" remains in the folder. The folder's change against the base is 49 README lines (23 insertions, 26 deletions), all turning the two tokens into the two citations; no heading, layer or Lean declaration is removed or added, and the description claims none.
- Source locators checked against the text: 0; no passage of the folder changed, and the README flags no locator as unverified.
- Library declarations opened: none new; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 2 (the rows above). The citation resolver's one lead, PseudodifferentialOperators P4.2 (untouched), resolves to "4.2 Global quantization and symbol recovery" as in the previous review.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 29 roadmaps, 127 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64.
- Merge base against head: 8 layers on both sides, none removed, retitled or added. The diff outside the ten folders the pull request owns is empty.

Overlap check: read PseudodifferentialOperators, SeibergWittenTheory and SpectralManifolds (on `main`; their open copies are in a tree-wide pull request that merges cleanly with this one, and the list by results and headings is empty); nothing shared. No open pull request drops an id this README cites.

Source independence: changed passages only; 0 passages changed since `c153c4a`, so 0 compared with a source; largest share of the README's locators Atiyah–Singer I; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968); the changed lines cite the suppliers of its Fredholm, symbol-algebra, Bott-index and spin Dirac sections. Rests on the README's overview and References.

## Not verifiable

- The fifteen sampled targets (1.2, 1.3, 1.4, 2.5, 3.2, 3.3, 4.3, 5.1, 6.2, 7.4, 7.5, 7.6, 8.1, 8.2, 8.3): no passage of the folder changed since `c153c4a`, so in this incremental round their source locators were not opened.
- The description as quoted is cut inside its Notes for review; what follows the cut was not read. Its statements about the nine other folders were read only where they bear on IndexTheory; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
