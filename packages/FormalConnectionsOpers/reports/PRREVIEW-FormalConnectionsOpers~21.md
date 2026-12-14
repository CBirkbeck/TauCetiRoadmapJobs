# Review of FormalConnectionsOpers (pull request #4352 at e229a4b)

**Verdict:** accepted

**Summary.** An incremental re-review of 55 changed lines since `22651bd`. All of them come from merging main into the branch (a progress entry, the regenerated status file, and two `*Needs:*` lines of the README whose supplier citations main rewrote from short labels to layer names); the pull request's own change to this folder is still the ten-line rename of "moment map" to "momentum map" in §§7.2 and 8.2, with the old anchor of the §7.2 heading kept. The two rewritten citations resolve on main and state what §§2.4 and 6.3 use, and the title and description still hold for this folder. Accepted: no finding, no small correction, no format note. One point of terminology is left for the human reviewers.

## Previous findings

- (the previous report, of `22651bd`, had no finding, no small correction and no format note; nothing to account for)

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| §6.3 Check on `SL₂` Schubert cells (its `*Needs:*` line changed: AffineMorseLefschetz Layers 4–5) | infinite dihedral `W_a = ⟨s₀, s₁⟩`, `w = 1, s₀, s₁, s₀s₁` | lengths `0, 1, 1, 2`; elements below `s₀s₁` in Bruhat order: `1, s₀, s₁` | README: dimensions `0, 1, 1, 2`; closure of the `s₀s₁` cell contains both `ℙ¹`s | agree; text unchanged, only the citation label changed |
| §2.4 Check on rank-one fans (its `*Needs:*` line changed: AnalyticToricGeometry Layers 2, 3G, 3, 6) | zero cone, one ray, two rays in `ℤ` | zero cone: `k = 0, l = 1`, chart `ℂˣ`; ray: `k = 1, l = 0`, chart `ℂ`; two rays: `ℂ ∪ ℂ` along `ℂˣ`, `t ↦ t⁻¹` | supplier Layer 2 item 2: regular cone of dimension `k` in rank `n` gives `ℂ^k × (ℂˣ)^(n−k)`; `n = 1` | agree: `k + l = 1` in each case, glued space `ℙ¹` |
| §7.2 bullet (README line 2026), the renamed sentence: the momentum map of the `N((t))` action is `A mod 𝔟((t))`; level `f` is the oper locus | `𝔰𝔩₂`, trace form, `A = [[a,b],[c,−a]]`, `x = u·E₁₂`, `f = E₂₁` | `H_x(A) = Res tr(A·x) dt = Res(c·u) dt` | `Res κ(f, x) dt = Res(u) dt`; equal for all `u` iff `c = 1` | holds: level `f` is `A ∈ f + 𝔟((t))` |
| Description: "Every renamed heading keeps its old link anchor" | the one reworded heading of the folder, §7.2 (head line 2000) | slug of the merge-base heading: `72-the-affine-poisson-bracket-moment-map-and-hamiltonian-reduction-f72` | the `id` at head line 1998: the same string | equal; the sentence holds here |

The rows of the previous review, of `22651bd`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.4 | AnalyticToricGeometry Layer 2 | yes (Completed, on main, line 302) | yes: point topology, regular-cone chart `regularAffinePointHomeomorph`, `coneChartedSpace` | formerly written "L2" |
| §2.4 | AnalyticToricGeometry Layer 3G | yes (line 333) | yes: charts transported along an open cover, complex manifold on the glued space | formerly "L3G" |
| §2.4 | AnalyticToricGeometry Layer 3 | yes (line 361) | yes: regular-fan gluing data and realization with its atlas | formerly "L3" |
| §2.4 | AnalyticToricGeometry Layer 6 | yes (line 464) | yes: complex points of `X_Σ` compared with the analytic realization, identity on charts | formerly "L6" |
| §2.4 | ComplexComparisonPartII C−1.1, C0.3, C0.4, C5.1, C5.2 | yes (lines 191, 533, 584, 2184, 2459; the supplier writes `C-1.1`) | yes, as in the review that passed this line; text unchanged | unchanged items |
| §2.4 | ReductiveGroups 3A.5b–3A.5d | yes (lines 1969, 2012, 2062) | yes: classical complex points and smooth charts | unchanged items |
| §2.4 | ComplexKahlerGeometry K3.0, K4 | yes (lines 565, 870) | yes | unchanged items |
| §2.4 | ComplexManifolds Milestones 1, 2, 7 | yes (lines 106, 234, 770) | yes | unchanged items |
| §6.3 | AffineMorseLefschetz Layers 4–5 | yes (on main, lines 583 and 913) | yes: Layer 4 Borel–Moore homology of locally finite polyhedra; Layer 5 semialgebraic triangulation of compact algebraic pairs | formerly "A4", which the supplier now splits as A4.0 and A4.1 |
| §6.3 | ReductiveGroups Layers 7, 9 | yes (lines 3054, 4038) | yes | unchanged items |

- Change since `22651bd`: 55 lines in the folder (PROGRESS.md +9, STATUS.md 42, README.md 4), all brought in by two merges of main; against main the folder differs by the same 6 insertions and 4 deletions as before, all in the README. 9 layers, none removed, retitled or added; `Suggested.lean` and the library pins unchanged since `22651bd`.
- Pull request text against the head, for this folder: the title holds; FormalConnectionsOpers is in the list of roadmaps renamed; no Lean line of the folder changes; lines are not rewrapped; no "moment" remains in the folder's README or Lean file other than in the kept anchor. No section removed or renumbered, no declaration removed, no supplier added or dropped.
- Changes outside the folders the pull request owns: none (the diff against main, excluding its sixteen folders and the family index, is empty; the script and template files in the change since `22651bd` are main's).
- Cross-roadmap citations resolved: 10 rows above; in the other direction, GeometricRepresentationCategories on main (README lines 756, 758) cites §7.2 and §§7.1–7.2 by id, which the head keeps; no roadmap links to the old anchor string.
- Source locators: none in a changed passage; the seeded sample has no target in a changed passage (§§2.1–2.3 and 6.1–6.4 are unchanged apart from the citation label in §6.3's `*Needs:*`); not re-read.
- Elaboration of `TauCetiRoadmap/FormalConnectionsOpers/Suggested.lean`: exit 0; the only warnings are three `sorry` warnings (lines 74, 133, 163). No library declaration is touched; none opened.
- Dependency check: `depcheck: 28 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other open pull request changing this roadmap: the one marking the core roadmaps; the two heads merge cleanly.

Overlap check: read AffineLieAlgebras, GeometricRepresentationCategories, ReductiveGroups (their scope as read by the earlier reviews; the overlap facts are unchanged); nothing shared, the `N((t))` reduction stays §7.2's.

Source independence: changed passages only; 0 passages compared (the changed README lines are two supplier citations, with no prose from a source); arrangement not compared (no layer added, removed or reordered).

Research link: §§7.2 and 8.2 state the Drinfeld–Sokolov (1985) Hamiltonian reduction giving the Poisson structure on functions on opers, which Frenkel (2007, Theorem 8.3.1, Lemma 8.3.2) identifies with the centre at the critical level and Frenkel–Gaitsgory (2006, §4.3) use for local geometric Langlands; rests on the sources read.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for leftover process text reports the HTML anchor line at README line 1998; it is the line that keeps the old anchor of a heading whose words changed, which the rules allow and ask for. The scan excepts it only when another roadmap links to the old anchor, and none does; the line still protects links from outside the repository.

## Source issues

- none

## For the human reviewers

- **Terminology.** Both sources cited at the renamed sentences write "moment map" for this object (Frenkel2007 line 10496; FrenkelGaitsgory2006 lines 1842–1843). The README attributes no term to them; whether the project prefers "momentum map" here is yours to decide.
