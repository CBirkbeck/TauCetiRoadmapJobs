# Review of StructuralRamseyAndTopologicalDynamics (pull request #10880 at 0843323)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `01816cc`. The change is one entry of the scope section, which now names GraphRamseyNumbers as the owner of Ramsey numbers of non-complete graphs, says that it counts non-induced copies only, and says that induced Ramsey graphs exist by §2.4. Each of the three sentences was checked against the head (the new roadmap's conventions, §2.4 with the ordered edge as the coloured structure, a search of every roadmap for induced Ramsey numbers) and all hold; the roadmap is accepted with no finding, no small correction and no format note. The two licence questions of the earlier reviews remain for a human, unchanged.

## Previous findings

The previous review (of `c5da09b`) raised no finding, no small correction and no format note; there is nothing to repair.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Scope: induced Ramsey graphs exist by §2.4, forgetting the order | `A` = ordered edge, `B` = `G` with any linear order, `k` colours; `G = K₂`; `G` edgeless on 2 vertices; `G` empty | ordered copies of the edge in `C` = edges of `C`, one each; ordered embeddings are induced, so `f(B)` is an induced copy of `G` with all edges one colour. `K₂`: `C = K₂`. Edgeless: no copies of `A`, `C = B`, vacuous | holds | none |
| Scope: the same for vertex colourings | `A` = one point | ordered copies of a point = vertices of `C`; monochromatic induced copy of `G` | holds | none |
| Scope: GraphRamseyNumbers counts non-induced copies only | its Conventions and Summary; `H = P₃`, host `K₃` | copies are `H ⊑ G` (`SimpleGraph.IsContained`), injective edge-preserving maps: `P₃ ⊑ K₃` holds, while `K₃` has no induced `P₃` | agrees | none |
| Scope: no roadmap targets induced Ramsey numbers | search of all roadmaps on main and at the open heads | 3 places name induced Ramsey numbers, each as outside the scope (RamseyNumbers, GraphRamseyNumbers) or as this sentence; no target | agrees | none |
| §2.4 as cited (untouched): all finite ordered graphs form a Ramsey class | Lean `nesetril_rodl_graph` against the README sentence | arbitrary finite ordered `A`, `B`, every `k`; colours `OrdEmb A C`; so `A` = edge and `A` = point are instances | README and Lean agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | GraphRamseyNumbers (whole roadmap, as an owner, not on a needs line) | yes, added by this pull request | yes: Ramsey numbers for families of target graphs, copies not induced; its own scope section names §2.4 here for induced Ramsey graphs and puts induced Ramsey numbers outside its scope | an ownership boundary, no supplier edge |

- Seeded sample: none of the fifteen sampled sections lies in the changed passage or is affected by it (the passage cites §2.4 only); no source locator is added or changed, so none was due.
- Library and Lean declarations opened: 2 (`nesetril_rodl`, `nesetril_rodl_graph` in `TauCetiRoadmap/StructuralRamseyAndTopologicalDynamics/Suggested.lean`); the Lean file is unchanged against the merge base.
- Cross-roadmap mentions resolved: 3 of 3 (RamseyNumbers and ArithmeticRamseyTheory on main, GraphRamseyNumbers at this head).
- Record: 5 layers at the merge base, 5 at the head; no heading, layer, item or Lean declaration removed or retitled; no fingerprint changes.
- Dependency check: `depcheck: 158 roadmaps, 1101 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates; the only warnings are 24 `declaration uses sorry`.
- The pull request's text agrees with this head for this folder: it "adds GraphRamseyNumbers to its ownership list and records that the new roadmap counts non-induced copies only; induced Ramsey graphs follow from its §2.4". The other changed folders (GraphRamseyNumbers, RamseyNumbers) are the pull request's own; nothing else is changed.
- Filed text: none found.

Overlap check: read RamseyNumbers, GraphRamseyNumbers, RandomGraphs, CountableStructureSpaces; Ramsey numbers of complete graphs → RamseyNumbers; of non-complete graphs, non-induced → GraphRamseyNumbers; ordered-graph Ramsey classes (and with them the existence of induced Ramsey graphs) → this roadmap §2.4; induced Ramsey numbers → nobody, stated as such by both sides; nothing owned twice.

Source independence: changed passages only; 1 passage compared (the scope entry, which cites no source and has no counterpart in KPT or Bodirsky), none shared; largest share KPT, 27 of 68 locators, as in the previous review; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: Layers 1–3 are the correspondence of Kechris–Pestov–Todorčević (2005) between Ramsey classes, extreme amenability and universal minimal flows; Layer 4 reaches Angel–Kechris–Lyons (2014) on unique ergodicity. Nguyen Van Thé (2013) builds on it. Rests on the README and its sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Kechris–Pestov–Todorčević, Geom. Funct. Anal. 15 (2005), 106–189; Angel–Kechris–Lyons, J. Eur. Math. Soc. 16 (2014), 2059–2095; both venues read from the arXiv records' journal references. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Henson 1971, Nešetřil 1995, Oxtoby 1952, Downarowicz 2005, Pestov 1998, Glasner–Weiss 2002, Nešetřil–Rödl 1977: not read in the earlier reviews (no legal copy reached); all lie in text this change neither touches nor affects.

## Source issues

- none

## For the human reviewers

- **Licence.** Henson, Pacific J. Math. 38 (1971): the publisher's host is not one the sources service classifies, so the §0.4 locators were never checked against the text (untouched by this change).
- **Licence.** §4.5 follows an arXiv preprint (2210.08937) for Oxtoby's subshift; the original papers it credits were not read (untouched by this change).
