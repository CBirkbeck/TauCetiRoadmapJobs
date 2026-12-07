# Review of FormalConnectionsOpers (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `cdf5b6b`. The change adds, before the heading of §7.2 in `TauCetiRoadmap/FormalConnectionsOpers/README.md`, a line that keeps the link anchor the heading had before "moment map" became "momentum map"; the anchor is exactly the one the heading at the merge base generates, and no statement, locator, section id or Lean declaration changes. Accepted: no finding, no small correction, no format note. One point of terminology is left for the human reviewers.

## Previous findings

- (the previous report had no finding R01, …; its one format note follows)
- N01 — repaired: line 1998 now reads `<a id="72-the-affine-poisson-bracket-moment-map-and-hamiltonian-reduction-f72"></a>`, followed by a blank line and the heading "7.2 The affine Poisson bracket, momentum map and Hamiltonian reduction (F7.2)" at line 2000.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| The kept anchor (line 1998) is the anchor of the §7.2 heading at the merge base | heading at `109d9bc`, line 1998: "7.2 The affine Poisson bracket, moment map and Hamiltonian reduction (F7.2)" | slug: lower case, drop `.`, `,`, `(`, `)`, spaces to hyphens: `72-the-affine-poisson-bracket-moment-map-and-hamiltonian-reduction-f72` | the `id` at the head, line 1998: the same string, character for character | equal; old links land on §7.2 |
| §7.2 bullet (line 2026), which the anchor now heads: momentum map of the `N((t))` action is `A mod 𝔟((t))` paired with `𝔫((t))`; level `f` is the oper locus | `𝔰𝔩₂`, trace form, `A = [[a,b],[c,−a]]`, `x = u·e` | `H_x(A) = Res tr(Ax) dt = Res(c·u) dt`: depends on `c` only | `Res κ(f, x) = Res(u)`; equality for all `u` iff `c = 1`, i.e. `A ∈ f + 𝔟((t))` | holds; untouched by the change |

The rows of the previous review, of `cdf5b6b`, stand for the untouched statements.

- Change read: 2 insertions, 0 deletions, both in the README (the anchor line and a blank line); `Suggested.lean` unchanged. It is the only `<a id=` line of the README; the README has no remaining "moment" outside that id.
- Layers against the merge base: 9 layers, none removed, retitled or added; one heading changes its words (§7.2), id and subject kept, old anchor now kept.
- Source locators: none in the changed lines; the seeded sample has no target in a changed or dependent passage (the change touches the line before the heading of §7.2 only); not re-read.
- Cross-roadmap citations resolved (2): GeometricRepresentationCategories lines 756 and 758 cite §7.2 and §§7.1–7.2 by id, which the head keeps; no roadmap on main or at an open head links to the old anchor by its string.
- Elaboration of `TauCetiRoadmap/FormalConnectionsOpers/Suggested.lean`: exit 0, the only warnings three `sorry` warnings (lines 74, 133, 163). No library declaration is touched; none opened.
- Dependency check: `depcheck: 52 roadmaps, 235 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's own roadmap folders, against the merge base: none (the one-word change to `Completed/AnalyticToricGeometry/README.md` reported by the previous review is gone; line 48 reads "symplectic moment maps" as on main).
- Pull request text against the head: "Every renamed heading keeps its old link anchor in an `<a id="..."></a>` line" holds for this folder (one renamed heading, one anchor line); "The completed roadmaps are left alone" holds; "Lean identifiers … unchanged" holds (no Lean line of this folder changes). Nothing contradicted, nothing left unstated. Two other open pull requests (#4628, #4629) conflict with this one only in files of other folders, and the description states the order (they go first, the rename is reapplied).

Overlap check: read AffineLieAlgebras, GeometricRepresentationCategories, ReductiveGroups; nothing shared (the change moves no object; the `N((t))` reduction stays §7.2's).

Source independence: changed passages only; 0 passages compared (the two added lines are an HTML anchor and a blank line, no prose); arrangement not compared (no layer added, removed or reordered).

Research link: §§7.2 and 8.2 state the Drinfeld–Sokolov (1985) Hamiltonian reduction giving the Poisson structure on functions on opers, which Frenkel (2007, Theorem 8.3.1, Lemma 8.3.2) identifies with the centre at the critical level and Frenkel–Gaitsgory (2006, §4.3) use for local geometric Langlands; rests on the sources read.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for leftover process text reports the HTML anchor line at README line 1998; it is the line that keeps the old anchor of a heading whose words changed, which the rules allow and ask for. The scan excepts it only when another roadmap links to the old anchor, and none does; the line still protects links from outside the repository.

## Source issues

- none

## For the human reviewers

- **Terminology.** Both sources cited at the renamed sentences write "moment map" for this object (Frenkel2007 line 10496; FrenkelGaitsgory2006 lines 1842–1843). The README attributes no term to them; whether the project prefers "momentum map" here is yours to decide.
