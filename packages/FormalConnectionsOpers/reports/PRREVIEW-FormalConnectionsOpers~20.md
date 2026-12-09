# Review of FormalConnectionsOpers (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `2279c5e`: the folder is identical to the one the previous review accepted, and this round reads the pull request's title and description against the head. Every sentence of the description that bears on this folder holds (four prose occurrences renamed in `TauCetiRoadmap/FormalConnectionsOpers/README.md`, one heading reworded with its old anchor kept, no Lean line changed, nothing changed outside the folders the description lists). Accepted: no finding, no small correction, no format note. One point of terminology is left for the human reviewers.

## Previous findings

- (the previous report, of `2279c5e`, had no finding, no small correction and no format note; nothing to account for)

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| §7.2 bullet (README line 2026), cited by the description's rename: the momentum map of the `N((t))` action is `A mod 𝔟((t))` paired with `𝔫((t))`; level `f` is the oper locus | `𝔰𝔩₂`, trace form, `A = [[a,b],[c,−a]]`, `x = u·E₁₂`, `f = E₂₁` | `H_x(A) = Res tr(A·x) dt = Res(c·u) dt`, since `tr(A·E₁₂) = A₂₁ = c` | `Res κ(f, x) dt = Res(u) dt`, since `tr(E₂₁E₁₂) = 1`; equal for all `u` iff `c = 1` | holds: level `f` is `A ∈ f + 𝔟((t))`; text unchanged since `2279c5e` |
| Description: "Every renamed heading keeps its old link anchor" | the one reworded heading of the folder, §7.2 (merge base line 1998, head line 2000) | slug of the merge-base heading: `72-the-affine-poisson-bracket-moment-map-and-hamiltonian-reduction-f72` | the `id` at head line 1998: the same string | equal; the sentence holds here |
| Description: the rename covers "a bare 'moment' that stands for the momentum map or its value" | diff against the merge base: 4 changed prose lines (2000, 2014, 2026, 2244) | lines 2014, 2026: "moment map" → "momentum map"; line 2244: "moment constraints" → "momentum constraints" | the constraint of line 2244 is `H_x = Res κ(f,x)`, in `𝔰𝔩₂` the equation `c = 1`: a value of the momentum map | described by the text; no other "moment" remains in the folder |

The rows of the previous review, of `2279c5e`, stand for the untouched statements.

- Change since `2279c5e`: 0 lines in the folder. Against the merge base `29845f9`: 6 insertions, 4 deletions, all in the README; 9 layers, none removed, retitled or added; `Suggested.lean` unchanged.
- Pull request text against the head, sentence by sentence for this folder: the title (a rename of terminology) holds; FormalConnectionsOpers is in the list of roadmaps renamed; "Lean identifiers and file paths" unchanged holds (no Lean line of the folder changes); "The completed roadmaps are left alone" holds; "Lines are not rewrapped" holds (each changed line is a word-for-word replacement). The 22 files the pull request changes lie in the folders the description lists (the SymplecticGeometry family and the thirteen named roadmaps), with nothing outside them. No removed or renumbered section, no removed declaration, no supplier added or dropped, so nothing is left unstated.
- Two other open pull requests conflict with this one in files of GaugeQuiltFieldTheory and GeometricQuantization only, not in this folder; the description states the order (they go first, the rename is reapplied).
- Cross-roadmap citations resolved (2): GeometricRepresentationCategories on main, README lines 756 and 758, cite §7.2 and §§7.1–7.2 by id, which the head keeps; no roadmap on main links to the old anchor string.
- Source locators: none in a changed passage; the seeded sample has no target in a changed or dependent passage; not re-read.
- Elaboration of `TauCetiRoadmap/FormalConnectionsOpers/Suggested.lean`: exit 0; the only warnings are three `sorry` warnings (lines 74, 133, 163). No library declaration is touched; none opened.
- Dependency check: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read AffineLieAlgebras, GeometricRepresentationCategories, ReductiveGroups (their scope as read by the previous review; the folder and the overlap facts are unchanged); nothing shared, the `N((t))` reduction stays §7.2's.

Source independence: changed passages only; 0 passages compared (no line of the folder changed since `2279c5e`); arrangement not compared (no layer added, removed or reordered).

Research link: §§7.2 and 8.2 state the Drinfeld–Sokolov (1985) Hamiltonian reduction giving the Poisson structure on functions on opers, which Frenkel (2007, Theorem 8.3.1, Lemma 8.3.2) identifies with the centre at the critical level and Frenkel–Gaitsgory (2006, §4.3) use for local geometric Langlands; rests on the sources read.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for leftover process text reports the HTML anchor line at README line 1998; it is the line that keeps the old anchor of a heading whose words changed, which the rules allow and ask for. The scan excepts it only when another roadmap links to the old anchor, and none does; the line still protects links from outside the repository.

## Source issues

- none

## For the human reviewers

- **Terminology.** Both sources cited at the renamed sentences write "moment map" for this object (Frenkel2007 line 10496; FrenkelGaitsgory2006 lines 1842–1843). The README attributes no term to them; whether the project prefers "momentum map" here is yours to decide.
