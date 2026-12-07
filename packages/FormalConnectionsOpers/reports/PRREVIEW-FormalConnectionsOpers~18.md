# Review of FormalConnectionsOpers (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `5bf1356`. The change replaces "moment" by "momentum" in four places of `TauCetiRoadmap/FormalConnectionsOpers/README.md` (the heading of §7.2, two sentences of §7.2, one of §8.2); every one of them is the Hamiltonian notion for the `N((t))` gauge action, no statement, hypothesis, locator, section id or Lean declaration changes, and the locators in the touched sentences were read at the sources. Accepted: no finding, no small correction, one format note, not blocking. Two points are left for the human reviewers: a one-word change in a completed roadmap that no folder review reads, and the fact that both cited sources use the older term.

## N01 — The heading of §7.2 changes its words, so its link anchor changes, and no line keeps the old one

The id (§7.2, F7.2) and the subject are unchanged, and no roadmap on main or in an open pull request links to the old anchor (GeometricRepresentationCategories cites "FormalConnectionsOpers §7.2" by id, line 756). A line `<a id="72-the-affine-poisson-bracket-moment-map-and-hamiltonian-reduction-f72"></a>` before the heading (README line 1998) would keep outside links working.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| §7.2 bullet (line 2024): the momentum map of the `N((t))` gauge action is `A ↦ A mod 𝔟((t))` paired with `𝔫((t))` by `κ`; level `f` is the oper locus | `𝔰𝔩₂`, trace form, `A = [[a,b],[c,−a]]`, `x = u·e` | `H_x(A) = Res tr(Ax) dt = Res(c·u) dt`: depends on `c = A mod 𝔟` only | level `f`: `Res(c·u) = Res(u)` for all `u` iff `c = 1`, i.e. `A ∈ f + 𝔟((t))` | holds; the renamed word is the Hamiltonian notion |
| Same bullet: it is a momentum map for the stated bracket (equivariance, no cocycle on `𝔫((t))`) | `x, y ∈ 𝔫((t))`, general `𝔤` | `{H_x, H_y} = H_[x,y] − Res κ(x, y′)`; `κ(𝔫, 𝔫) = 0` gives cocycle `0` | `κ(f, [x,y]) = 0` since `[𝔫,𝔫] ⊂ 𝔤_(≥2)` and `f ∈ 𝔤_(−1)`: the level is a one-point orbit | holds; agrees with Frenkel §8.3.2 |
| §7.2 route (line 2012): the action on the `f`-level is free | `𝔰𝔩₂`, `n = [[1,u],[0,1]]` acting on `∂ + [[a,b],[1,−a]]` | diagonal entry of `n A n⁻¹ − n′n⁻¹` is `a + u` | stabiliser needs `a + u = a`, so `u = 0` | free; consistent with the Check "`u = −a` is forced" for the normal form |
| §7.2 sign of the gauge field against the Hamiltonian field (context of the momentum map) | `x = t^m`, rank one abelian, `κ = 1` | Hamiltonian field `x′ + [A,x] = m t^(m−1)` | left gauge tangent `[x,A] − x′ = −m t^(m−1)` | opposite signs, as the README says; untouched |
| §8.2 (line 2242): reduction of the action algebroid `𝔤((t)) ⊗^! Fun(Conn)` "with momentum constraints" | constraint functions `H_x − Res κ(f, x)`, `x ∈ 𝔫((t))` | bracket of two constraints: `H_[x,y] − 0`, and `H_[x,y]` restricted to the level is `Res κ(f,[x,y]) = 0` | first-class constraints, so the bracket descends | holds; matches Frenkel–Gaitsgory (4.7)–(4.8) |

- Change read: 4 insertions, 4 deletions, all "moment" → "momentum" (README lines 1998, 2012, 2024, 2242); the README at the merge base has exactly these 4 occurrences of "moment", so the head is consistent. Layer by layer against the merge base: 9 layers, none removed, retitled or added; no item removed.
- Source locators read at the text (5): Frenkel, Lemma 4.2.2, printed p. 112 (Frenkel2007 line 5011); §8.3.2 begins printed p. 246 (line 10465); the paragraph before Lemma 8.3.2, printed p. 247 (lines 10495–10509) and Lemma 8.3.2 (line 10512); Frenkel–Gaitsgory, Proposition 4.1.1, p. 37 (FrenkelGaitsgory2006 line 1764); Lemmas 4.3.1–4.3.2, p. 39, proof of 4.3.2 p. 40 (lines 1825, 1851, 1854). All support the sentences as written.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage (the change touches §7.2 and §8.2 only); not re-read.
- Cross-roadmap citations resolved (1): GeometricRepresentationCategories line 756 cites §7.2 by id, which the head keeps.
- Elaboration of `TauCetiRoadmap/FormalConnectionsOpers/Suggested.lean` (unchanged): exit 0, the only warnings three `sorry` warnings (lines 74, 133, 163). No library declaration is touched by the change; none opened.
- Dependency check: `depcheck: 50 roadmaps, 226 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text against the head for this folder: the description names FormalConnectionsOpers among the renamed roadmaps, says Lean identifiers are unchanged and lines are not rewrapped; the four changed lines are 81, 90, 97 and 98 characters. Nothing contradicted. Two other open pull requests (#4628, #4629) conflict with this one only in files of other folders.

Overlap check: read AffineLieAlgebras, GeometricRepresentationCategories, ReductiveGroups; nothing shared (the change moves no object; SymplecticGeometry/HamiltonianReduction, in this pull request, does not state the `N((t))` reduction, which stays §7.2's).

Source independence: changed passages only; 3 passages compared with 2 sources (Frenkel2007 lines 10495–10509, FrenkelGaitsgory2006 lines 1841–1848), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: §§7.2 and 8.2 state the Drinfeld–Sokolov (1985) Hamiltonian reduction giving the Poisson structure on functions on opers, which Frenkel (2007, Theorem 8.3.1, Lemma 8.3.2) identifies with the centre at the critical level and Frenkel–Gaitsgory (2006, §4.3) use for local geometric Langlands; rests on the sources read.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reports `Completed/AnalyticToricGeometry/README.md`; it is a one-word rename in a scope sentence, named in the description and part of the pull request's stated purpose, changes no mathematics, and is not something this folder's review can ask the author to undo. It is passed to the human reviewers.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` line 48 changes "symplectic moment maps" to "symplectic momentum maps". The description names it, but a completed roadmap has no folder review, so no AI review reads that line.
- **Terminology.** Both sources cited at the renamed sentences write "moment map" for this object (Frenkel2007 line 10496; FrenkelGaitsgory2006 lines 1842–1843). The README attributes no term to them; whether the project prefers "momentum map" here is yours to decide.
